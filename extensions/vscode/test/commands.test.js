"use strict";
const test = require("node:test");
const assert = require("node:assert/strict");
const path = require("node:path");
const { EventEmitter } = require("node:events");
const { run, ids, installations } = require("../extension");
const manifest = require("../package.json");

function fixture() {
    const rootUri = { scheme: "file", fsPath: path.resolve("one & two") };
    const file = { scheme: "file", fsPath: path.join(rootUri.fsPath, "a b.txt") };
    const repo = { rootUri, status: async () => {}, state: {} };
    const git = { state: "initialized", repositories: [repo], getRepository: uri => uri === file ? repo : null,
        toGitUri: (uri, ref) => ({ uri, ref }) };
    const settings = { globalValue: process.execPath, workspaceValue: "untrusted" };
    const calls = [];
    const vs = {
        l10n: { t: text => text }, env: {},
        workspace: { isTrusted: true, getConfiguration: () => ({ inspect: () => settings }) },
        window: { showInformationMessage: async (_, __, item) => item, activeTextEditor: { document: { uri: file } }, showQuickPick: async rows => rows[0] },
        commands: { executeCommand: async (...args) => calls.push(args) },
        extensions: { getExtension: () => ({ activate: async () => ({ getAPI: () => git }) }) }
    };
    return { vs, repo, git, settings, file, calls };
}

test("all commands are registered and the executable is user-only", () => {
    assert.deepEqual(manifest.contributes.commands.map(c => c.command), ids);
    assert.equal(manifest.contributes.configuration.properties["gitcraft.executablePath"].scope, "application");
});

test("launch uses the repository root as a single argument without a shell", async () => {
    const { vs, repo } = fixture();
    let unref = false;
    await run(vs, ids[0], undefined, (program, args, options) => {
        assert.equal(program, process.execPath);
        assert.deepEqual(args, ["--", repo.rootUri.fsPath]);
        assert.equal(options.shell, false);
        const child = new EventEmitter();
        child.unref = () => { unref = true; };
        process.nextTick(() => child.emit("spawn"));
        return child;
    });
    assert.ok(unref);
});

test("reject relative executables, untrusted folders and remote hosts", async () => {
    const { vs, settings } = fixture();
    settings.globalValue = "./local.exe";
    await assert.rejects(run(vs, ids[0]), /Executable Path/);
    vs.workspace.isTrusted = false;
    await assert.rejects(run(vs, ids[0]), /trusted local/);
    vs.workspace.isTrusted = true;
    vs.env.remoteName = "ssh-remote";
    await assert.rejects(run(vs, ids[0]), /trusted local/);
});

test("a cancelled multi-root choice never starts the app", async () => {
    const { vs, git, repo } = fixture();
    git.repositories.push(repo);
    vs.window.activeTextEditor = undefined;
    vs.window.showQuickPick = async () => undefined;
    await run(vs, ids[0], undefined, () => assert.fail("unexpected launch"));
});

test("history compares against the selected commit and stays on the requested path", async () => {
    const { vs, file, calls, repo } = fixture();
    const hash = "a".repeat(40);
    repo.log = async options => {
        assert.deepEqual(options, { path: file.fsPath, maxEntries: 50 });
        return [{ message: "sample\nbody", hash }];
    };
    await run(vs, ids[2], file);
    assert.deepEqual(calls[0].slice(0, 3), ["vscode.diff", { uri: file, ref: hash }, file]);
    await assert.rejects(run(vs, ids[2], { scheme: "file" }), /outside/);
});

test("changes distinguish staged and unstaged paths and open deleted files at HEAD", async () => {
    const { vs, file, calls, repo } = fixture();
    repo.state.indexChanges = [{ uri: file, status: 2 }];
    repo.state.workingTreeChanges = [{ uri: file, status: 5 }];
    vs.window.showQuickPick = async rows => {
        assert.deepEqual(rows.map(row => row.description), ["Staged", "Working tree"]);
        return rows[0];
    };
    await run(vs, ids[1]);
    assert.deepEqual(calls[0], ["vscode.open", { uri: file, ref: "HEAD" }]);
});

test("the Windows current-user installer location is included", () => {
    const env = { LOCALAPPDATA: "Local" };
    assert.ok(installations("win32", env).includes(path.join("Local", "GitCraft", "gitcraft.exe")));
});

test("waits for Git discovery and disposes its listener", async () => {
    const { vs, git, repo, file, calls } = fixture();
    let disposed = false;
    git.state = "uninitialized";
    git.getRepository = () => git.state === "initialized" ? repo : null;
    git.onDidChangeState = listener => {
        process.nextTick(() => {
            git.state = "initialized";
            listener(git.state);
        });
        return { dispose() { disposed = true; } };
    };
    repo.state.untrackedChanges = [{ uri: file, status: 7 }];
    await run(vs, ids[1], file);
    assert.ok(disposed);
    assert.deepEqual(calls[0], ["vscode.open", file]);
});

test("cancelling the auto-fetch notice prevents the handoff", async () => {
    const { vs } = fixture();
    let shown = false;
    vs.window.showInformationMessage = async (_, options) => {
        shown = true;
        assert.match(options.detail, /Auto-Fetch Interval/);
    };
    await run(vs, ids[0], undefined, () => assert.fail("unexpected launch"));
    assert.ok(shown);
});

test("launch keeps the active file captured before Git activation and discovery", async () => {
    const { vs, git, repo, file } = fixture();
    const other = { rootUri: { scheme: "file", fsPath: path.resolve("other") } };
    git.repositories.push(other);
    git.getRepository = uri => uri === file ? repo : other;
    git.state = "uninitialized";
    const switchTo = uri => { vs.window.activeTextEditor = { document: { uri } }; };
    vs.extensions.getExtension = () => ({ activate: async () => {
        switchTo(other.rootUri);
        return { getAPI: () => git };
    } });
    git.onDidChangeState = listener => {
        process.nextTick(() => {
            switchTo(other.rootUri);
            git.state = "initialized";
            listener(git.state);
        });
        return { dispose() {} };
    };
    let selected;
    vs.window.showInformationMessage = async (_, options) => { selected = options.detail; };
    vs.l10n.t = (text, folder) => text.replace("{0}", folder);
    await run(vs, ids[0], undefined, () => assert.fail("notice was cancelled"));
    assert.ok(selected.includes(repo.rootUri.fsPath));
    assert.ok(!selected.includes(other.rootUri.fsPath));
    assert.match(selected, /--new-window/);
});
