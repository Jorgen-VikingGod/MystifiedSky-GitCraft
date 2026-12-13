"use strict";

const path = require("node:path");
const fs = require("node:fs/promises");
const { spawn } = require("node:child_process");

const ids = ["gitcraft.openRepository", "gitcraft.showChanges", "gitcraft.fileHistory"];

function installations(platform, env) {
    if (platform === "win32") {
        return [env.LOCALAPPDATA, env.ProgramFiles, env.LOCALAPPDATA && path.join(env.LOCALAPPDATA, "Programs")]
            .filter(Boolean).map(dir => path.join(dir, "GitCraft", "gitcraft.exe"));
    }
    if (platform === "darwin") {
        return ["/Applications/GitCraft.app/Contents/MacOS/gitcraft",
            env.HOME && path.join(env.HOME, "Applications/GitCraft.app/Contents/MacOS/gitcraft")].filter(Boolean);
    }
    return ["/usr/bin/gitcraft", "/usr/local/bin/gitcraft"];
}

async function executable(vs) {
    // Never run an executable named by a workspace, a folder, or an extension default.
    const configured = vs.workspace.getConfiguration("gitcraft").inspect("executablePath")?.globalValue;
    const paths = configured ? [configured] : installations(process.platform, process.env);
    for (const candidate of paths) {
        if (typeof candidate !== "string" || !path.isAbsolute(candidate)) continue;
        if (process.platform === "win32" && (!/^[a-z]:[\\/]/i.test(candidate) || !/\.exe$/i.test(candidate))) continue;
        try {
            if (!(await fs.stat(candidate)).isFile()) continue;
            await fs.access(candidate, fs.constants.X_OK);
            return candidate;
        } catch {
            // Try the next installation location.
        }
    }
    throw new Error(vs.l10n.t("Set GitCraft: Executable Path in User Settings to the full path of the GitCraft desktop app."));
}

function launch(program, folder, start = spawn) {
    return new Promise((resolve, reject) => {
        const child = start(program, ["--", folder], {
            cwd: path.dirname(program), detached: true, stdio: "ignore", shell: false, windowsHide: true
        });
        child.once("error", reject);
        child.once("spawn", () => {
            child.unref();
            resolve();
        });
    });
}

async function waitForDiscovery(vs, git) {
    if (git.state === "initialized") return;
    await new Promise((resolve, reject) => {
        let timer;
        const subscription = git.onDidChangeState(state => {
            if (state === "initialized") complete();
        });
        function complete() {
            clearTimeout(timer);
            subscription.dispose();
            resolve();
        }
        timer = setTimeout(() => {
            subscription.dispose();
            reject(new Error(vs.l10n.t("Git is still discovering repositories. Try again when Source Control is ready.")));
        }, 15000);
        if (git.state === "initialized") complete();
    });
}

async function repository(vs, git, uri, explicit) {
    await waitForDiscovery(vs, git);
    if (uri?.scheme === "file") {
        const found = git.getRepository(uri);
        if (found) return found;
    }
    if (explicit) throw new Error(vs.l10n.t("This item is outside the open Git repositories."));
    const repos = git.repositories.filter(repo => repo.rootUri.scheme === "file");
    if (!repos.length) throw new Error(vs.l10n.t("Open a local Git repository first."));
    if (repos.length === 1) return repos[0];
    const choices = repos.map(repo => ({
        label: path.basename(repo.rootUri.fsPath), description: repo.rootUri.fsPath, repo
    }));
    return (await vs.window.showQuickPick(choices, { placeHolder: vs.l10n.t("Choose a repository") }))?.repo;
}

async function changes(vs, git, repo) {
    await repo.status();
    const state = repo.state;
    const groups = [
        [vs.l10n.t("Conflicts"), state.mergeChanges],
        [vs.l10n.t("Staged"), state.indexChanges],
        [vs.l10n.t("Working tree"), state.workingTreeChanges],
        [vs.l10n.t("Untracked"), state.untrackedChanges]
    ];
    const rows = groups.flatMap(([group, files]) => (files ?? []).map(change => ({
        label: path.relative(repo.rootUri.fsPath, change.uri.fsPath), description: group, change
    })));
    if (!rows.length) return vs.window.showInformationMessage(vs.l10n.t("There are no changes in this repository."));
    const selected = await vs.window.showQuickPick(rows, {
        title: state.HEAD?.name ?? path.basename(repo.rootUri.fsPath),
        placeHolder: vs.l10n.t("Choose a changed file to open"), matchOnDescription: true
    });
    if (!selected) return;
    const { uri, status } = selected.change;
    // VS Code Git API Status.INDEX_DELETED and Status.DELETED.
    return vs.commands.executeCommand("vscode.open", status === 2 || status === 6 ? git.toGitUri(uri, "HEAD") : uri);
}

async function history(vs, git, repo, uri) {
    const commits = await repo.log({ path: uri.fsPath, maxEntries: 50 });
    if (!commits.length) return vs.window.showInformationMessage(vs.l10n.t("No commits found for this path."));
    const rows = commits.map(commit => ({
        label: commit.message.split(/\r?\n/, 1)[0], description: commit.hash.slice(0, 10),
        detail: commit.authorName, hash: commit.hash
    }));
    const selected = await vs.window.showQuickPick(rows, {
        placeHolder: vs.l10n.t("Compare this file with a revision"), matchOnDescription: true, matchOnDetail: true
    });
    if (!selected) return;
    return vs.commands.executeCommand("vscode.diff", git.toGitUri(uri, selected.hash), uri,
        vs.l10n.t("{0} at {1} and the working file", path.basename(uri.fsPath), selected.description));
}

async function run(vs, id, resource, start, globalState) {
    if (!vs.workspace.isTrusted || vs.env.remoteName) {
        throw new Error(vs.l10n.t("GitCraft requires a trusted local workspace."));
    }
    // Git activation and discovery may outlive the original editor focus.
    const target = resource ?? vs.window.activeTextEditor?.document.uri;
    const extension = vs.extensions.getExtension("vscode.git");
    const git = (await extension?.activate())?.getAPI(1);
    if (!git) throw new Error(vs.l10n.t("Enable the built-in Git extension first."));
    const file = id === "gitcraft.fileHistory" ? target : undefined;
    if (id === "gitcraft.fileHistory" && file?.scheme !== "file") {
        throw new Error(vs.l10n.t("Open a local file to compare its history."));
    }
    const repo = await repository(vs, git, target, Boolean(file ?? resource));
    if (!repo || repo.rootUri.scheme !== "file") return;
    if (file) return history(vs, git, repo, file);
    if (id === "gitcraft.showChanges") return changes(vs, git, repo);
    const program = await executable(vs);
    const notice = "gitcraft.autoFetchNotice";
    if (!globalState?.get(notice)) {
        const open = { title: vs.l10n.t("Open Repository") };
        const answer = await vs.window.showInformationMessage(
            vs.l10n.t("GitCraft can fetch from remotes automatically when a repository opens."),
            { modal: true, detail: vs.l10n.t("Repository: {0}\n\nAuto-fetch is on by default and can update remote-tracking branches. To prevent future automatic fetches, cancel, quit GitCraft, run gitcraft --new-window without a folder and set Preferences > General > Auto-Fetch Interval to 0. This cannot cancel a fetch already in progress.", repo.rootUri.fsPath) },
            open
        );
        if (answer !== open) return;
    }
    await launch(program, repo.rootUri.fsPath, start);
    await globalState?.update(notice, true);
}

function activate(context) {
    const vs = require("vscode");
    for (const id of ids) {
        context.subscriptions.push(vs.commands.registerCommand(id, async resource => {
            try {
                await run(vs, id, resource, spawn, context.globalState);
            } catch (error) {
                await vs.window.showErrorMessage(vs.l10n.t("GitCraft: {0}", String(error?.message ?? error)));
            }
        }));
    }
}

module.exports = { activate, run, ids, installations };
