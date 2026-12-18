//! Everything that talks to the `git` program.

use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::process::Command;

#[cfg(windows)]
use std::os::windows::process::CommandExt;

#[derive(Clone, Debug, Serialize)]
pub struct Commit {
    pub sha: String,
    pub parents: Vec<String>,
    pub author: String,
    pub email: String,
    pub time: i64,
    pub summary: String,
    pub body: String,
}

#[derive(Clone, Debug, PartialEq, Eq, Serialize)]
pub enum RefKind {
    Local,
    Remote,
    Tag,
}

#[derive(Clone, Debug, Serialize)]
pub struct GitRef {
    pub name: String,      // short name, e.g. "master", "origin/master", "v1.0"
    pub full: String,      // full name, e.g. "refs/heads/master"
    pub sha: String,       // commit it points at (tags are peeled)
    pub kind: RefKind,
    pub upstream: String,  // for local branches
    pub upstream_gone: bool,
    pub ahead: usize,
    pub behind: usize,
}

#[derive(Clone, Debug, Deserialize, Serialize)]
pub struct Stash {
    pub index: usize,
    pub sha: String,
    pub message: String,
    /// The commit the stash was made on (its first parent).
    #[serde(default)]
    pub base: String,
    #[serde(default)]
    pub author: String,
    #[serde(default)]
    pub email: String,
    #[serde(default)]
    pub time: i64,
}

impl Stash {
    pub(crate) fn origin_and_message(raw: &str) -> (Option<&str>, &str) {
        for prefix in ["On ", "WIP on "] {
            let Some((branch, message)) = raw.strip_prefix(prefix).and_then(|rest| rest.split_once(": ")) else { continue };
            if !branch.is_empty() && (branch == "(no branch)" || !branch.chars().any(char::is_whitespace)) {
                return (Some(branch), message);
            }
        }
        (None, raw)
    }

    pub fn display_message(&self) -> &str { Self::origin_and_message(&self.message).1 }
    pub fn source_branch(&self) -> Option<&str> { Self::origin_and_message(&self.message).0 }
}

#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct FileChange {
    pub path: String,
    pub original_path: Option<String>,
    pub status: char, // M, A, D, R, ?, U
}

#[derive(Clone, Debug, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct WorkStatus {
    pub unstaged: Vec<FileChange>,
    pub staged: Vec<FileChange>,
    pub conflicted: bool,
}

#[derive(Clone, Debug, Serialize)]
pub struct Worktree {
    pub path: String,
    pub head: String,
    pub branch: String,
    pub detached: bool,
    pub locked: bool,
    pub prunable: bool,
}

impl Worktree {
    pub fn has_branch(&self, name: &str) -> bool {
        !self.detached && self.branch == name
    }
}

fn parse_worktrees(output: &str) -> Vec<Worktree> {
    output.split("\0\0").filter_map(|record| {
        let mut fields = record.split('\0');
        let path = fields.next()?.strip_prefix("worktree ")?.to_owned();
        let mut worktree = Worktree { path, head: String::new(), branch: String::new(), detached: false, locked: false, prunable: false };
        for field in fields {
            if let Some(head) = field.strip_prefix("HEAD ") {
                worktree.head = head.to_owned();
            } else if let Some(branch) = field.strip_prefix("branch refs/heads/") {
                worktree.branch = branch.to_owned();
            } else if field == "detached" {
                worktree.branch = "(detached)".into();
                worktree.detached = true;
            } else if field == "locked" || field.starts_with("locked ") {
                worktree.locked = true;
            } else if field == "prunable" || field.starts_with("prunable ") {
                worktree.prunable = true;
            }
        }
        Some(worktree)
    }).collect()
}

pub fn try_worktrees(dir: &Path) -> Result<Vec<Worktree>, String> {
    let out = run(dir, &["worktree", "list", "--porcelain", "-z"]);
    if !out.ok { return Err(out.message()); }
    Ok(parse_worktrees(&out.stdout))
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum TagTarget { Commit, Blob, Tree, Unknown }

#[derive(Clone, Debug)]
pub struct TagDetails {
    /// Identity of the tag itself, even when a new annotation points at the same commit.
    pub object_id: String,
    pub target: TagTarget,
}

impl RepoData {
    pub fn points_to_commit(&self, reference: &GitRef) -> bool {
        self.tags.get(&reference.full).is_none_or(|tag| tag.target == TagTarget::Commit)
    }
}

#[derive(Clone, Debug, Default, Serialize)]
pub struct RepoData {
    #[serde(skip)]
    pub history_revs: Vec<String>,
    /// The history was read in `--date-order` (see [`plain_order_holds`]); later pages are too.
    #[serde(skip)]
    pub history_date_order: bool,
    pub commits: Vec<Commit>,
    pub refs: Vec<GitRef>,
    #[serde(skip)]
    pub tags: HashMap<String, TagDetails>,
    pub stashes: Vec<Stash>,
    pub worktrees: Vec<Worktree>,
    pub submodules: Vec<String>,
    pub remotes: Vec<String>,
    /// A sanitized hint for public author pictures. Never store a remote URL here.
    #[serde(skip)]
    pub avatar_source: Option<crate::avatars::Source>,
    pub head_branch: Option<String>,
    pub head_sha: String,
    pub status: WorkStatus,
    pub bisect: Option<BisectProgress>,
    #[serde(default)]
    pub interactive_pick: bool,
    #[serde(default)]
    pub empty_pick: bool,
    pub state_note: Option<String>, // "merging", "rebasing" ...
    pub merge_head: Option<String>,
    pub abort_token: Option<String>,
    /// More commits exist beyond the ones loaded (lazy loading in the graph).
    pub has_more: bool,
    /// Message git prepared for a merge commit (MERGE_MSG), to prefill the commit box.
    pub merge_msg: Option<String>,
    /// "current" and "incoming" names while resolving conflicts.
    pub conflict_labels: Option<(String, String)>,
    #[serde(skip)]
    pub index_of: HashMap<String, usize>,
}

#[derive(Clone, Debug, Serialize)]
pub struct BisectProgress {
    pub tested: usize,
    pub first_bad: Option<String>,
}

pub fn state_note(git_dir: &Path) -> Option<String> {
    [
        ("MERGE_HEAD", "merging"),
        ("rebase-apply/applying", "applying-mailbox"),
        ("rebase-merge", "rebasing"),
        ("rebase-apply", "rebasing"),
        ("CHERRY_PICK_HEAD", "cherry-picking"),
        ("REVERT_HEAD", "reverting"),
    ].into_iter().find(|(file, _)| git_dir.join(file).exists()).map(|(_, operation)| operation.to_owned())
        .or_else(|| {
            // A manual commit clears CHERRY_PICK_HEAD or REVERT_HEAD before the
            // sequencer advances. The remaining operation still needs recovery controls.
            let todo = std::fs::read_to_string(git_dir.join("sequencer/todo")).ok()?;
            let command = todo.lines().filter_map(|line| line.split_whitespace().next())
                .find(|word| !word.starts_with('#'))?;
            match command {
                "pick" => Some("cherry-picking".into()),
                "revert" => Some("reverting".into()),
                _ => None,
            }
        })
}

pub(crate) fn read_merge_head(git_dir: &Path) -> Option<String> {
    let contents = std::fs::read_to_string(git_dir.join("MERGE_HEAD")).ok()?;
    let contents = contents.trim_end();
    (!contents.is_empty()).then(|| contents.to_owned())
}

/// Snapshot of the Git state shown in an abort confirmation.
#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct AbortGuard {
    pub head: String,
    pub token: String,
}

pub(crate) fn read_abort_token(git_dir: &Path, operation: &str) -> Option<String> {
    use std::hash::{Hash, Hasher};
    let paths: &[&str] = match operation {
        "rebasing" if git_dir.join("rebase-merge").is_dir() => &[
            "rebase-merge/head-name", "rebase-merge/orig-head", "rebase-merge/onto",
            "rebase-merge/stopped-sha", "rebase-merge/msgnum", "rebase-merge/git-rebase-todo",
        ],
        "rebasing" | "applying-mailbox" => &[
            "rebase-apply/next", "rebase-apply/last", "rebase-apply/orig-head",
            "rebase-apply/onto", "rebase-apply/original-commit", "rebase-apply/abort-safety",
        ],
        "cherry-picking" => &["CHERRY_PICK_HEAD", "sequencer/head", "sequencer/todo"],
        "reverting" => &["REVERT_HEAD", "sequencer/head", "sequencer/todo"],
        _ => return None,
    };
    let mut hash = std::collections::hash_map::DefaultHasher::new();
    operation.hash(&mut hash);
    let mut found = false;
    for name in paths {
        let path = git_dir.join(name);
        let metadata = match std::fs::metadata(&path) {
            Ok(metadata) => metadata,
            Err(error) if error.kind() == std::io::ErrorKind::NotFound => continue,
            Err(_) => return None,
        };
        found = true;
        name.hash(&mut hash);
        metadata.len().hash(&mut hash);
        metadata.modified().ok().hash(&mut hash);
        if metadata.len() <= 64 * 1024 {
            std::fs::read(path).ok()?.hash(&mut hash);
        }
    }
    found.then(|| format!("{:016x}", hash.finish()))
}

pub fn bisect_progress(gitdir: &Path) -> Option<BisectProgress> {
    use std::io::Read;
    if !gitdir.join("BISECT_START").is_file() { return None; }
    let mut text = String::new();
    if let Ok(log) = std::fs::File::open(gitdir.join("BISECT_LOG")) {
        let _ = log.take(256 * 1024).read_to_string(&mut text);
    }
    let tested = text.lines().filter(|line| {
        ["git bisect good ", "git bisect bad ", "git bisect skip "].iter().any(|prefix| line.starts_with(prefix))
    }).count();
    let first_bad = bisect_first_bad(&text).map(str::to_owned);
    Some(BisectProgress { tested, first_bad })
}

fn bisect_first_bad(log: &str) -> Option<&str> {
    log.lines().rev().find_map(|line| {
        let entry = line.strip_prefix("# first bad commit: [")
            .or_else(|| line.strip_prefix("# first 'bad' commit: ["))?;
        let (sha, _) = entry.split_once(']')?;
        (matches!(sha.len(), 40 | 64) && sha.bytes().all(|byte| byte.is_ascii_hexdigit())).then_some(sha)
    })
}

#[cfg(test)]
#[test]
fn bisect_recognizes_completion_in_old_and_new_git_logs() {
    let sha1 = "a".repeat(40);
    let sha256 = "b".repeat(64);
    assert_eq!(bisect_first_bad(&format!("# first bad commit: [{sha1}] Subject\n")), Some(sha1.as_str()));
    assert_eq!(bisect_first_bad(&format!("# first 'bad' commit: [{sha256}] Subject\r\n")), Some(sha256.as_str()));
    assert_eq!(bisect_first_bad(&format!("# possible first 'bad' commit: [{sha1}] Subject\n")), None);
    assert_eq!(bisect_first_bad("# first 'bad' commit: [123] Incomplete\n"), None);
}

/// One finished git command, kept for the activity log.
#[derive(Clone, Debug, Serialize)]
pub struct LogEntry {
    pub time: String,
    pub duration_ms: Option<u64>,
    pub command: String,
    pub ok: bool,
    pub output: String,
    #[serde(skip)]
    pub repository: Option<String>,
    #[serde(skip)]
    pub operation: &'static str,
    #[serde(skip)]
    pub pull: Option<PullLogLink>,
}

/// The working tree and Git identities a pull affected.
#[derive(Clone, Debug)]
pub struct PullLogLink {
    pub repo: String,
    pub branch: String,
    pub head: String,
    pub conflicted: bool,
    pub stash: Option<String>,
}

pub struct GitOut {
    pub ok: bool,
    pub stdout: String,
    pub stderr: String,
}

/// Remove credentials before diagnostics leave the Git boundary or enter activity storage.
pub fn redact_diagnostic(text: &str) -> String {
    let mut value=text.to_string();let mut cursor=0;
    while let Some(offset)=value[cursor..].find("://") {
        let start=cursor+offset+3;
        let end=value[start..].find(|character:char|character.is_whitespace() || matches!(character,'/'|'?'|'#')).map(|offset|start+offset).unwrap_or(value.len());
        if let Some(at)=value[start..end].rfind('@') {
            value.replace_range(start..start+at,"[redacted]");cursor=start+"[redacted]@".len();
        } else {cursor=end;}
    }
    for key in ["access_token","private_token","oauth_token","token","password","api_key"] {
        for prefix in ['?','&'] {
            let pattern=format!("{prefix}{key}=");let mut cursor=0;
            loop {
                let lower=value.to_ascii_lowercase();let Some(offset)=lower[cursor..].find(&pattern) else {break};let start=cursor+offset+pattern.len();
                let end=value[start..].find(|character:char|character.is_whitespace() || matches!(character,'&'|'#')).map(|offset|start+offset).unwrap_or(value.len());
                value.replace_range(start..end,"[redacted]");cursor=start+"[redacted]".len();
            }
        }
    }
    if let Some(start)=value.to_ascii_lowercase().find("http.extraheader") {value.truncate(start);value.push_str("http.extraheader=[redacted]");}
    for marker in ["authorization:","cookie:","x-auth-token:","x-api-key:"] {
        let mut cursor=0;
        loop {
            let lower=value.to_ascii_lowercase();let Some(offset)=lower[cursor..].find(marker) else {break};let start=cursor+offset+marker.len();
            let end=value[start..].find('\n').map(|offset|start+offset).unwrap_or(value.len());value.replace_range(start..end," [redacted]");cursor=start+" [redacted]".len();
        }
    }
    if let Ok(tokens)=HOST_TOKENS.read() {
        for (_,_,token) in tokens.iter().filter(|(_,_,token)|!token.is_empty()) {value=value.replace(token,"[redacted]");}
    }
    value
}

/// What HEAD's file says.
enum HeadFile {
    /// `ref: refs/heads/main`: the full name of the branch.
    Branch(String),
    /// A commit.
    Detached(String),
}

/// A few facts about a repository that its files give for certain, so that reading it needs no
/// Git process for them. Anything unusual (no `.git` entry to read, a repository format that
/// keeps its references elsewhere) leaves the fact unknown and the read asks Git as before.
struct RepoFiles {
    /// The Git folder as `git rev-parse --git-dir` prints it, relative to the working folder or
    /// absolute: `.git`, or where a linked worktree's or submodule's `.git` file points.
    git_dir: Option<String>,
    head: Option<HeadFile>,
    /// Whether `git stash list` can have anything to list: its reflog exists. Without one the
    /// list is empty.
    stash_possible: bool,
    /// Whether the working folder has a `.gitmodules` file to read.
    submodules_possible: bool,
    /// The Git folder shared by all of the repository's worktrees (where refs and objects are),
    /// when known for certain.
    common: Option<PathBuf>,
}

impl RepoFiles {
    fn read(dir: &Path) -> Self {
        // With these set, Git reads another repository's metadata than the folder's own.
        Self::read_unless(dir, ["GIT_DIR", "GIT_COMMON_DIR"].iter().any(|name| std::env::var_os(name).is_some()))
    }

    fn read_unless(dir: &Path, relocated: bool) -> Self {
        if relocated {
            return RepoFiles { git_dir: None, head: None, stash_possible: true, submodules_possible: true, common: None };
        }
        let git_dir = Self::git_dir(dir);
        let folder = git_dir.as_ref().map(|name| dir.join(name));
        // A linked worktree keeps HEAD in its own folder and the stash with the other refs. Only
        // the line ending is removed from the path; one that would change by trimming is left to Git.
        let common = folder.as_ref().and_then(|folder| {
            let file = folder.join("commondir");
            if std::fs::symlink_metadata(&file).is_err() {
                return Some(folder.clone());
            }
            let text = Self::text(&file)?;
            let path = text.trim_end_matches(['\r', '\n']);
            (!path.is_empty() && path == path.trim()).then(|| folder.join(path))
        });
        RepoFiles {
            head: folder.as_deref().and_then(Self::head),
            stash_possible: common.as_ref().is_none_or(|common| common.join("reftable").exists() || common.join("logs").join("refs").join("stash").exists()),
            submodules_possible: dir.join(".gitmodules").exists(),
            git_dir,
            common,
        }
    }

    fn git_dir(dir: &Path) -> Option<String> {
        let entry = dir.join(".git");
        if std::fs::metadata(&entry).ok()?.is_dir() {
            return Some(".git".into());
        }
        let text = Self::text(&entry)?;
        // Only Git's own `gitdir: ` and the line ending are removed: a folder name may begin or
        // end in a space. A path this cannot tell for certain is left to Git.
        let target = text.trim_end_matches(['\r', '\n']).strip_prefix("gitdir: ")?;
        (!target.is_empty() && !target.contains(['\r', '\n']) && target == target.trim())
            .then(|| target.to_owned())
    }

    /// The text of a regular file. Reading anything else (a pipe, say) could wait for a writer.
    fn text(file: &Path) -> Option<String> {
        std::fs::metadata(file).ok()?.is_file().then(|| std::fs::read_to_string(file).ok()).flatten()
    }

    fn head(git_dir: &Path) -> Option<HeadFile> {
        let file = git_dir.join("HEAD");
        // With core.preferSymlinkRefs, HEAD is a link to the branch's file: reading it would
        // give the branch's commit as if HEAD were detached. Anything but a plain file is left to Git.
        if !std::fs::symlink_metadata(&file).ok()?.file_type().is_file() {
            return None;
        }
        let text = Self::text(&file)?;
        let text = text.trim_end();
        if let Some(target) = text.strip_prefix("ref: ") {
            // The reftable format keeps a placeholder here.
            return (target.starts_with("refs/") && target != "refs/heads/.invalid").then(|| HeadFile::Branch(target.to_owned()));
        }
        (matches!(text.len(), 40 | 64) && text.bytes().all(|b| b.is_ascii_hexdigit())).then(|| HeadFile::Detached(text.to_ascii_lowercase()))
    }
}

impl GitOut {
    pub fn failed(why: &str) -> Self {
        GitOut { ok: false, stdout: String::new(), stderr: why.to_string() }
    }

    /// The result of a read that was not needed: empty.
    fn nothing() -> Self {
        GitOut { ok: true, stdout: String::new(), stderr: String::new() }
    }

    /// A result known without asking Git.
    fn with(stdout: String) -> Self {
        GitOut { ok: true, stdout, stderr: String::new() }
    }

    pub fn message(&self) -> String {
        let s = if self.stderr.trim().is_empty() { &self.stdout } else { &self.stderr };
        redact_diagnostic(s.trim())
    }
}

/// Sign-ins for HTTPS remotes: (host, user name, token). Filled from the services connected in Accounts
/// (GitHub / GitLab tokens in the system's credential store).
static HOST_TOKENS: std::sync::RwLock<Vec<(String, String, String)>> = std::sync::RwLock::new(Vec::new());

pub fn set_host_tokens(tokens: Vec<(String, String, String)>) {
    if let Ok(mut t) = HOST_TOKENS.write() {
        *t = tokens;
    }
}

/// Config (through GIT_CONFIG_COUNT, so nothing shows in the command line or the activity log) that makes Git
/// use a connected service's credentials for https://<host>. Usernames and tokens travel as environment data.
pub fn credential_env(tokens: &[(String, String, String)]) -> Vec<(String, String)> {
    let mut env = Vec::new();
    let mut n = 0;
    for (i, (host, user, token)) in tokens.iter().enumerate() {
        if user.contains(['\r', '\n']) || token.contains(['\r', '\n']) { continue; }
        let key = format!("credential.https://{host}.helper");
        // An empty helper first clears any other helper for this host, so Git doesn't ask twice.
        env.push((format!("GIT_CONFIG_KEY_{n}"), key.clone()));
        env.push((format!("GIT_CONFIG_VALUE_{n}"), String::new()));
        n += 1;
        env.push((format!("GIT_CONFIG_KEY_{n}"), key));
        env.push((
            format!("GIT_CONFIG_VALUE_{n}"),
            format!("!f() {{ test \"$1\" = get || exit 0; printf 'username=%s\\npassword=%s\\n' \"$GITCRAFT_USER_{i}\" \"$GITCRAFT_TOKEN_{i}\"; }}; f"),
        ));
        n += 1;
        env.push((format!("GITCRAFT_USER_{i}"), user.clone()));
        env.push((format!("GITCRAFT_TOKEN_{i}"), token.clone()));
    }
    if n > 0 {
        env.push(("GIT_CONFIG_COUNT".into(), n.to_string()));
    }
    env
}

pub fn check_version(program: &str) -> Result<(), String> {
    let program = if program.trim().is_empty() { "git" } else { program.trim() };
    let mut command = Command::new(program);
    command.arg("--version");
    english_diagnostics(&mut command);
    #[cfg(windows)]
    command.creation_flags(0x0800_0000);
    let output = crate::read_jobs::run_bounded(command, None, std::time::Duration::from_secs(5), tr!("core-system-git-version-check-timed-out"));
    if !output.ok {
        return Err(tr!("core-system-git-could-not-start-requirement").into());
    }
    let version = output.stdout.trim().strip_prefix("git version ").unwrap_or_default();
    let mut parts = version.split('.');
    let numbers = parts.next().and_then(|major| major.parse::<u32>().ok())
        .zip(parts.next().and_then(|minor| minor.parse::<u32>().ok()));
    match numbers {
        Some(installed) if installed >= (2, 38) => Ok(()),
        Some(_) => Err(tr!("core-system-git-is-too-old", version = version)),
        None => Err(tr!("core-system-git-reported-no-version").into()),
    }
}

pub fn git_cmd(dir: &Path) -> Command {
    // Preferences > Experimental > Git Executable, and SSH > private key (when the SSH agent isn't used).
    let rt = crate::prefs::runtime();
    let mut c = Command::new(crate::prefs::git_program());
    c.current_dir(dir);
    if let Some(ssh) = crate::prefs::ssh_command(&rt) {
        c.env("GIT_SSH_COMMAND", ssh);
    }
    english_diagnostics(&mut c);
    c.env("GIT_TERMINAL_PROMPT", "0");
    c.env("GIT_EDITOR", "true");
    c.env("GIT_SEQUENCE_EDITOR", "true");
    #[cfg(windows)]
    {
        // Windows Git cannot see Linux permission bits through \\wsl$ shares. A repository created
        // inside WSL keeps core.fileMode=true, so host Git would otherwise stage every executable
        // script as a mode change to 100644. Keep the modes already recorded in the index.
        if wsl_location(dir).is_some() { c.args(["-c", "core.fileMode=false"]); }
        c.creation_flags(0x0800_0000); // CREATE_NO_WINDOW
    }
    c
}

/// Read-only Git commands that never prompt: on Windows these start without a console.
///
/// `CREATE_NO_WINDOW` still gives a console program a hidden console of its own, and with it a
/// console host process (`conhost.exe`): two processes for every Git read, and about 4 ms more
/// for each. `DETACHED_PROCESS` starts it with no console at all, which a read with redirected
/// output doesn't need; Git itself starts its own children (hooks, filters, `gpg`) that way
/// when it has no console. Network commands, everything that writes, and programs other than
/// the configured Git keep the hidden console.
#[cfg_attr(not(windows), allow(dead_code))]
pub(crate) fn starts_detached(program: &std::ffi::OsStr, args: &[&str]) -> bool {
    if program != std::ffi::OsStr::new(&crate::prefs::git_program()) || uses_network_credentials(args) { return false; }
    match command_args(args) {
        ["status" | "log" | "show" | "diff" | "diff-tree" | "ls-files" | "ls-tree" | "for-each-ref" | "cat-file" | "rev-list" | "rev-parse"
            | "symbolic-ref" | "blame" | "check-ignore" | "check-attr" | "merge-base" | "name-rev" | "show-ref" | "reflog" | "range-diff"
            | "cherry" | "patch-id" | "stripspace", ..] => true,
        // Only the listing forms of `remote`: `remote -v update`, `show` and `prune` contact the remote.
        ["remote"] | ["remote", "-v"] | ["remote", "get-url", ..] | ["worktree", "list", ..] | ["stash", "list", ..] => true,
        ["config", rest @ ..] => rest.iter().any(|arg| matches!(*arg, "--get" | "--get-all" | "--get-regexp" | "--list" | "-l")),
        _ => false,
    }
}

/// Start a read without a console when [`starts_detached`] allows it (Windows only). Returns the
/// same command with the hidden console it had, for [`crate::read_jobs`] to run instead when Git
/// stops the detached read with a fatal error: a filter, hook, signature tool or fetch from a
/// partial clone's remote that Git starts for the read may need the console to work.
pub(crate) fn detach_read(command: &mut Command) -> Option<Command> {
    #[cfg(windows)]
    {
        let args: Option<Vec<&str>> = command.get_args().map(|arg| arg.to_str()).collect();
        if args.is_some_and(|args| starts_detached(command.get_program(), &args)) {
            let mut console = Command::new(command.get_program());
            console.args(command.get_args());
            if let Some(dir) = command.get_current_dir() {
                console.current_dir(dir);
            }
            for (name, value) in command.get_envs() {
                match value {
                    Some(value) => { console.env(name, value); }
                    None => { console.env_remove(name); }
                }
            }
            console.creation_flags(0x0800_0000); // CREATE_NO_WINDOW
            command.creation_flags(0x0000_0008); // DETACHED_PROCESS
            return Some(console);
        }
    }
    let _ = command;
    None
}

pub(crate) fn english_diagnostics(command: &mut Command) {
    if let Some(locale) = std::env::var_os("LC_ALL").filter(|locale| !locale.is_empty()) {
        command.env_remove("LC_ALL").env("LC_CTYPE", locale);
    }
    command.env("LC_MESSAGES", "C").env("LANGUAGE", "C");
}

pub(crate) fn command_args<'a>(mut args: &'a [&'a str]) -> &'a [&'a str] {
    while let Some((first, rest)) = args.split_first() {
        if !first.starts_with('-') { break; }
        args = if matches!(*first, "-c" | "-C" | "--git-dir" | "--work-tree" | "--namespace" | "--config-env") {
            rest.get(1..).unwrap_or_default()
        } else { rest };
    }
    args
}

fn uses_network_credentials(args: &[&str]) -> bool {
    let command = command_args(args);
    matches!(command,
        ["fetch" | "pull" | "push" | "clone" | "ls-remote", ..]
            | ["submodule", "update" | "add", ..]
            | ["lfs", "fetch" | "pull" | "push" | "lock" | "unlock" | "locks" | "smudge", ..])
        || matches!(command, ["lfs", "prune", flags @ ..] if flags.contains(&"--verify-remote"))
}

#[cfg(windows)]
pub(crate) fn wsl_location(dir: &Path) -> Option<(&str, String)> {
    use std::path::{Component, Prefix};
    let mut components = dir.components();
    let Component::Prefix(prefix) = components.next()? else { return None; };
    let (server, distro) = match prefix.kind() {
        Prefix::UNC(server, distro) | Prefix::VerbatimUNC(server, distro) => (server.to_str()?, distro.to_str()?),
        _ => return None,
    };
    if !(server.eq_ignore_ascii_case("wsl$") || server.eq_ignore_ascii_case("wsl.localhost")) ||
        distro.is_empty() || distro.starts_with('-') || distro.chars().any(char::is_control) {
        return None;
    }
    let mut linux = String::new();
    for component in components {
        if let Component::Normal(part) = component {
            linux.push('/');
            linux.push_str(part.to_str()?);
        } else if component != Component::RootDir { return None; }
    }
    if linux.is_empty() { linux.push('/'); }
    Some((distro, linux))
}

#[cfg(windows)]
fn wsl_read_command(dir: &Path, args: &[&str]) -> Option<Command> {
    let operation = command_args(args).first().copied()?;
    // These reads use Git objects or repo-relative paths. Operations that pass
    // Windows paths, editor programs or credentials use the configured host Git.
    if !matches!(operation, "status" | "log" | "show" | "diff" | "ls-files" | "for-each-ref" | "cat-file" | "rev-list" | "blame" | "check-ignore") ||
        args.iter().any(|arg| Path::new(arg).is_absolute() || arg.contains(":/") || arg.contains(":\\")) {
        return None;
    }
    let (distro, linux) = wsl_location(dir)?;
    let system = std::env::var_os("SystemRoot")?;
    let mut command = Command::new(Path::new(&system).join("System32/wsl.exe"));
    command.args(["--distribution", distro, "--cd", &linux, "--exec", "env", "LC_MESSAGES=C", "LANGUAGE=C",
        "GIT_TERMINAL_PROMPT=0", "git", "--no-optional-locks"]).args(args).creation_flags(0x0800_0000);
    Some(command)
}

pub(crate) fn git_command(dir: &Path, args: &[&str]) -> Command {
    git_command_with_scope(dir, args, args)
}

/// A guarded pull runs its already-fetched integration as a separate Git
/// process. Its filters have the same credential scope as a native pull.
pub(crate) fn git_command_with_scope(dir: &Path, args: &[&str], credential_scope: &[&str]) -> Command {
    #[cfg(windows)]
    if let Some(command) = wsl_read_command(dir, args) { return command; }
    let mut command = git_cmd(dir);
    command.args(args);
    if uses_network_credentials(credential_scope) {
        let tokens = HOST_TOKENS.read().unwrap_or_else(|error| error.into_inner());
        command.envs(credential_env(&tokens));
    }
    command
}

/// A reviewed URL already includes Git's rewrite rules. Check locally that
/// passing it back to Git will not apply a second insteadOf substitution.
pub(crate) fn is_exact_url(dir: &Path, url: &str) -> bool {
    let check = run(dir, &["ls-remote", "--get-url", "--", url]);
    check.ok && check.stdout.lines().eq([url])
}

pub fn run(dir: &Path, args: &[&str]) -> GitOut {
    let verb = command_args(args).first().copied().unwrap_or("");
    if crate::read_jobs::has_context() || matches!(verb, "log" | "ls-remote" | "blame" | "status" | "show" | "diff" | "ls-files" | "cat-file" | "rev-list" | "for-each-ref") {
        return run_limited(dir, args, 64 * 1024 * 1024);
    }
    crate::read_jobs::run_mutation(git_command(dir, args), None)
}

pub fn run_limited(dir: &Path, args: &[&str], limit: usize) -> GitOut {
    crate::read_jobs::run(git_command(dir, args), limit, None)
}

pub fn run_env(dir: &Path, args: &[&str], env: &[(&str, &str)]) -> GitOut {
    #[cfg(windows)]
    let mut command = if wsl_location(dir).is_some() && !env.is_empty() {
        let mut command = git_cmd(dir);
        command.args(args);
        command
    } else { git_command(dir, args) };
    #[cfg(not(windows))]
    let mut command = git_command(dir, args);
    command.envs(env.iter().copied());
    crate::read_jobs::run_mutation(command, None)
}

pub fn repo_root(dir: &Path) -> Option<PathBuf> {
    let o = run(dir, &["rev-parse", "--show-toplevel"]);
    if o.ok {
        // Strip Git's record terminator only. Whitespace can distinguish
        // this repository from a different directory beside it.
        let path = o.stdout.strip_suffix('\n').unwrap_or(&o.stdout);
        #[cfg(windows)]
        let path = path.strip_suffix('\r').unwrap_or(path);
        (!path.is_empty()).then(|| PathBuf::from(path))
    } else {
        None
    }
}

#[derive(Clone, Debug, Default, Deserialize, Serialize, PartialEq)]
pub struct HistoryFilter {
    pub author: Option<String>,
    pub path: Option<String>,
    pub text: Option<String>,
    pub mode: Option<String>,
    pub from_date: Option<String>,
    pub through_date: Option<String>,
}

impl HistoryFilter {
    /// Whether the history is narrowed by author, path, text or committer date.
    pub fn is_active(&self) -> bool {
        [&self.author, &self.path, &self.text, &self.from_date, &self.through_date]
            .iter().any(|value| value.as_deref().is_some_and(|value| !value.trim().is_empty()))
    }

    pub fn validate(&self) -> Result<(), String> {
        self.arguments().map(|_| ())
    }

    fn arguments(&self) -> Result<(Vec<String>, Option<&str>), String> {
        let mut options = Vec::new();
        if self.author.iter().chain(self.text.iter()).any(|value| value.contains('\0') || value.len() > 4096) {
            return Err(tr!("core-system-history-filters-must-be-at-most").into());
        }
        if let Some(author) = self.author.as_deref().filter(|value| !value.is_empty()) {
            options.push("--use-mailmap".into());
            // Git also applies --regexp-ignore-case to -S and -G. Limit
            // folding to literal author characters in a combined search.
            let combined = self.text.as_deref().is_some_and(|text| !text.is_empty());
            if combined { options.push("--extended-regexp".into()); }
            else { options.extend(["--fixed-strings".into(), "--regexp-ignore-case".into()]); }
            for name in author.lines().map(str::trim).filter(|name| !name.is_empty()) {
                let mut pattern = String::from("--author=");
                if combined {
                    for ch in name.chars() {
                        let lower = ch.to_lowercase().to_string();
                        let upper = ch.to_uppercase().to_string();
                        if lower != upper && lower.chars().count() == 1 && upper.chars().count() == 1 {
                            // In the C locale a bracket expression matches one byte.
                            // Keep each non-ASCII alternative a complete UTF-8 sequence.
                            if lower.is_ascii() && upper.is_ascii() {
                                pattern.push_str(&format!("[{lower}{upper}]"));
                            } else if upper == "Σ" {
                                // Final sigma shares the same case fold but is
                                // never produced by lowercasing a single Σ.
                                pattern.push_str("(σ|ς|Σ)");
                            } else if lower.starts_with(ch) || upper.starts_with(ch) {
                                pattern.push_str(&format!("({lower}|{upper})"));
                            } else {
                                pattern.push_str(&format!("({lower}|{upper}|{ch})"));
                            }
                        } else {
                            if r"\.*^$[()+?{|".contains(ch) { pattern.push('\\'); }
                            pattern.push(ch);
                        }
                    }
                } else { pattern.push_str(name); }
                options.push(pattern);
            }
        }
        let date = |value: Option<&str>| value.filter(|value| !value.is_empty()).map(|value| {
            chrono::NaiveDate::parse_from_str(value, "%Y-%m-%d").ok()
                .filter(|date| date.format("%Y-%m-%d").to_string() == value)
                .ok_or_else(|| tr!("core-system-enter-dates-in-yyyy-mm-dd").to_owned())
        }).transpose();
        let from = date(self.from_date.as_deref())?;
        let through = date(self.through_date.as_deref())?;
        if let (Some(from), Some(through)) = (from, through) {
            if from > through { return Err(tr!("core-system-the-end-date-must-be-on").into()); }
        }
        if let Some(from) = from {
            options.push(format!("--since-as-filter={from}T00:00:00Z"));
        }
        if let Some(through) = through {
            options.push(format!("--until={through}T23:59:59Z"));
        }
        if let Some(text) = self.text.as_deref().filter(|value| !value.is_empty()) {
            let option = match self.mode.as_deref() {
                Some("regex") => "-G",
                None | Some("text") => "-S",
                _ => return Err(tr!("core-system-choose-a-supported-content-search-mode").into()),
            };
            options.push(format!("{option}{text}"));
            options.push("--no-textconv".into());
        }
        let path = self.path.as_deref().filter(|value| !value.is_empty());
        if let Some(path) = path {
            if Path::new(path).is_absolute() || path.split('/').any(|component| component == "..")
                || path.contains(['\\', '\0']) || path.as_bytes().get(1) == Some(&b':') {
                return Err(tr!("core-system-enter-a-repository-relative-path-using").into());
            }
        }
        Ok((options, path))
    }
}

/// Which branches and tags the graph shows: hidden refs are left out; when any ref is
/// soloed only the soloed refs are shown (full names such as "refs/heads/main").
#[derive(Clone, Debug, Default, Deserialize, PartialEq)]
pub struct RefView {
    #[serde(default)]
    pub hidden: Vec<String>,
    #[serde(default)]
    pub solo: Vec<String>,
    /// "Pin to Left": full ref name whose line is drawn in lane 0.
    #[serde(default)]
    pub pinned: Option<String>,
    /// UI Customization > Branch visibility: Smart Branch Visibility.
    #[serde(default)]
    pub smart: bool,
    #[serde(default)]
    pub filter: HistoryFilter,
}

/// Smart Branch Visibility: the checked-out branch, its upstream and the branch it will merge into
/// (the remote's default branch).
pub fn smart_refs(dir: &Path) -> Vec<String> {
    let mut v = vec!["HEAD".to_string()];
    let head = run(dir, &["symbolic-ref", "-q", "HEAD"]).stdout.trim().to_string();
    if !head.is_empty() {
        let up = run(dir, &["for-each-ref", "--format=%(upstream)", &head]).stdout.trim().to_string();
        v.push(head);
        if !up.is_empty() {
            v.push(up);
        }
    }
    if let Some(target) = crate::extras::default_target(dir) {
        let prefix = if target.contains('/') { "refs/remotes/" } else { "refs/heads/" };
        v.push(format!("{prefix}{target}"));
    }
    v.dedup();
    v
}

/// Refs under refs/heads, refs/remotes and refs/tags that lead to a commit: `for-each-ref` skips the ones it can't
/// read (missing or invalid), and a tag of a tree or blob is left out by its peeled type, so the list holds only what
/// the history view keeps (see load_view).
pub fn walkable_refs(dir: &Path) -> Vec<String> {
    // Names only: asking for object types makes for-each-ref stop at a ref whose object is missing.
    let names: Vec<String> = run(dir, &["for-each-ref", "--format=%(refname)%1f%(symref)", "refs/heads", "refs/remotes", "refs/tags"])
        .stdout
        .lines()
        .filter_map(|line| {
            let (name, target) = line.split_once('\x1f')?;
            (!remote_head_pointer(name, target)).then(|| name.to_owned())
        })
        .filter(|l| !l.is_empty())
        .collect();
    if names.is_empty() {
        return names;
    }
    // One answer per ref: "<sha>" when it peels to a commit, "<input> missing" when it doesn't (or is broken).
    let input: String = names.iter().map(|n| format!("{n}^{{commit}}\n")).collect();
    let command = git_command(dir, &["cat-file", "--batch-check=%(objectname)"]);
    let out = crate::read_jobs::run_bytes(command, 64 * 1024 * 1024, Some(input.into_bytes()));
    if !out.ok { return Vec::new(); }
    let answers = String::from_utf8_lossy(&out.stdout).into_owned();
    names.into_iter().zip(answers.lines()).filter(|(_, a)| !a.ends_with(" missing") && !a.trim().is_empty()).map(|(n, _)| n).collect()
}

fn remote_head_pointer(name: &str, target: &str) -> bool {
    !target.is_empty() && name.starts_with("refs/remotes/") && name.ends_with("/HEAD")
}

fn history_tips(dir: &Path, view: &RefView, requested: &[String]) -> GitOut {
    if !view.solo.is_empty() {
        // rev-parse --revs-only stops at the first stale ref. cat-file
        // answers every request, including those after a missing upstream.
        let input: String = requested.iter().filter(|r| !r.contains(['\0', '\r', '\n']))
            .map(|r| format!("{r}^{{commit}}\n")).collect();
        let command = git_command(dir, &["cat-file", "--batch-check=%(objectname)"]);
        let result = crate::read_jobs::run(command, 64 * 1024 * 1024, Some(input.into_bytes()));
        if !result.ok { return result; }
        return GitOut::with(result.stdout.lines()
            .filter(|s| matches!(s.len(), 40 | 64) && s.bytes().all(|b| b.is_ascii_hexdigit()))
            .collect::<Vec<_>>().join("\n"));
    }
    // A symbolic alias must not bring back a hidden tip. Without hidden
    // remote branches, duplicate tips are harmless and no extra read is needed.
    let mut aliases = Vec::new();
    if view.hidden.iter().any(|r| r.starts_with("refs/remotes/")) {
        let refs = run(dir, &["for-each-ref", "--format=%(refname)%1f%(symref)", "refs/remotes"]);
        for (name, target) in refs.stdout.lines().filter_map(|line| line.split_once('\x1f')) {
            if remote_head_pointer(name, target) {
                aliases.push(format!("--exclude={}", name.trim_start_matches("refs/remotes/")));
            }
        }
    }
    let mut args = vec!["rev-parse", "--revs-only"];
    for revision in requested {
        if revision == "--remotes" { args.extend(aliases.iter().map(String::as_str)); }
        args.push(revision);
    }
    run(dir, &args)
}

/// Arguments for `git log` that select the commits the graph should show.
pub fn log_revs(view: &RefView) -> Vec<String> {
    if !view.solo.is_empty() {
        return view.solo.clone();
    }
    let mut out = Vec::new();
    let groups = [("refs/heads/", "--branches"), ("refs/remotes/", "--remotes"), ("refs/tags/", "--tags")];
    for (prefix, flag) in groups {
        for h in &view.hidden {
            if let Some(short) = h.strip_prefix(prefix) {
                out.push(format!("--exclude={short}"));
            }
        }
        out.push(flag.to_string());
    }
    out.push("HEAD".into());
    out
}

#[allow(dead_code)] // used by tests and kept as the simple entry point
pub fn load(dir: &Path, max_commits: usize) -> RepoData {
    load_view(dir, max_commits, &RefView::default())
}

pub fn load_view(dir: &Path, max_commits: usize, view: &RefView) -> RepoData {
    load_view_checked(dir, max_commits, view).unwrap_or_default()
}

pub fn load_view_checked(dir: &Path, max_commits: usize, view: &RefView) -> Result<RepoData, String> {
    let smart_view;
    let view = if view.smart && view.solo.is_empty() {
        smart_view = RefView { solo: smart_refs(dir), ..view.clone() };
        &smart_view
    } else {
        view
    };
    let (filters, path) = view.filter.arguments()?;
    let mut d = RepoData::default();

    // History, newest first, every branch.
    // One more than asked for tells us whether there is more history to load.
    let n = format!("-n{}", max_commits + 1);
    let requested_revs = log_revs(view);

    // What a few small files say right away, so those reads need no Git process (see `RepoFiles`).
    let files = RepoFiles::read(dir);

    // The reads don't depend on each other, and on Windows each Git process costs 20-50 ms just to start,
    // so they run at the same time instead of one after another. The history (resolving its
    // branches first) and the status take longest, so they start first.
    let ((revs, log, mut date_order), refs, head, head_sha, st, wt, sm, remotes, work, gitdir) = std::thread::scope(|s| {
        let log = s.spawn(crate::read_jobs::inherit(|| {
            // Where the history is slow to read and unfiltered, what else it depends on is read
            // alongside the branch tips, so an unchanged first page can be reused.
            let common = files.common.as_deref().filter(|_| filters.is_empty() && path.is_none());
            let (resolved, state) = std::thread::scope(|inner| {
                let state = common.filter(|_| history_is_slow(dir)).map(|common| inner.spawn(crate::read_jobs::inherit(move || history_state(dir, common))));
                let resolved = history_tips(dir, view, &requested_revs);
                (resolved, state.and_then(|state| state.join().ok().flatten()))
            });
            if resolved.ok {
                let revs: Vec<String> = resolved.stdout.lines().map(str::to_owned).collect();
                let date_order = needs_date_order(dir);
                if let Some(log) = state.as_deref().and_then(|state| reused_history(dir, &revs, max_commits, date_order, state)) {
                    return (revs, log, date_order);
                }
                let started = std::time::Instant::now();
                // The Git the page is read with: a page read while the preference changes isn't kept.
                let program = crate::prefs::git_program();
                // Git's plain order, which doesn't have to walk the whole history first, unless
                // it put a parent before its child here (or did before in this repository).
                let (log, date_order) = (|| {
                    if !date_order {
                        let log = history_log(dir, &revs, 0, max_commits, &filters, path, false);
                        let mut seen = std::collections::HashSet::new();
                        if !log.ok || plain_order_holds(&parse_commits(&log.stdout), &mut seen) {
                            return (log, false);
                        }
                        mark_date_order(dir);
                    }
                    (history_log(dir, &revs, 0, max_commits, &filters, path, true), true)
                })();
                #[cfg(test)]
                {
                    *history_memos().reads.entry(dir.to_path_buf()).or_default() += 1;
                }
                if common.is_some() {
                    remember_history(dir, &program, started.elapsed(), &revs, max_commits, date_order, state, &log);
                }
                (revs, log, date_order)
            } else {
                let mut log_args: Vec<&str> = vec!["--literal-pathspecs", "log", "--encoding=UTF-8", "--root"];
                log_args.extend(filters.iter().map(String::as_str));
                log_args.extend(requested_revs.iter().map(|s| s.as_str()));
                log_args.extend(["--date-order", n.as_str(), "--format=%H%x00%P%x00%aN%x00%aE%x00%at%x00%s%x00%b%x00", "--"]);
                log_args.extend(path);
                (requested_revs.clone(), run(dir, &log_args), true)
            }
        }));
        let work = s.spawn(crate::read_jobs::inherit(|| try_status(dir)));
        // Refs (branches, remote branches, tags) with ahead/behind info.
        let refs = s.spawn(crate::read_jobs::inherit(|| {
            run(
                dir,
                &[
                    "for-each-ref",
                    "--format=%(refname)%1f%(objectname)%1f%(*objectname)%1f%(upstream:short)%1f%(upstream:track)%1f%(symref)%1f%(objecttype)%1f%(*objecttype)",
                    "refs/heads",
                    "refs/remotes",
                    "refs/tags",
                ],
            )
        }));
        let head = files.head.is_none().then(|| s.spawn(crate::read_jobs::inherit(|| run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]))));
        let head_sha = files.head.is_none().then(|| s.spawn(crate::read_jobs::inherit(|| run(dir, &["rev-parse", "HEAD"]))));
        let st = files.stash_possible.then(|| s.spawn(crate::read_jobs::inherit(|| run(dir, &["stash", "list", "--encoding=UTF-8", "--format=%H%x1f%gs%x1f%P%x1f%aN%x1f%aE%x1f%at"]))));
        let wt = s.spawn(crate::read_jobs::inherit(|| run(dir, &["worktree", "list", "--porcelain", "-z"])));
        let sm = files.submodules_possible.then(|| s.spawn(crate::read_jobs::inherit(|| run(dir, &["config", "--file", ".gitmodules", "--null", "--get-regexp", r"^submodule\..+\.path$"]))));
        let remotes = s.spawn(crate::read_jobs::inherit(|| run(dir, &["remote", "-v"])));
        let gitdir = files.git_dir.is_none().then(|| s.spawn(crate::read_jobs::inherit(|| run(dir, &["rev-parse", "--git-dir"]))));
        let failed = || GitOut::failed(tr!("core-system-a-git-read-stopped-unexpectedly"));
        // A read that was skipped has nothing to say: an empty result.
        let j = |h: Option<std::thread::ScopedJoinHandle<'_, GitOut>>| h.map_or_else(GitOut::nothing, |h| h.join().unwrap_or_else(|_| failed()));
        let log = log.join().unwrap_or_else(|_| (Vec::new(), failed(), true));
        (log, j(Some(refs)), j(head), j(head_sha), j(st), j(Some(wt)), j(sm), j(Some(remotes)), work.join().unwrap_or_else(|_| Err(tr!("core-system-git-status-read-stopped-unexpectedly").into())), j(gitdir))
    });
    d.history_revs = revs;
    d.history_date_order = date_order;
    // Refs that point at another ref (`refs/heads/alias` -> `refs/heads/main`): HEAD on one of them is
    // left to Git, which follows the chain to the branch it ends at.
    let mut symbolic: Vec<String> = Vec::new();
    let mut nested_tags = Vec::new();
    for line in refs.stdout.lines() {
        let f: Vec<&str> = line.split('\x1f').collect();
        if f.len() < 5 {
            continue;
        }
        let full = f[0].to_string();
        if f.get(5).is_some_and(|target| !target.is_empty()) {
            symbolic.push(full.clone());
        }
        let sha = if f[2].is_empty() { f[1] } else { f[2] }.to_string();
        let (kind, name) = if let Some(n) = full.strip_prefix("refs/heads/") {
            (RefKind::Local, n.to_string())
        } else if let Some(n) = full.strip_prefix("refs/remotes/") {
            if remote_head_pointer(&full, f.get(5).copied().unwrap_or_default()) { continue; }
            (RefKind::Remote, n.to_string())
        } else if let Some(n) = full.strip_prefix("refs/tags/") {
            let target_type = f.get(if f[2].is_empty() { 6 } else { 7 }).copied();
            let target = match target_type {
                Some("commit") => TagTarget::Commit,
                Some("blob") => TagTarget::Blob,
                Some("tree") => TagTarget::Tree,
                Some("tag") => {
                    nested_tags.push(d.refs.len());
                    TagTarget::Unknown
                }
                _ => TagTarget::Unknown,
            };
            d.tags.insert(full.clone(), TagDetails { object_id: f[1].to_owned(), target });
            (RefKind::Tag, n.to_string())
        } else {
            continue;
        };
        let (ahead, behind) = parse_track(f[4]);
        d.refs.push(GitRef { name, full, sha, kind, upstream: f[3].to_string(), upstream_gone: f[4] == "[gone]", ahead, behind });
    }

    // for-each-ref peels only one layer. Resolve nested tags in one batch
    // using immutable object ids from the same listing.
    if !nested_tags.is_empty() {
        let input: String = nested_tags.iter().map(|&i| format!("{}^{{}}\n", d.refs[i].sha)).collect();
        let command = git_command(dir, &["cat-file", "--batch-check=%(objectname) %(objecttype)"]);
        let out = crate::read_jobs::run(command, 64 * 1024 * 1024, Some(input.into_bytes()));
        if out.ok {
            for (index, line) in nested_tags.into_iter().zip(out.stdout.lines()) {
                let Some((sha, kind)) = line.split_once(' ') else { continue };
                let reference = &mut d.refs[index];
                let Some(tag) = d.tags.get_mut(&reference.full) else { continue };
                tag.target = match kind {
                    "commit" => TagTarget::Commit,
                    "tree" => TagTarget::Tree,
                    "blob" => TagTarget::Blob,
                    _ => continue,
                };
                reference.sha = sha.to_owned();
            }
        }
    }

    // The branch and commit HEAD names, from HEAD's file and the refs just listed when those
    // say it for certain, otherwise from Git as before (a detached HEAD at a missing commit,
    // a branch not born yet, HEAD pointing outside refs/heads, a repository format that keeps
    // no HEAD file).
    let (head, head_sha) = match &files.head {
        Some(HeadFile::Detached(sha)) => (GitOut::failed(""), GitOut::with(sha.clone())),
        Some(HeadFile::Branch(full)) => match (full.strip_prefix("refs/heads/"), d.refs.iter().find(|r| &r.full == full)) {
            (Some(name), Some(branch)) if !symbolic.contains(full) => (GitOut::with(name.to_owned()), GitOut::with(branch.sha.clone())),
            _ => (run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]), run(dir, &["rev-parse", "HEAD"])),
        },
        None => (head, head_sha),
    };
    if head.ok {
        d.head_branch = Some(head.stdout.trim().to_string());
    }
    d.head_sha = head_sha.stdout.trim().to_string();

    crate::read_jobs::check()?;

    // Another broken ref (a branch file that is empty or names a missing commit) still stops the whole log. Then read
    // the history again from only the refs `for-each-ref` could read (it skips broken ones with a warning), so one
    // damaged ref never hides the rest of the history. Hidden refs stay hidden.
    // Rule: a ref reached through a
    // pattern is skipped when it is missing, has an invalid name, or doesn't lead to a commit;
    // every other ref is walked.
    let log = if log.ok || !view.solo.is_empty() {
        log
    } else {
        let mut start: Vec<String> = walkable_refs(dir).into_iter().filter(|r| !view.hidden.contains(r)).collect();
        // Windows limits a command line to 32767 characters; with that many refs keep the branches and HEAD.
        if start.iter().map(|s| s.len() + 3).sum::<usize>() > 24_000 {
            start.retain(|r| r.starts_with("refs/heads/"));
        }
        if head_sha.ok {
            start.push("HEAD".into());
        }
        if start.is_empty() {
            log
        } else {
            let mut args: Vec<&str> = vec!["--literal-pathspecs", "log", "--encoding=UTF-8", "--root"];
            args.extend(filters.iter().map(String::as_str));
            args.extend(start.iter().map(|s| s.as_str()));
            args.extend(["--date-order", n.as_str(), "--format=%H%x00%P%x00%aN%x00%aE%x00%at%x00%s%x00%b%x00", "--"]);
            args.extend(path);
            let result = run(dir, &args);
            let mut resolve = vec!["rev-parse", "--revs-only"];
            resolve.extend(start.iter().map(String::as_str));
            d.history_revs = run(dir, &resolve).stdout.lines().map(str::to_owned).collect();
            // The recovery log is read in date order, so later pages must continue in that order.
            date_order = true;
            result
        }
    };
    d.history_date_order = date_order;

    crate::read_jobs::check()?;
    if !log.ok && head_sha.ok { return Err(log.message()); }
    d.commits = parse_commits(&log.stdout);
    if d.commits.len() > max_commits {
        d.commits.truncate(max_commits);
        d.has_more = true;
    }
    for (i, c) in d.commits.iter().enumerate() {
        d.index_of.insert(c.sha.clone(), i);
    }

    for (i, line) in st.stdout.lines().enumerate() {
        let f: Vec<&str> = line.split('\x1f').collect();
        if f.len() == 6 {
            let base = f[2].split_whitespace().next().unwrap_or_default().to_owned();
            d.stashes.push(Stash { index: i, sha: f[0].to_string(), message: f[1].to_string(), base, author: f[3].to_owned(), email: f[4].to_owned(), time: f[5].parse().unwrap_or(0) });
        }
    }

    d.worktrees = parse_worktrees(&wt.stdout);

    for line in sm.stdout.split_terminator('\0') {
        if let Some((_, p)) = line.split_once('\n').filter(|(_, path)| !path.is_empty()) {
            d.submodules.push(p.to_string());
        }
    }

    (d.remotes, d.avatar_source) = crate::avatars::remote_hint(&remotes.stdout);
    d.status = work?;

    let gitdir = files.git_dir.clone().unwrap_or_else(|| gitdir.stdout.trim().to_string());
    let gd = dir.join(gitdir);
    d.bisect = bisect_progress(&gd);
    d.state_note = state_note(&gd);
    d.interactive_pick = gd.join("rebase-merge/gitcraft-cherry-pick").is_file();
    d.empty_pick = gd.join("CHERRY_PICK_HEAD").is_file() && !d.status.conflicted && d.status.staged.is_empty();
    if d.state_note.as_deref() == Some("merging") {
        d.merge_head = read_merge_head(&gd);
        d.merge_msg = crate::rewrite::merge_message(dir);
    } else if let Some(operation) = &d.state_note {
        d.abort_token = read_abort_token(&gd, operation);
    }
    if d.state_note.is_some() {
        d.conflict_labels = Some(crate::rewrite::conflict_labels(dir));
    }
    crate::read_jobs::check()?;
    Ok(d)
}

fn parse_track(s: &str) -> (usize, usize) {
    let mut a = 0;
    let mut b = 0;
    let s = s.trim_matches(['[', ']']);
    for part in s.split(',') {
        let part = part.trim();
        if let Some(n) = part.strip_prefix("ahead ") {
            a = n.parse().unwrap_or(0);
        } else if let Some(n) = part.strip_prefix("behind ") {
            b = n.parse().unwrap_or(0);
        }
    }
    (a, b)
}

/// Shared status rules: recurse into untracked folders and use a 50% rename similarity.
pub fn status_options() -> [String; 2] {
    ["-uall".into(), format!("--find-renames={}%", crate::metrics::STATUS_RENAME_THRESHOLD)]
}

#[cfg(test)]
pub fn status(dir: &Path) -> WorkStatus { try_status(dir).expect("Git status should succeed in this fixture") }

pub fn try_status(dir: &Path) -> Result<WorkStatus, String> {
    let mut w = WorkStatus::default();
    // --no-optional-locks: don't rewrite the index while reading it, so a status check never
    // wakes the .git watcher and starts another refresh.
    // Status lists untracked files, recurses into untracked folders, detects renames between HEAD and the index and
    // between the index and the working folder, and shows both the index and the working folder.
    // -uall = untracked files inside untracked folders; --find-renames=50% = rename detection at a fixed
    // similarity, whatever status.renames says in the person's Git config. Reading must not write the index back,
    // hence --no-optional-locks.
    let options = status_options();
    let o = run(dir, &["--no-optional-locks", "status", "--porcelain=v1", "-z", &options[0], &options[1]]);
    if !o.ok { return Err(o.message()); }
    let mut parts = o.stdout.split('\0').peekable();
    while let Some(entry) = parts.next() {
        if entry.len() < 4 {
            continue;
        }
        let bytes: Vec<char> = entry.chars().collect();
        let x = bytes[0];
        let y = bytes[1];
        let path: String = bytes[3..].iter().collect();
        let is_rename = |status| matches!(status, 'R' | 'C');
        let original = if is_rename(x) || is_rename(y) { parts.next().map(str::to_owned) } else { None };
        if x == 'U' || y == 'U' || (x == 'A' && y == 'A') || (x == 'D' && y == 'D') {
            w.conflicted = true;
            w.unstaged.push(FileChange { path, original_path: None, status: 'U' });
            continue;
        }
        if x == '?' {
            w.unstaged.push(FileChange { path, original_path: None, status: '?' });
            continue;
        }
        if x != ' ' {
            w.staged.push(FileChange { path: path.clone(), original_path: original.clone().filter(|_| is_rename(x)), status: x });
        }
        if y != ' ' {
            w.unstaged.push(FileChange { path, original_path: original.filter(|_| is_rename(y)), status: y });
        }
    }
    Ok(w)
}

pub fn commit_files(dir: &Path, c: &Commit) -> Vec<FileChange> {
    let o = if let Some(p) = c.parents.first() {
        run(dir, &["diff", "--name-status", "-z", "-M", p, &c.sha])
    } else {
        run(dir, &["diff-tree", "--root", "--no-commit-id", "-r", "--name-status", "-z", "-M", &c.sha])
    };
    parse_name_status(&o.stdout)
}

/// `--name-status -z` records: a rename or copy is listed under its new path with status 'R'.
pub fn parse_name_status(text: &str) -> Vec<FileChange> {
    let mut out = Vec::new();
    let mut it = text.split('\0').filter(|s| !s.is_empty());
    while let Some(st) = it.next() {
        let ch = st.chars().next().unwrap_or('M');
        if ch == 'R' || ch == 'C' {
            let original_path = it.next().map(str::to_owned);
            if let Some(newp) = it.next() {
                out.push(FileChange { path: newp.to_string(), original_path, status: 'R' });
            }
        } else if let Some(p) = it.next() {
            out.push(FileChange { path: p.to_string(), original_path: None, status: ch });
        }
    }
    out
}

#[derive(Clone, Debug, PartialEq, Serialize, serde::Deserialize)]
pub enum DiffLineKind {
    Context,
    Added,
    Removed,
    Hunk,
    Meta,
    Limit,
}

#[derive(Clone, Debug, PartialEq, Serialize, serde::Deserialize)]
pub struct DiffLine {
    pub kind: DiffLineKind,
    pub old_no: Option<usize>,
    pub new_no: Option<usize>,
    pub text: String,
}

pub fn parse_diff(text: &str) -> Vec<DiffLine> {
    let mut out = Vec::new();
    let mut old_no = 0usize;
    let mut new_no = 0usize;
    let mut in_hunk = false;
    let mut old_mode = None;
    for line in text.lines() {
        if line.starts_with("diff --git ") {
            in_hunk = false;
            old_mode = None;
        }
        if line.starts_with("@@") {
            in_hunk = true;
            // @@ -a,b +c,d @@
            let mut it = line.split_whitespace().skip(1);
            if let Some(o) = it.next() {
                old_no = o.trim_start_matches('-').split(',').next().and_then(|s| s.parse().ok()).unwrap_or(1);
            }
            if let Some(n) = it.next() {
                new_no = n.trim_start_matches('+').split(',').next().and_then(|s| s.parse().ok()).unwrap_or(1);
            }
            out.push(DiffLine { kind: DiffLineKind::Hunk, old_no: None, new_no: None, text: line.to_string() });
            continue;
        }
        if !in_hunk {
            if let Some(mode) = line.strip_prefix("old mode ") {
                old_mode = Some(mode);
            }
            if let (Some(old), Some(new)) = (old_mode, line.strip_prefix("new mode ")) {
                old_mode = None;
                out.push(DiffLine { kind: DiffLineKind::Meta, old_no: None, new_no: None, text: tr!("core-system-file-mode-changed", old = old, new = new) });
            }
            if line.starts_with("Binary files") {
                out.push(DiffLine { kind: DiffLineKind::Meta, old_no: None, new_no: None, text: line.to_string() });
            }
            continue;
        }
        if let Some(t) = line.strip_prefix('+') {
            out.push(DiffLine { kind: DiffLineKind::Added, old_no: None, new_no: Some(new_no), text: t.to_string() });
            new_no += 1;
        } else if let Some(t) = line.strip_prefix('-') {
            out.push(DiffLine { kind: DiffLineKind::Removed, old_no: Some(old_no), new_no: None, text: t.to_string() });
            old_no += 1;
        } else if line.starts_with('\\') {
            out.push(DiffLine { kind: DiffLineKind::Meta, old_no: None, new_no: None, text: line.to_string() });
        } else {
            let t = line.strip_prefix(' ').unwrap_or(line);
            out.push(DiffLine { kind: DiffLineKind::Context, old_no: Some(old_no), new_no: Some(new_no), text: t.to_string() });
            old_no += 1;
            new_no += 1;
        }
    }
    out
}

/// Where a diff is taken from.
#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
#[serde(tag = "kind", content = "sha")]
pub enum DiffSource {
    Unstaged,
    Staged,
    Commit(String),
    /// Between two points: commits, or a commit and "WORKDIR" (the working folder).
    Range(String, String),
}

pub const WORKDIR: &str = "WORKDIR";

/// Which whitespace changes a diff leaves out.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum Whitespace {
    /// Every change counts.
    #[default]
    Exact,
    /// Changes in whitespace at the end of a line (`--ignore-space-at-eol`).
    LineEnd,
    /// Changes in the amount of whitespace, such as indentation (`--ignore-space-change`).
    Amount,
    /// Ignore change groups made entirely of whitespace-only lines.
    BlankLines,
    /// Every whitespace difference (`--ignore-all-space`).
    All,
}

/// Git's POSIX space class includes the vertical tab, unlike Rust's ASCII predicate.
pub fn is_blank_line(line: &str) -> bool {
    line.bytes().all(|b| b.is_ascii_whitespace() || b == b'\x0b')
}

/// How Git matches the two versions' lines.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum DiffAlgorithm {
    /// Git's own choice: the `diff.algorithm` setting, or Myers.
    #[default]
    Configured,
    Myers,
    Minimal,
    Patience,
    Histogram,
}

/// How a file's diff is made: which whitespace changes it leaves out, how lines are matched and
/// how many unchanged lines surround each change.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(default, rename_all = "camelCase")]
pub struct DiffOptions {
    pub whitespace: Whitespace,
    pub algorithm: DiffAlgorithm,
    /// Unchanged lines shown around each change, from [`DiffOptions::MIN_CONTEXT`] to
    /// [`DiffOptions::MAX_CONTEXT`].
    pub context: u32,
}

impl Default for DiffOptions {
    fn default() -> Self {
        Self { whitespace: Whitespace::Exact, algorithm: DiffAlgorithm::Configured, context: crate::metrics::DIFF_CONTEXT_LINES }
    }
}

impl DiffOptions {
    /// A patch of picked lines needs a line of context to apply without `--unidiff-zero`.
    pub const MIN_CONTEXT: u32 = 1;
    pub const MAX_CONTEXT: u32 = 100;

    /// The options of the former Ignore Whitespace switch.
    pub fn ignoring_whitespace(ignore: bool) -> Self {
        Self { whitespace: if ignore { Whitespace::All } else { Whitespace::Exact }, ..Self::default() }
    }

    /// Whether the diff shows every change, so that parts of it apply to the files as they are.
    /// A diff that leaves whitespace changes out can't be staged, discarded or reverted in parts.
    pub fn exact(&self) -> bool {
        self.whitespace == Whitespace::Exact
    }

    /// The `git diff` arguments for these options; hunks are never merged.
    fn args(&self) -> Vec<String> {
        let context = self.context.clamp(Self::MIN_CONTEXT, Self::MAX_CONTEXT);
        let mut args = vec![format!("-U{context}"), format!("--inter-hunk-context={}", crate::metrics::DIFF_INTERHUNK_LINES)];
        match self.whitespace {
            Whitespace::Exact => {}
            Whitespace::BlankLines => {
                // Git's REG_NEWLINE also sees an empty string after every trailing newline.
                // Match at least one space character and handle empty records separately.
                args.push("--ignore-blank-lines".into());
                args.push("--ignore-matching-lines=^[[:space:]]+$".into());
            }
            Whitespace::LineEnd => args.push("--ignore-space-at-eol".into()),
            Whitespace::Amount => args.push("--ignore-space-change".into()),
            Whitespace::All => args.push("--ignore-all-space".into()),
        }
        let algorithm = match self.algorithm {
            DiffAlgorithm::Configured => None,
            DiffAlgorithm::Myers => Some("myers"),
            DiffAlgorithm::Minimal => Some("minimal"),
            DiffAlgorithm::Patience => Some("patience"),
            DiffAlgorithm::Histogram => Some("histogram"),
        };
        if let Some(algorithm) = algorithm {
            args.push(format!("--diff-algorithm={algorithm}"));
        }
        args
    }
}

#[allow(dead_code)] // used by tests
pub fn file_diff(dir: &Path, src: &DiffSource, path: &str, untracked: bool, parent: Option<&str>) -> Vec<DiffLine> {
    file_diff_opts(dir, src, path, untracked, parent, false)
}

/// Resolve the source path before a rename without losing it at the UI boundary.
pub fn rename_source(dir: &Path, src: &DiffSource, path: &str, parent: Option<&str>) -> String {
    // Auto-refresh can touch index.lock and make the file watcher invalidate this preview.
    let mut args = vec!["--no-optional-locks", "-c", "diff.autoRefreshIndex=false",
        "diff", "--name-status", "-z", "-M", "--no-ext-diff", "--no-textconv"];
    match src {
        DiffSource::Unstaged => {},
        DiffSource::Staged => args.push("--cached"),
        DiffSource::Commit(sha) => {
            if let Some(parent) = parent { args.extend([parent, sha]); }
            else { return path.into(); }
        },
        DiffSource::Range(from, to) => { args.push(from); if to != WORKDIR { args.push(to); } },
    }
    args.push("--");
    let output = run(dir, &args);
    let mut records = output.stdout.split('\0');
    while let Some(status) = records.next() {
        let Some(old) = records.next() else { break };
        if (status.starts_with('R') || status.starts_with('C'))
            && records.next() == Some(path) { return old.into(); }
    }
    path.into()
}

/// Raw unified diff text for a file (used for the hunk view and for building partial patches).
pub fn run_utf8(dir: &Path, args: &[&str]) -> Result<String, String> {
    let mut command = git_cmd(dir); command.args(args);
    let output = crate::read_jobs::run_bytes(command, 64 * 1024 * 1024, None);
    if !output.ok { return Err(String::from_utf8_lossy(&output.stderr).into_owned()); }
    String::from_utf8(output.stdout).map_err(|_| tr!("core-system-partial-changes-and-text-patch-export").into())
}

pub fn diff_text(dir: &Path, src: &DiffSource, path: &str, parent: Option<&str>, ignore_ws: bool) -> String {
    diff_text_impl(dir, src, path, parent, &DiffOptions::ignoring_whitespace(ignore_ws), false, None).unwrap_or_default()
}
pub fn diff_text_checked(dir: &Path, src: &DiffSource, path: &str, parent: Option<&str>, ignore_ws: bool) -> Result<String, String> {
    diff_text_checked_with(dir, src, path, parent, &DiffOptions::ignoring_whitespace(ignore_ws))
}
/// [`diff_text_checked`] made with `options`.
pub fn diff_text_checked_with(dir: &Path, src: &DiffSource, path: &str, parent: Option<&str>, options: &DiffOptions) -> Result<String, String> {
    diff_text_impl(dir, src, path, parent, options, true, None)
}

/// Only display text uses the configured encoding. Paths and structural
/// headers are Git data, and mutations still require strict UTF-8.
fn diff_output(dir: &Path, args: &[&str], strict: bool) -> Result<String, String> {
    if strict { return run_utf8(dir, args); }
    let Some(encoding) = crate::prefs::encoding_for(dir)
        .filter(|&e| e != encoding_rs::UTF_16LE && e != encoding_rs::UTF_16BE)
    else { return Ok(run(dir, args).stdout); };
    let output = crate::read_jobs::run_bytes(git_command(dir, args), 64 * 1024 * 1024, None);
    if !output.ok { return Err(String::from_utf8_lossy(&output.stderr).into_owned()); }
    let mut in_hunk = false;
    let mut text = String::new();
    for line in output.stdout.split_inclusive(|b| *b == b'\n') {
        if line.starts_with(b"diff --git ") { in_hunk = false; }
        if line.starts_with(b"@@ ") { in_hunk = true; }
        if in_hunk && matches!(line.first(), Some(b'+' | b'-' | b' ')) {
            text.push(line[0] as char);
            text.push_str(&encoding.decode(&line[1..]).0);
        } else {
            text.push_str(&String::from_utf8_lossy(line));
        }
    }
    Ok(text)
}

/// `original`: the file's [`rename_source`] when the caller already has it, else it is looked up.
fn diff_text_impl(dir: &Path, src: &DiffSource, path: &str, parent: Option<&str>, options: &DiffOptions, strict: bool, original: Option<&str>) -> Result<String, String> {
    let options = options.args();
    let mut args: Vec<&str> = vec!["--no-optional-locks", "--literal-pathspecs",
        "-c", "diff.autoRefreshIndex=false", "-c", "diff.noprefix=false", "diff", "-M", "--src-prefix=a/", "--dst-prefix=b/", "--no-relative", "--no-color", "--no-ext-diff", "--no-textconv"];
    args.extend(options.iter().map(String::as_str));
    let range;
    match src {
        DiffSource::Unstaged => {}
        DiffSource::Staged => args.push("--cached"),
        DiffSource::Commit(sha) => match parent {
            Some(p) => {
                args.push("-M");
                args.push(p);
                args.push(sha);
            }
            None => {
                let mut a: Vec<&str> = vec!["--literal-pathspecs", "-c", "diff.noprefix=false", "show", "--src-prefix=a/", "--dst-prefix=b/", "--no-relative", "--no-ext-diff", "--no-textconv", "--no-color", "--format="];
                a.extend(options.iter().map(String::as_str));
                a.extend([sha.as_str(), "--", path]);
                return diff_output(dir, &a, strict);
            }
        },
        DiffSource::Range(from, to) => {
            range = (from.clone(), to.clone());
            args.push(range.0.as_str());
            if range.1 != WORKDIR {
                args.push(range.1.as_str());
            }
        }
    }
    args.push("--");
    args.push(path);
    let original = original.map_or_else(|| rename_source(dir, src, path, parent), str::to_owned);
    if original != path { args.push(&original); }
    diff_output(dir, &args, strict)
}

// Bound structured bridge allocations as well as the original file preview bytes.
pub fn diff_within_budget(text: &str) -> bool {
    text.len() <= 512 * 1024 && text.lines().take(5002).count() <= 5000
        && text.lines().filter(|line| line.starts_with("@@")).take(202).count() <= 200
}
fn diff_limit() -> Vec<DiffLine> {
    vec![DiffLine { kind: DiffLineKind::Limit, old_no: None, new_no: None,
        text: tr!("core-system-large-diff-use-the-virtualized-comparison").into() }]
}

pub fn file_diff_opts(dir: &Path, src: &DiffSource, path: &str, untracked: bool, parent: Option<&str>, ignore_ws: bool) -> Vec<DiffLine> {
    file_diff_with(dir, src, path, untracked, parent, &DiffOptions::ignoring_whitespace(ignore_ws))
}

/// A file's diff made with `options`.
pub fn file_diff_with(dir: &Path, src: &DiffSource, path: &str, untracked: bool, parent: Option<&str>, options: &DiffOptions) -> Vec<DiffLine> {
    file_diff_impl(dir, src, path, untracked, parent, options, None)
}

/// [`file_diff_opts`] for a file whose [`rename_source`] is already known: the `original_path`
/// [`crate::files::versions_with_limit`] found for it, or the file itself when it wasn't renamed.
/// Finding the source compares the whole commit or working folder, so opening a diff now does
/// that once instead of twice.
pub fn file_diff_from(dir: &Path, src: &DiffSource, path: &str, untracked: bool, parent: Option<&str>, options: &DiffOptions, original: &str) -> Vec<DiffLine> {
    file_diff_impl(dir, src, path, untracked, parent, options, Some(original))
}

fn file_diff_impl(dir: &Path, src: &DiffSource, path: &str, untracked: bool, parent: Option<&str>, options: &DiffOptions, original: Option<&str>) -> Vec<DiffLine> {
    let text = match src {
        DiffSource::Unstaged if untracked => {
            use std::io::Read;
            let mut content = Vec::new();
            if let Ok(file) = std::fs::File::open(dir.join(path)) {
                let _ = file.take(512 * 1024 + 1).read_to_end(&mut content);
            }
            if content.len() > 512 * 1024 || content.split(|b| *b == b'\n').take(5002).count() > 5000 { return diff_limit(); }
            if content.contains(&0) {
                return vec![DiffLine { kind: DiffLineKind::Meta, old_no: None, new_no: None, text: tr!("core-system-binary-file").into() }];
            }
            let (s, _) = crate::prefs::decode_preview(&content, crate::prefs::encoding_for(dir));
            // This synthetic patch is a single insertion group. Preserve every row
            // of a mixed group so its line numbers still match the working file.
            if options.whitespace == Whitespace::BlankLines && s.lines().all(is_blank_line) {
                return Vec::new();
            }
            let n = s.lines().count();
            let mut t = format!("@@ -0,0 +1,{n} @@\n");
            for l in s.lines() {
                t.push('+');
                t.push_str(l);
                t.push('\n');
            }
            if !s.is_empty() && !s.ends_with('\n') {
                t.push_str("\\ ");
                t.push_str(tr!("diff-formatter-no-final-newline"));
                t.push('\n');
            }
            t
        }
        _ => diff_text_impl(dir, src, path, parent, options, false, original).unwrap_or_default(),
    };
    if !diff_within_budget(&text) { return diff_limit(); }
    parse_diff(&text)
}

pub fn last_commit_message(dir: &Path) -> (String, String) {
    // %s folds a multiline subject. Keep the first physical line in
    // the summary field and all following text, including indentation.
    let o = run(dir, &["log", "--encoding=UTF-8", "-1", "--format=%B"]);
    if !o.ok { return Default::default(); }
    let message = o.stdout.trim_end_matches('\n');
    let (summary, rest) = message.split_once('\n').unwrap_or((message, ""));
    (summary.into(), rest.strip_prefix('\n').unwrap_or(rest).into())
}

pub fn repo_name(path: &Path) -> String {
    path.file_name().map(|s| s.to_string_lossy().into_owned()).unwrap_or_else(|| path.display().to_string())
}

/// Parse both initial history and subsequent pages identically.
pub fn parse_commit_fields(fields: &[&str]) -> Option<Commit> {
    fn valid_sha(value: &str) -> bool { matches!(value.len(), 40 | 64) && value.bytes().all(|byte| byte.is_ascii_hexdigit()) }
    if fields.len() != 7 { return None; }
    let sha = fields[0].trim_start_matches(['\r', '\n']);
    if !valid_sha(sha) || fields[1].split_whitespace().any(|parent| !valid_sha(parent)) { return None; }
    Some(Commit { sha: sha.into(), parents: fields[1].split_whitespace().map(str::to_owned).collect(), author: fields[2].into(), email: fields[3].into(), time: fields[4].parse().ok()?, summary: fields[5].into(), body: fields[6].trim().into() })
}
pub fn parse_commits(text: &str) -> Vec<Commit> {
    let fields: Vec<_> = text.split('\0').collect();
    fields.as_chunks::<7>().0.iter().filter_map(|fields| parse_commit_fields(&fields[..])).collect()
}

/// Repositories whose history Git's plain order printed a parent before its child in (clock skew,
/// or equal times across merges): read in `--date-order` from then on.
fn date_order_repos() -> &'static std::sync::Mutex<std::collections::HashSet<PathBuf>> {
    static REPOS: std::sync::OnceLock<std::sync::Mutex<std::collections::HashSet<PathBuf>>> = std::sync::OnceLock::new();
    REPOS.get_or_init(Default::default)
}

fn needs_date_order(dir: &Path) -> bool {
    date_order_repos().lock().unwrap_or_else(|e| e.into_inner()).contains(dir)
}

fn mark_date_order(dir: &Path) {
    date_order_repos().lock().unwrap_or_else(|e| e.into_inner()).insert(dir.to_path_buf());
}

/// How long reading the first history page has to take before a refresh checks whether the last
/// one can be reused: for a quicker read the check would cost about as much as the read.
const REUSE_HISTORY_AFTER: std::time::Duration = std::time::Duration::from_millis(100);
/// A reused page is read again after this long whatever the checks say. A change made and undone
/// while Git read the page can't be seen afterwards, so this keeps such a page from staying.
const REUSE_HISTORY_FOR: std::time::Duration = std::time::Duration::from_secs(600);

/// The first history page last read in a repository, kept to reuse while nothing it depends on
/// changes. A commit's id covers everything Git stores in it, so the same branch tips list the
/// same history, read the same way, unless something outside the commits changes what the log
/// prints: what [`history_state`] reads.
struct HistoryMemo {
    program: String,
    revs: Vec<String>,
    max: usize,
    date_order: bool,
    state: String,
    log: GitOut,
    read_at: std::time::Instant,
}

#[derive(Default)]
struct HistoryMemos {
    /// Repositories whose first history page took [`REUSE_HISTORY_AFTER`] or longer to read last time.
    slow: std::collections::HashSet<PathBuf>,
    pages: HashMap<PathBuf, HistoryMemo>,
    /// Tests: repositories treated as slow, and how many times each read its first history page.
    #[cfg(test)]
    always_slow: std::collections::HashSet<PathBuf>,
    #[cfg(test)]
    reads: HashMap<PathBuf, usize>,
}

/// The most repositories a page is kept for: each one holds up to a few megabytes.
const HISTORY_MEMOS: usize = 8;

fn history_memos() -> std::sync::MutexGuard<'static, HistoryMemos> {
    static MEMOS: std::sync::OnceLock<std::sync::Mutex<HistoryMemos>> = std::sync::OnceLock::new();
    MEMOS.get_or_init(Default::default).lock().unwrap_or_else(|e| e.into_inner())
}

fn history_is_slow(dir: &Path) -> bool {
    let memos = history_memos();
    #[cfg(test)]
    if memos.always_slow.contains(dir) {
        return true;
    }
    memos.slow.contains(dir)
}

/// The last first page read in `dir`, when it was read from the same branch tips (`revs`), with
/// the same length and order, and nothing else it depends on (`state`) has changed since.
fn reused_history(dir: &Path, revs: &[String], max: usize, date_order: bool, state: &str) -> Option<GitOut> {
    let memos = history_memos();
    let memo = memos.pages.get(dir)?;
    (memo.revs == revs && memo.max == max && memo.date_order == date_order && memo.state == state
        && memo.program == crate::prefs::git_program() && memo.read_at.elapsed() < REUSE_HISTORY_FOR)
        .then(|| GitOut { ok: true, stdout: memo.log.stdout.clone(), stderr: memo.log.stderr.clone() })
}

/// Notes how long the first page took to read and, when it can be reused (`state` was read before
/// it, and `program`, the Git chosen before the read, is still the one chosen), keeps it.
#[allow(clippy::too_many_arguments)]
fn remember_history(dir: &Path, program: &str, took: std::time::Duration, revs: &[String], max: usize, date_order: bool, state: Option<String>, log: &GitOut) {
    let mut memos = history_memos();
    let slow = took >= REUSE_HISTORY_AFTER;
    #[cfg(test)]
    let slow = slow || memos.always_slow.contains(dir);
    if !slow {
        memos.slow.remove(dir);
        memos.pages.remove(dir);
        return;
    }
    memos.slow.insert(dir.to_path_buf());
    let (Some(state), true, true) = (state, log.ok, program == crate::prefs::git_program()) else {
        memos.pages.remove(dir);
        return;
    };
    if !memos.pages.contains_key(dir) && memos.pages.len() >= HISTORY_MEMOS {
        let oldest = memos.pages.iter().min_by_key(|(_, memo)| memo.read_at).map(|(dir, _)| dir.clone());
        memos.pages.remove(&oldest.unwrap_or_default());
    }
    let log = GitOut { ok: true, stdout: log.stdout.clone(), stderr: log.stderr.clone() };
    let memo = HistoryMemo { program: program.to_owned(), revs: revs.to_vec(), max, date_order, state, log, read_at: std::time::Instant::now() };
    memos.pages.insert(dir.to_path_buf(), memo);
}

/// What changes the first history page besides the commits the branch tips lead to: replace refs,
/// grafts, a shallow clone's boundary, the mailmap, and the settings that turn these on or change
/// how the log prints. `common` is the repository's common Git folder. `None` when it can't be
/// told for certain; the history is then always read.
fn history_state(dir: &Path, common: &Path) -> Option<String> {
    // These make Git read the replace refs, grafts or shallow boundary from somewhere else.
    // GIT_CONFIG changes the file `git config` reads below but not the one `git log` uses.
    if ["GIT_REPLACE_REF_BASE", "GIT_GRAFT_FILE", "GIT_SHALLOW_FILE", "GIT_CONFIG"].iter().any(|name| std::env::var_os(name).is_some()) {
        return None;
    }
    // WSL's own Git reads a repository in WSL, with settings the host Git checked here can't see.
    #[cfg(windows)]
    if wsl_location(dir).is_some() {
        return None;
    }
    // Without i18n.logOutputEncoding, the log is printed in i18n.commitEncoding.
    let config = run(dir, &["config", "--get-regexp", r"^(mailmap\.|log\.showsignature$|core\.usereplacerefs$|i18n\.logoutputencoding$|i18n\.commitencoding$)"]);
    // With none of them set Git prints nothing and exits with 1.
    if !config.ok && !(config.stdout.is_empty() && config.stderr.trim().is_empty()) {
        return None;
    }
    // A mailmap read from another file or a blob, and signatures shown in the log, depend on more
    // than is checked here.
    if config.stdout.lines().any(|line| line.starts_with("mailmap.") || line.starts_with("log.showsignature")) {
        return None;
    }
    let mut state = config.stdout;
    for file in [common.join("shallow"), common.join("info").join("grafts"), dir.join(".mailmap"), common.join("reftable").join("tables.list")] {
        state_file(&file, &mut state, |_| true)?;
    }
    state_file(&common.join("packed-refs"), &mut state, |line| line.contains(" refs/replace/"))?;
    loose_replace_refs(&common.join("refs").join("replace"), &mut state)?;
    Some(state)
}

/// The most a state file may hold, and the most loose replace refs, before the state counts as
/// uncertain: checking them must stay much quicker than the read it saves.
const STATE_FILE_BYTES: u64 = 16 * 1024 * 1024;
const LOOSE_REPLACE_REFS: usize = 1000;

/// Adds the lines of `file` that `keep` accepts to `state`, or a mark that there is no such file.
/// `None` when it can't be read, is a link (Git doesn't follow a linked `.mailmap` in the worktree,
/// and this mustn't read outside the repository either), isn't a regular file (reading a pipe
/// could wait for a writer), is larger than [`STATE_FILE_BYTES`], or isn't UTF-8 (a lossy
/// conversion could make two different files look the same).
fn state_file(file: &Path, state: &mut String, keep: impl Fn(&str) -> bool) -> Option<()> {
    match std::fs::symlink_metadata(file) {
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => {
            state.push_str("\0-\0");
            return Some(());
        }
        Ok(metadata) if metadata.is_file() && metadata.len() <= STATE_FILE_BYTES => {}
        _ => return None,
    }
    let bytes = read_regular_file(file, STATE_FILE_BYTES)?;
    let text = std::str::from_utf8(&bytes).ok()?;
    state.push('\0');
    for line in text.split_inclusive('\n').filter(|line| keep(line)) {
        state.push_str(line);
    }
    state.push('\0');
    Some(())
}

/// The contents of `file` if what was opened is a regular file, not a link, of at most `limit`
/// bytes. The checks are made on the opened file, so a link put in its place after an earlier
/// check isn't followed: on Windows the link itself is opened (and isn't a regular file), and
/// elsewhere the opened file must still be the one the path names, not through a link.
fn read_regular_file(file: &Path, limit: u64) -> Option<Vec<u8>> {
    let mut options = std::fs::OpenOptions::new();
    options.read(true);
    #[cfg(windows)]
    std::os::windows::fs::OpenOptionsExt::custom_flags(&mut options, 0x0020_0000); // FILE_FLAG_OPEN_REPARSE_POINT
    let opened = options.open(file).ok()?;
    let metadata = opened.metadata().ok()?;
    if !metadata.is_file() || metadata.len() > limit {
        return None;
    }
    #[cfg(unix)]
    {
        use std::os::unix::fs::MetadataExt;
        let named = std::fs::symlink_metadata(file).ok()?;
        if !named.is_file() || (named.dev(), named.ino()) != (metadata.dev(), metadata.ino()) {
            return None;
        }
    }
    let mut bytes = Vec::new();
    std::io::Read::read_to_end(&mut std::io::Read::take(opened, limit + 1), &mut bytes).ok()?;
    (bytes.len() as u64 <= limit).then_some(bytes)
}

/// Adds the loose replace refs in `folder` (and below it) to `state`, by name and content. `None`
/// when one can't be read, is a link, or is a symbolic ref (its target could change unseen), or
/// there are more than [`LOOSE_REPLACE_REFS`] entries.
fn loose_replace_refs(folder: &Path, state: &mut String) -> Option<()> {
    loose_replace_refs_within(folder, state, &mut 0)
}

fn loose_replace_refs_within(folder: &Path, state: &mut String, seen: &mut usize) -> Option<()> {
    let entries = match std::fs::read_dir(folder) {
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => return Some(()),
        entries => entries.ok()?,
    };
    // Counted while listed, so a huge folder isn't read whole first.
    let mut paths = Vec::new();
    for entry in entries {
        *seen += 1;
        if *seen > LOOSE_REPLACE_REFS {
            return None;
        }
        paths.push(entry.ok()?.path());
    }
    paths.sort();
    for path in paths {
        let metadata = std::fs::symlink_metadata(&path).ok()?;
        let kind = metadata.file_type();
        if kind.is_dir() {
            loose_replace_refs_within(&path, state, seen)?;
        } else if kind.is_file() && metadata.len() <= 1024 {
            let target = String::from_utf8(read_regular_file(&path, 1024)?).ok()?;
            if target.starts_with("ref:") {
                return None;
            }
            state.push_str(&path.to_string_lossy());
            state.push('\0');
            state.push_str(&target);
            state.push('\0');
        } else {
            return None;
        }
    }
    Some(())
}

/// Whether every commit comes before its parents, as the graph needs, given the commits listed
/// earlier (`seen`, by the start of their id), which these are added to. `--date-order`
/// guarantees it but first walks the whole history unless the repository has a commit-graph
/// file; Git's plain order, by commit date, keeps it whenever children aren't dated before
/// their parents.
pub fn plain_order_holds(commits: &[Commit], seen: &mut std::collections::HashSet<u64>) -> bool {
    let key = |sha: &str| u64::from_str_radix(sha.get(..16).unwrap_or(sha), 16).unwrap_or(0);
    let mut ok = true;
    for c in commits {
        // A commit whose parent was listed already: the parent came first.
        if c.parents.iter().any(|p| seen.contains(&key(p))) {
            ok = false;
        }
        seen.insert(key(&c.sha));
    }
    ok
}

/// What a history page gives when Git's plain order turned out wrong for the repository: it is
/// read again from the start in `--date-order`.
pub const HISTORY_REORDERED: &str = "The history is read again in date order.";

#[allow(clippy::too_many_arguments)]
fn history_log(dir: &Path, revs: &[String], offset: usize, max: usize, filters: &[String], path: Option<&str>, date_order: bool) -> GitOut {
    let skip = format!("--skip={offset}");
    let limit = format!("-n{}", max + 1);
    let mut args = vec!["--literal-pathspecs", "log", "--encoding=UTF-8", "--root"];
    args.extend(filters.iter().map(String::as_str));
    args.push("--stdin");
    if date_order {
        args.push("--date-order");
    }
    args.extend([&skip, &limit, "--format=%H%x00%P%x00%aN%x00%aE%x00%at%x00%s%x00%b%x00", "--"]);
    args.extend(path);
    let command = git_command(dir, &args);
    crate::read_jobs::run(command, 64 * 1024 * 1024, Some((revs.join("\n") + "\n").into_bytes()))
}

/// The next page of history, in the order the first page was read in (`date_order`). In
/// Git's plain order the page is checked against the ids listed so far (`seen`); when a parent
/// came before its child, the repository switches to `--date-order` and this gives
/// [`HISTORY_REORDERED`].
#[allow(clippy::too_many_arguments)]
pub fn history_page_in(dir: &Path, revs: &[String], offset: usize, max: usize, filter: &HistoryFilter, date_order: bool, seen: &mut std::collections::HashSet<u64>) -> Result<(Vec<Commit>, bool), String> {
    if revs.is_empty() || revs.iter().any(|r| !matches!(r.len(), 40 | 64) || !r.bytes().all(|b| b.is_ascii_hexdigit())) {
        return Err(tr!("core-system-history-changed-reload-the-repository-to").into());
    }
    let (filters, path) = filter.arguments()?;
    let output = history_log(dir, revs, offset, max, &filters, path, date_order);
    if !output.ok { return Err(output.message()); }
    let mut commits = parse_commits(&output.stdout);
    if !date_order && !plain_order_holds(&commits, seen) {
        mark_date_order(dir);
        return Err(HISTORY_REORDERED.into());
    }
    let has_more = commits.len() > max;
    commits.truncate(max);
    Ok((commits, has_more))
}

pub fn history_page(dir: &Path, revs: &[String], offset: usize, max: usize, filter: &HistoryFilter) -> Result<(Vec<Commit>, bool), String> {
    history_page_in(dir, revs, offset, max, filter, true, &mut Default::default())
}

#[cfg(test)]
mod paging_tests {
    use super::*;
    #[test]
    fn only_explicit_network_commands_qualify_for_hosting_credentials() {
        for args in [vec!["commit", "--message", "push"], vec!["-c", "test=fetch", "checkout", "main"], vec!["stash", "push"], vec!["remote", "add", "origin"]] {
            assert!(!uses_network_credentials(&args));
        }
        for args in [vec!["fetch"], vec!["-c", "test=value", "push"], vec!["lfs", "pull"], vec!["submodule", "update"], vec!["ls-remote"]] {
            assert!(uses_network_credentials(&args));
        }
    }
    #[test]
    fn cherry_pick_state_survives_committing_a_conflicted_step() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        let run_checked = |args: &[&str]| {
            let output = run(dir, args);
            assert!(output.ok, "{args:?}: {}", output.message());
        };
        run_checked(&["init", "-b", "main"]);
        run_checked(&["config", "user.name", "GitCraft Test"]);
        run_checked(&["config", "user.email", "test@example.invalid"]);
        let write = |file, content| std::fs::write(dir.join(file), content).unwrap();
        write("sample.txt", "base");
        run_checked(&["add", "--all"]);
        run_checked(&["commit", "-m", "base"]);
        run_checked(&["switch", "-c", "source"]);
        write("sample.txt", "from source");
        run_checked(&["commit", "-am", "source change"]);
        let first = run(dir, &["rev-parse", "HEAD"]).stdout.trim().to_owned();
        write("remaining.txt", "remaining change");
        run_checked(&["add", "--all"]);
        run_checked(&["commit", "-m", "second change"]);
        let second = run(dir, &["rev-parse", "HEAD"]).stdout.trim().to_owned();
        run_checked(&["switch", "main"]);
        write("sample.txt", "from main");
        run_checked(&["commit", "-am", "main change"]);
        assert!(!run(dir, &["cherry-pick", &first, &second]).ok);

        write("sample.txt", "resolved");
        run_checked(&["add", "sample.txt"]);
        run_checked(&["commit", "-m", "resolved first step"]);
        let git_dir = dir.join(".git");
        assert!(!git_dir.join("CHERRY_PICK_HEAD").exists());
        assert_eq!(state_note(&git_dir).as_deref(), Some("cherry-picking"));
        assert!(read_abort_token(&git_dir, "cherry-picking").is_some());

        run_checked(&["cherry-pick", "--continue"]);
        assert!(dir.join("remaining.txt").is_file());
        assert_eq!(state_note(&git_dir), None);
    }

    #[test]
    fn history_pages_keep_their_snapshot_when_a_branch_moves() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        assert!(run(dir, &["init", "-b", "main"]).ok);
        assert!(run(dir, &["config", "user.name", "Test"]).ok);
        assert!(run(dir, &["config", "user.email", "test@example.com"]).ok);
        for name in ["one", "two", "three", "four"] {
            assert!(run(dir, &["commit", "--allow-empty", "-m", name]).ok);
        }
        let original = load_view(dir, 2, &RefView::default());
        assert!(original.has_more);
        let all = load_view(dir, 20, &RefView::default());
        assert!(run(dir, &["commit", "--allow-empty", "-m", "new tip"]).ok);
        let (page, more) = history_page(dir, &original.history_revs, 2, 2, &HistoryFilter::default()).unwrap();
        assert!(!more);
        let many_tips = vec![original.history_revs[0].clone(); 1000];
        let (many, _) = history_page(dir, &many_tips, 0, 2, &HistoryFilter::default()).unwrap();
        assert_eq!(many[0].sha, original.commits[0].sha);
        let actual: Vec<_> = original.commits.iter().chain(page.iter()).map(|c| &c.sha).collect();
        assert_eq!(actual, all.commits.iter().map(|c| &c.sha).collect::<Vec<_>>());
        assert!(history_page(dir, &["--all".into()], 0, 2, &HistoryFilter::default()).is_err());
    }

    /// main: A then C; branch x: B on A but dated before A (clock skew). Git's
    /// plain order lists A before its child B.
    fn skewed_repo() -> tempfile::TempDir {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "test@example.com"], &["config", "commit.gpgsign", "false"]] {
            assert!(run(dir, args).ok);
        }
        let commit = |msg: &str, at: &str| {
            let date = format!("{at} +0000");
            assert!(run_env(dir, &["commit", "-q", "--allow-empty", "-m", msg], &[("GIT_AUTHOR_DATE", &date), ("GIT_COMMITTER_DATE", &date)]).ok);
        };
        commit("A", "1600001000");
        assert!(run(dir, &["checkout", "-q", "-b", "x"]).ok);
        commit("B", "1600000500");
        assert!(run(dir, &["checkout", "-q", "main"]).ok);
        commit("C", "1600002000");
        temp
    }

    fn children_first(commits: &[Commit]) -> bool {
        let mut seen = std::collections::HashSet::new();
        plain_order_holds(commits, &mut seen)
    }

    #[test]
    fn history_is_read_in_plain_order_unless_a_parent_would_come_first() {
        // Ordinary history: the plain order, which needn't walk everything first.
        let plain = tempfile::tempdir().unwrap();
        let dir = plain.path();
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "test@example.com"]] {
            assert!(run(dir, args).ok);
        }
        for name in ["one", "two", "three"] {
            assert!(run(dir, &["commit", "-q", "--allow-empty", "-m", name]).ok);
        }
        let data = load_view(dir, 10, &RefView::default());
        assert!(!data.history_date_order);
        assert_eq!(data.commits.len(), 3);
        // Clock skew on the first page: read again in date order, children before parents.
        let skewed = skewed_repo();
        let data = load_view(skewed.path(), 10, &RefView::default());
        assert!(data.history_date_order);
        assert_eq!(data.commits.len(), 3);
        assert!(children_first(&data.commits));
        let mut seen = std::collections::HashSet::new();
        let plain_log = parse_commits(&history_log(skewed.path(), &data.history_revs, 0, 10, &[], None, false).stdout);
        assert!(!plain_order_holds(&plain_log, &mut seen), "the fixture must trip the plain order");
    }

    #[test]
    fn a_later_page_in_the_wrong_order_switches_to_date_order() {
        let skewed = skewed_repo();
        let dir = skewed.path();
        // One commit per page: the first page alone is in order.
        let first = load_view(dir, 1, &RefView::default());
        assert!(!first.history_date_order);
        assert!(first.has_more);
        let mut seen = std::collections::HashSet::new();
        plain_order_holds(&first.commits, &mut seen);
        let next = history_page_in(dir, &first.history_revs, 1, 2, &HistoryFilter::default(), false, &mut seen);
        assert_eq!(next.unwrap_err(), HISTORY_REORDERED);
        // Read again: date order from the start.
        let again = load_view(dir, 10, &RefView::default());
        assert!(again.history_date_order);
        assert!(children_first(&again.commits));
    }
}

#[derive(Serialize)]
pub struct CommitFile {
    #[serde(flatten)] pub change: FileChange,
    pub storage: Option<String>,
}

pub fn commit_file_entries(dir: &Path, commit: &Commit) -> Vec<CommitFile> {
    stash_untracked_entries(dir, commit, commit_files(dir, commit))
}

/// A commit's files, including extra working and index entries saved by a stash.
pub fn stash_untracked_entries(dir: &Path, commit: &Commit, changes: Vec<FileChange>) -> Vec<CommitFile> {
    let mut files: Vec<_> = changes.into_iter().map(|change| CommitFile { change, storage: None }).collect();
    // A stash's index commit has precisely the stash base as its parent. Its optional
    // third parent is a root commit containing the saved untracked files.
    if matches!(commit.parents.len(), 2 | 3) {
        let index_parent = run(dir, &["show", "-s", "--encoding=UTF-8", "--format=%P", &commit.parents[1]]);
        if !index_parent.ok || index_parent.stdout.trim() != commit.parents[0] {
            return files;
        }
        // An edit can exist only in the index if the working version
        // matches the base. Avoid treating ordinary merges as stashes.
        let mut included: std::collections::HashSet<_> = files.iter().map(|entry| entry.change.path.clone()).collect();
        let listed = run(dir, &["stash", "list", "--encoding=UTF-8", "--format=%H"]);
        if !listed.ok || !listed.stdout.lines().any(|sha| sha == commit.sha) {
            return files;
        }
        let staged = run(dir, &["diff", "--name-status", "-z", "-M", &commit.parents[0], &commit.parents[1]]);
        if staged.ok {
            for change in parse_name_status(&staged.stdout) {
                if included.insert(change.path.clone()) {
                    files.push(CommitFile { change, storage: Some(commit.parents[1].clone()) });
                }
            }
        }
        if commit.parents.len() != 3 { return files; }
        let untracked_parent = run(dir, &["show", "-s", "--encoding=UTF-8", "--format=%P", &commit.parents[2]]);
        if untracked_parent.ok && untracked_parent.stdout.trim().is_empty() {
            let names = run(dir, &["ls-tree", "-r", "--name-only", "-z", &commit.parents[2]]);
            for path in names.stdout.split('\0').filter(|s| !s.is_empty()) {
                if !included.contains(path) {
                    files.push(CommitFile { change: FileChange { path: path.into(), original_path: None, status: 'A' }, storage: Some(commit.parents[2].clone()) });
                }
            }
        }
    }
    files
}

#[cfg(test)]
mod preview_index_tests {
    use super::*;

    /// Opening an unstaged diff must not write the index. A write wakes the .git watcher, which
    /// refreshes the status, drops the diff and reads it again; on some setups that never ends
    /// and the diff stays on "Loading…" (issue #79).
    #[test]
    fn unstaged_previews_leave_the_index_untouched() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "test@example.com"], &["config", "commit.gpgsign", "false"]] {
            assert!(run(dir, args).ok);
        }
        std::fs::write(dir.join("modify.txt"), "one\ntwo\n").unwrap();
        std::fs::write(dir.join("touched.txt"), "same\n").unwrap();
        assert!(run(dir, &["add", "."]).ok);
        assert!(run(dir, &["commit", "-q", "-m", "init"]).ok);
        std::fs::write(dir.join("modify.txt"), "one\nchanged\n").unwrap();
        // Same content, new timestamp: Git's stat data no longer matches, which is what makes
        // `git diff` refresh and rewrite the index when it is allowed to.
        let later = std::time::SystemTime::now() + std::time::Duration::from_secs(120);
        for file in ["modify.txt", "touched.txt"] {
            std::fs::File::options().write(true).open(dir.join(file)).unwrap().set_modified(later).unwrap();
        }
        let index = dir.join(".git").join("index");
        let before = std::fs::read(&index).unwrap();

        for file in ["modify.txt", "touched.txt"] {
            rename_source(dir, &DiffSource::Unstaged, file, None);
            diff_text(dir, &DiffSource::Unstaged, file, None, false);
            file_diff_opts(dir, &DiffSource::Unstaged, file, false, None, false);
        }
        let lines = file_diff_opts(dir, &DiffSource::Unstaged, "modify.txt", false, None, false);
        assert!(lines.iter().any(|line| line.kind == DiffLineKind::Added && line.text.contains("changed")));

        assert_eq!(std::fs::read(&index).unwrap(), before, "an unstaged preview rewrote .git/index");
        assert!(!dir.join(".git").join("index.lock").exists());
    }
}

#[cfg(test)]
mod repo_files_tests {
    use super::*;

    fn git(dir: &Path, args: &[&str]) {
        let out = run(dir, args);
        assert!(out.ok, "git {args:?} in {}: {}", dir.display(), out.stderr);
    }

    fn init(dir: &Path) {
        std::fs::create_dir_all(dir).unwrap();
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "test@example.com"], &["config", "commit.gpgsign", "false"]] {
            git(dir, args);
        }
    }

    fn commit(dir: &Path, file: &str, text: &str) {
        std::fs::write(dir.join(file), text).unwrap();
        git(dir, &["add", "."]);
        git(dir, &["commit", "-q", "-m", file]);
    }

    /// What reading a repository reports for HEAD, the stash and the submodules is what Git itself says.
    fn matches_git(dir: &Path, label: &str) {
        let data = load_view_checked(dir, 50, &RefView::default()).unwrap_or_else(|error| panic!("{label}: {error}"));
        let head = run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]);
        assert_eq!(data.head_branch, head.ok.then(|| head.stdout.trim().to_owned()), "{label}: branch");
        assert_eq!(data.head_sha, run(dir, &["rev-parse", "HEAD"]).stdout.trim(), "{label}: head commit");
        assert_eq!(data.stashes.len(), run(dir, &["stash", "list"]).stdout.lines().count(), "{label}: stashes");
        let modules: Vec<String> = run(dir, &["config", "--file", ".gitmodules", "--null", "--get-regexp", r"^submodule\..+\.path$"]).stdout.split_terminator('\0').filter_map(|line| line.split_once('\n').map(|(_, path)| path.to_owned())).collect();
        assert_eq!(data.submodules, modules, "{label}: submodules");
        let folder = run(dir, &["rev-parse", "--absolute-git-dir"]).stdout.trim().replace('\\', "/");
        let known = RepoFiles::git_dir(dir).map(|name| dir.join(name).canonicalize().unwrap().to_string_lossy().replace('\\', "/"));
        if let Some(known) = known {
            assert_eq!(known.trim_start_matches("//?/"), folder.trim_start_matches("//?/"), "{label}: git folder");
        }
    }

    #[test]
    fn head_stash_and_submodules_read_from_files_match_what_git_says() {
        let temp = tempfile::tempdir().unwrap();
        let root = temp.path().to_path_buf();
        let dir = root.join("repo");
        init(&dir);
        matches_git(&dir, "no commit yet");

        commit(&dir, "a.txt", "one\n");
        matches_git(&dir, "a branch");

        git(&dir, &["checkout", "-q", "-b", "feature/deep"]);
        commit(&dir, "b.txt", "two\n");
        matches_git(&dir, "a branch with a slash");

        std::fs::write(dir.join("a.txt"), "changed\n").unwrap();
        git(&dir, &["stash", "push", "-q"]);
        matches_git(&dir, "a stash");
        git(&dir, &["pack-refs", "--all"]);
        matches_git(&dir, "packed references");
        git(&dir, &["stash", "drop", "-q"]);
        matches_git(&dir, "the stash dropped");

        let linked = root.join("linked");
        git(&dir, &["worktree", "add", "-q", linked.to_str().unwrap(), "-b", "second"]);
        matches_git(&linked, "a linked worktree");
        std::fs::write(linked.join("c.txt"), "x\n").unwrap();
        git(&linked, &["add", "."]);
        git(&linked, &["stash", "push", "-q"]);
        matches_git(&linked, "a linked worktree with a stash");
        matches_git(&dir, "the main worktree, with another one linked");

        let library = root.join("library");
        init(&library);
        commit(&library, "lib.txt", "lib\n");
        git(&dir, &["-c", "protocol.file.allow=always", "submodule", "add", "-q", library.to_str().unwrap(), "vendor/library"]);
        matches_git(&dir, "a submodule");
        matches_git(&dir.join("vendor").join("library"), "inside the submodule");

        let sha = run(&dir, &["rev-parse", "HEAD"]).stdout.trim().to_owned();
        git(&dir, &["checkout", "-q", "--detach"]);
        matches_git(&dir, "a detached HEAD");
        assert_eq!(load_view_checked(&dir, 50, &RefView::default()).unwrap().head_sha, sha);
    }

    #[test]
    fn head_files_are_read_only_when_they_say_it_for_certain() {
        let temp = tempfile::tempdir().unwrap();
        let folder = temp.path();
        let write = |text: &str| std::fs::write(folder.join("HEAD"), text).unwrap();
        let sha = "0123456789abcdef0123456789abcdef01234567";
        write("ref: refs/heads/main\n");
        assert!(matches!(RepoFiles::head(folder), Some(HeadFile::Branch(name)) if name == "refs/heads/main"));
        write(&format!("{sha}\n"));
        assert!(matches!(RepoFiles::head(folder), Some(HeadFile::Detached(found)) if found == sha));
        // The reftable format's placeholder, an unknown form and a damaged file ask Git instead.
        for text in ["ref: refs/heads/.invalid\n", "ref: HEAD\n", "not a commit\n", "0123456789abcdef\n", ""] {
            write(text);
            assert!(RepoFiles::head(folder).is_none(), "{text:?}");
        }
        std::fs::remove_file(folder.join("HEAD")).unwrap();
        assert!(RepoFiles::head(folder).is_none());
    }

    #[test]
    fn forms_the_files_cannot_state_for_certain_are_left_to_git() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        // A folder name may end in a space, which a trimmed path would lose; one in the middle stays.
        std::fs::write(dir.join(".git"), "gitdir: ../with space/x \n").unwrap();
        assert_eq!(RepoFiles::git_dir(dir), None);
        std::fs::write(dir.join(".git"), "gitdir: ../with space/x\r\n").unwrap();
        assert_eq!(RepoFiles::git_dir(dir).as_deref(), Some("../with space/x"));
        // Uppercase commit ids are written the way Git prints them.
        let folder = dir.join("g");
        std::fs::create_dir(&folder).unwrap();
        std::fs::write(folder.join("HEAD"), "0123456789ABCDEF0123456789ABCDEF01234567\n").unwrap();
        assert!(matches!(RepoFiles::head(&folder), Some(HeadFile::Detached(sha)) if sha == "0123456789abcdef0123456789abcdef01234567"));
        // HEAD as a link to the branch (core.preferSymlinkRefs) reads as the branch's commit: ask Git.
        std::fs::remove_file(folder.join("HEAD")).unwrap();
        std::fs::write(folder.join("target"), "0123456789abcdef0123456789abcdef01234567\n").unwrap();
        #[cfg(unix)]
        let linked = std::os::unix::fs::symlink(folder.join("target"), folder.join("HEAD")).is_ok();
        #[cfg(windows)]
        let linked = std::os::windows::fs::symlink_file(folder.join("target"), folder.join("HEAD")).is_ok();
        if linked {
            assert!(RepoFiles::head(&folder).is_none());
        }
    }

    #[test]
    fn whitespace_in_the_git_file_and_commondir_is_kept_or_left_to_git() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        // Git removes `gitdir: ` and the line ending, so a name may begin with a space; one that
        // would change by trimming is left to Git, as is a file without the space after the colon.
        let git_file = |text: &str| {
            std::fs::write(dir.join(".git"), text).unwrap();
            RepoFiles::git_dir(dir)
        };
        assert_eq!(git_file("gitdir: ./ store.git\n").as_deref(), Some("./ store.git"));
        assert_eq!(git_file("gitdir:  store.git\n"), None);
        assert_eq!(git_file("gitdir:store.git\n"), None);
        assert_eq!(git_file("gitdir: store.git\r\n").as_deref(), Some("store.git"));
        assert_eq!(git_file("gitdir: store.git").as_deref(), Some("store.git"));
        assert_eq!(git_file("gitdir: store\n.git\n"), None);
        assert_eq!(git_file("gitdir: store\r.git\r\n"), None);

        // The common folder of a linked worktree: a path that trimming would change is unknown (the
        // stash is then asked of Git), while the line ending alone is removed.
        std::fs::write(dir.join(".git"), "gitdir: wt\n").unwrap();
        std::fs::create_dir_all(dir.join("wt")).unwrap();
        std::fs::create_dir_all(dir.join("common")).unwrap();
        let common = |text: &str| {
            std::fs::write(dir.join("wt").join("commondir"), text).unwrap();
            RepoFiles::read_unless(dir, false).stash_possible
        };
        assert!(!common("../common\r\n"), "no stash reflog there");
        assert!(common("../common \n"), "a path that trimming would change is not guessed");
        assert!(common(" ../common\n"));
        std::fs::create_dir_all(dir.join("common").join("logs").join("refs")).unwrap();
        std::fs::write(dir.join("common").join("logs").join("refs").join("stash"), "").unwrap();
        assert!(common("../common\r\n"));
    }

    #[test]
    fn a_repository_that_git_is_pointed_at_elsewhere_is_left_to_git() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path().join("repo");
        init(&dir);
        commit(&dir, "a.txt", "one\n");
        let own = RepoFiles::read_unless(&dir, false);
        assert!(own.head.is_some() && own.git_dir.is_some());
        // With GIT_DIR or GIT_COMMON_DIR set, nothing is read from this folder's own files.
        let elsewhere = RepoFiles::read_unless(&dir, true);
        assert!(elsewhere.head.is_none() && elsewhere.git_dir.is_none());
        assert!(elsewhere.stash_possible && elsewhere.submodules_possible);
    }

    #[cfg(unix)]
    #[test]
    fn a_head_that_is_not_a_plain_file_is_left_to_git_without_reading_it() {
        let temp = tempfile::tempdir().unwrap();
        let folder = temp.path();
        // Reading a pipe would wait for a writer.
        if std::process::Command::new("mkfifo").arg(folder.join("HEAD")).status().is_ok_and(|status| status.success()) {
            assert!(RepoFiles::head(folder).is_none());
        }
        std::fs::remove_file(folder.join("HEAD")).ok();
        std::fs::create_dir(folder.join("HEAD")).unwrap();
        assert!(RepoFiles::head(folder).is_none());
    }

    #[test]
    fn a_head_on_a_branch_that_points_at_another_follows_it_like_git() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path().join("repo");
        init(&dir);
        commit(&dir, "a.txt", "one\n");
        git(&dir, &["symbolic-ref", "refs/heads/alias", "refs/heads/main"]);
        git(&dir, &["symbolic-ref", "HEAD", "refs/heads/alias"]);
        assert_eq!(run(&dir, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim(), "main");
        matches_git(&dir, "HEAD on an alias of main");
        assert_eq!(load_view_checked(&dir, 50, &RefView::default()).unwrap().head_branch.as_deref(), Some("main"));
    }

    #[test]
    fn a_git_file_names_the_git_folder_of_a_linked_worktree() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        assert_eq!(RepoFiles::git_dir(dir), None);
        std::fs::write(dir.join(".git"), "gitdir: ../main/.git/worktrees/x\n").unwrap();
        assert_eq!(RepoFiles::git_dir(dir).as_deref(), Some("../main/.git/worktrees/x"));
        std::fs::write(dir.join(".git"), "something else\n").unwrap();
        assert_eq!(RepoFiles::git_dir(dir), None);
        std::fs::remove_file(dir.join(".git")).unwrap();
        std::fs::create_dir(dir.join(".git")).unwrap();
        assert_eq!(RepoFiles::git_dir(dir).as_deref(), Some(".git"));
    }
}

#[cfg(test)]
mod detached_read_tests {
    use super::*;

    /// While it lives, Git sees none of the settings of the person running the tests (an empty
    /// global configuration and no system one) and none of the variables that point it at another
    /// repository, read attributes from a commit or supply hooks to `git init`, so the fixture can't
    /// write to another repository or depend on the setup of the person running the tests. The
    /// previous values come back when it is dropped.
    struct Isolated(Vec<(&'static str, Option<std::ffi::OsString>)>);

    impl Isolated {
        fn new(folder: &Path) -> Isolated {
            let global = folder.join("global-config");
            std::fs::write(&global, "").unwrap();
            let mut saved = Vec::new();
            for name in ["GIT_CONFIG_GLOBAL", "GIT_CONFIG_NOSYSTEM", "GIT_DIR", "GIT_WORK_TREE", "GIT_COMMON_DIR", "GIT_INDEX_FILE", "GIT_OBJECT_DIRECTORY",
                "GIT_ALTERNATE_OBJECT_DIRECTORIES", "GIT_CONFIG", "GIT_CONFIG_PARAMETERS", "GIT_CONFIG_COUNT", "GIT_GRAFT_FILE", "GIT_NO_REPLACE_OBJECTS",
                "GIT_REPLACE_REF_BASE", "GIT_PREFIX", "GIT_SHALLOW_FILE", "GIT_IMPLICIT_WORK_TREE", "GIT_TEMPLATE_DIR", "GIT_ATTR_SOURCE"] {
                saved.push((name, std::env::var_os(name)));
                std::env::remove_var(name);
            }
            std::env::set_var("GIT_CONFIG_GLOBAL", &global);
            std::env::set_var("GIT_CONFIG_NOSYSTEM", "1");
            Isolated(saved)
        }
    }

    impl Drop for Isolated {
        fn drop(&mut self) {
            for (name, value) in &self.0 {
                match value {
                    Some(value) => std::env::set_var(name, value),
                    None => std::env::remove_var(name),
                }
            }
        }
    }

    #[test]
    fn only_read_only_git_commands_start_without_a_console() {
        let git = std::ffi::OsString::from(crate::prefs::git_program());
        for args in [&["--no-optional-locks", "status", "--porcelain=v1", "-z"][..], &["--no-optional-locks", "-c", "diff.autoRefreshIndex=false", "diff", "--name-status"],
            &["--literal-pathspecs", "log", "-n1"], &["config", "--file", ".gitmodules", "--null", "--get-regexp", r"^submodule\..+\.path$"], &["config", "--get", "core.autocrlf"],
            &["stash", "list"], &["worktree", "list", "--porcelain", "-z"], &["remote"], &["remote", "-v"], &["remote", "get-url", "--", "origin"], &["cat-file", "--batch-check"],
            &["rev-parse", "--show-toplevel"], &["for-each-ref", "refs/heads"], &["show", "HEAD:file"], &["blame", "--porcelain", "file"]] {
            assert!(starts_detached(&git, args), "{args:?}");
        }
        for args in [&["fetch"][..], &["ls-remote", "origin"], &["-c", "x=y", "push"], &["commit", "-m", "status"], &["config", "user.name", "Someone"],
            &["stash", "push"], &["remote", "add", "origin", "url"], &["remote", "-v", "update"], &["remote", "-v", "show", "origin"], &["remote", "-v", "prune", "origin"],
            &["worktree", "add", "folder"], &["lfs", "env"], &["-c", "alias.x=!sh", "x"], &["apply", "--check"]] {
            assert!(!starts_detached(&git, args), "{args:?}");
        }
        assert!(!starts_detached(std::ffi::OsStr::new("ssh-keygen"), &["status"]), "only the configured Git program is detached");
    }

    /// A read started without a console still runs what Git starts for it: a clean filter during
    /// status, and signature checking for `%G?`.
    #[test]
    fn detached_reads_still_run_filters_and_signature_checks() {
        let settings = tempfile::tempdir().unwrap();
        let _isolated = Isolated::new(settings.path());
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        let checked = |args: &[&str]| { let out = run(dir, args); assert!(out.ok, "{args:?}: {}", out.message()); out };
        // The clean filter leaves a mark each time it runs, in the working folder Git runs it in.
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "test@example.com"], &["config", "commit.gpgsign", "false"],
            &["config", "filter.mark.clean", "echo ran >>filter-ran; cat"], &["config", "filter.mark.required", "true"]] {
            checked(args);
        }
        std::fs::write(dir.join(".gitattributes"), "*.txt filter=mark\n").unwrap();
        std::fs::write(dir.join("a.txt"), "abc\n").unwrap();
        checked(&["add", "a.txt", ".gitattributes"]);
        checked(&["commit", "-q", "-m", "base"]);
        // Status only reads a file through the filter when its size alone doesn't show it changed:
        // the same size with another time and content.
        let rewrite = |text: &str, days: u64| {
            std::fs::write(dir.join("a.txt"), text).unwrap();
            let when = std::time::SystemTime::UNIX_EPOCH + std::time::Duration::from_secs(1_600_000_000 - days * 86_400);
            std::fs::File::options().write(true).open(dir.join("a.txt")).unwrap().set_modified(when).unwrap();
        };
        let _ = std::fs::remove_file(dir.join("filter-ran"));
        rewrite("xyz\n", 1);
        let status = try_status(dir).expect("status with the clean filter");
        assert!(dir.join("filter-ran").exists(), "status ran the clean filter");
        assert!(status.unstaged.iter().any(|file| file.path == "a.txt" && file.status == 'M'));
        // A required filter that fails makes status fail.
        checked(&["config", "filter.mark.clean", "false"]);
        rewrite("xyw\n", 2);
        assert!(try_status(dir).is_err(), "a failing required clean filter fails status");
        // Git stops such a read with a fatal error, and on Windows a detached read is then tried
        // again with the console, for a filter that needs one: the filter runs twice as often as
        // in one plain `git status`.
        checked(&["config", "filter.mark.clean", "echo ran >>filter-ran; false"]);
        let runs = || std::fs::read_to_string(dir.join("filter-ran")).unwrap_or_default().lines().count();
        let _ = std::fs::remove_file(dir.join("filter-ran"));
        rewrite("xyv
", 3);
        let plain = git_cmd(dir).args(["--no-optional-locks", "status", "--porcelain=v1", "-z"]).output().unwrap();
        assert_eq!(plain.status.code(), Some(128), "a failing required filter is fatal");
        let once = runs();
        assert!(once > 0);
        let _ = std::fs::remove_file(dir.join("filter-ran"));
        assert!(try_status(dir).is_err());
        assert_eq!(runs(), if cfg!(windows) { 2 * once } else { once }, "tried again with the console on Windows");
        checked(&["config", "filter.mark.clean", "cat"]);

        // SSH signing needs ssh-keygen; skip that half where it isn't installed.
        let key = dir.join("signing-key");
        let keygen = std::process::Command::new("ssh-keygen").args(["-q", "-t", "ed25519", "-N", "", "-C", "test", "-f"]).arg(&key).output();
        if !keygen.is_ok_and(|out| out.status.success()) {
            eprintln!("ssh-keygen is not available: signature checking not tested");
            return;
        }
        let public = std::fs::read_to_string(dir.join("signing-key.pub")).unwrap();
        std::fs::write(dir.join("allowed-signers"), format!("test@example.com {public}")).unwrap();
        let key = key.to_string_lossy().replace('\\', "/");
        let allowed = dir.join("allowed-signers").to_string_lossy().replace('\\', "/");
        for args in [&["config", "gpg.format", "ssh"][..], &["config", "user.signingkey", &key], &["config", "gpg.ssh.allowedSignersFile", &allowed]] {
            checked(args);
        }
        checked(&["commit", "-q", "-S", "-am", "signed"]);
        let head = checked(&["rev-parse", "HEAD"]).stdout.trim().to_owned();
        assert_eq!(crate::session::commit_signature(&dir.to_string_lossy(), &head).unwrap(), "G");
        // A failing verifier makes the signature read as bad (`B`, or `E` for some formats); on
        // Windows that answer is asked again with the console, so the verifier runs twice as often
        // as under one plain `git log`.
        let marks = dir.join("verifier-ran");
        std::fs::write(dir.join("verifier.sh"), format!("#!/bin/sh\necho ran >>'{}'\nexit 1\n", marks.to_string_lossy().replace('\\', "/"))).unwrap();
        checked(&["config", "gpg.ssh.program", &dir.join("verifier.sh").to_string_lossy().replace('\\', "/")]);
        let runs = || std::fs::read_to_string(&marks).unwrap_or_default().lines().count();
        let plain = git_cmd(dir).args(["log", "-1", "--no-show-signature", "--format=%G?", &head]).output().unwrap();
        let state = String::from_utf8_lossy(&plain.stdout).trim().to_owned();
        let once = runs();
        if matches!(state.as_str(), "B" | "E") && once > 0 {
            let _ = std::fs::remove_file(&marks);
            assert_eq!(crate::session::commit_signature(&dir.to_string_lossy(), &head).unwrap(), state);
            assert_eq!(runs(), if cfg!(windows) { 2 * once } else { once }, "asked again with the console on Windows");
        } else {
            eprintln!("this Git gives {state:?} for a failing verifier (ran {once} times): retry not tested");
        }
    }
}

#[cfg(test)]
mod rename_source_reuse_tests {
    use super::*;

    /// Opening a diff finds a renamed file's source once (in the versions) and hands it to the
    /// diff, which must come out the same as when the diff looks it up itself.
    #[test]
    fn a_known_rename_source_gives_the_same_diff_without_a_second_search() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        let checked = |args: &[&str]| { let out = run(dir, args); assert!(out.ok, "{args:?}: {}", out.message()); out };
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "test@example.com"], &["config", "commit.gpgsign", "false"]] {
            checked(args);
        }
        let lines: String = (1..=40).map(|n| format!("line {n}\n")).collect();
        std::fs::write(dir.join("old.txt"), &lines).unwrap();
        checked(&["add", "."]);
        checked(&["commit", "-q", "-m", "base"]);
        checked(&["mv", "old.txt", "new.txt"]);
        std::fs::write(dir.join("new.txt"), lines.replace("line 7\n", "line seven\n")).unwrap();
        checked(&["commit", "-qam", "rename"]);
        let head = checked(&["rev-parse", "HEAD"]).stdout.trim().to_owned();
        let parent = checked(&["rev-parse", "HEAD^"]).stdout.trim().to_owned();

        let same_diff = |source: &DiffSource, file: &str, parent: Option<&str>, expected_original: Option<&str>| {
            let versions = crate::files::versions_with_limit(dir, source, file, parent, false, false);
            assert_eq!(versions.original_path.as_deref(), expected_original, "{source:?} {file}");
            let original = versions.original_path.as_deref().unwrap_or(file);
            let reused = file_diff_from(dir, source, file, false, parent, &DiffOptions::default(), original);
            assert_eq!(reused, file_diff_opts(dir, source, file, false, parent, false), "{source:?} {file}");
            assert!(reused.iter().any(|line| line.kind == DiffLineKind::Added));
        };
        let commit = DiffSource::Commit(head);
        same_diff(&commit, "new.txt", Some(&parent), Some("old.txt"));
        // The source given is used as it is: without it the file reads as all new lines.
        let unpaired = file_diff_from(dir, &commit, "new.txt", false, Some(&parent), &DiffOptions::default(), "new.txt");
        assert_eq!(unpaired.iter().filter(|line| line.kind == DiffLineKind::Added).count(), 40);

        checked(&["mv", "new.txt", "newer.txt"]);
        let staged = lines.replace("line 7\n", "line seven\n").replace("line 8\n", "line eight\n");
        std::fs::write(dir.join("newer.txt"), &staged).unwrap();
        checked(&["add", "newer.txt"]);
        same_diff(&DiffSource::Staged, "newer.txt", None, Some("new.txt"));
        std::fs::write(dir.join("newer.txt"), staged.replace("line 9\n", "line nine\n")).unwrap();
        same_diff(&DiffSource::Unstaged, "newer.txt", None, None);
    }
}

#[cfg(test)]
mod history_reuse_tests {
    use super::*;

    fn git(dir: &Path, args: &[&str]) -> String {
        let out = run(dir, args);
        assert!(out.ok, "git {args:?} in {}: {}", dir.display(), out.stderr);
        out.stdout.trim().to_owned()
    }

    fn init(dir: &Path) {
        std::fs::create_dir_all(dir).unwrap();
        for args in [&["init", "-q", "-b", "main"][..], &["config", "user.name", "Test"], &["config", "user.email", "a@example.com"], &["config", "commit.gpgsign", "false"]] {
            git(dir, args);
        }
        for (file, author) in [("one.txt", "Ann <a@example.com>"), ("two.txt", "Bo <b@example.com>"), ("three.txt", "Ann <a@example.com>")] {
            std::fs::write(dir.join(file), file).unwrap();
            git(dir, &["add", "."]);
            git(dir, &["commit", "-q", "--author", author, "-m", file]);
        }
    }

    /// While it lives, Git sees none of the settings of the person running the tests (an empty
    /// global configuration and no system one), none of the variables that point it at another
    /// repository or read attributes from a commit, and no template folder for `git init`. The previous
    /// values come back when it is dropped.
    struct Isolated(Vec<(&'static str, Option<std::ffi::OsString>)>);

    impl Isolated {
        fn new(folder: &Path) -> Isolated {
            let global = folder.join("global-config");
            std::fs::write(&global, "").unwrap();
            let mut saved = Vec::new();
            for name in ["GIT_CONFIG_GLOBAL", "GIT_CONFIG_NOSYSTEM", "GIT_DIR", "GIT_WORK_TREE", "GIT_COMMON_DIR", "GIT_INDEX_FILE", "GIT_OBJECT_DIRECTORY",
                "GIT_ALTERNATE_OBJECT_DIRECTORIES", "GIT_CONFIG", "GIT_CONFIG_PARAMETERS", "GIT_CONFIG_COUNT", "GIT_GRAFT_FILE", "GIT_NO_REPLACE_OBJECTS",
                "GIT_REPLACE_REF_BASE", "GIT_PREFIX", "GIT_SHALLOW_FILE", "GIT_IMPLICIT_WORK_TREE", "GIT_TEMPLATE_DIR", "GIT_ATTR_SOURCE"] {
                saved.push((name, std::env::var_os(name)));
                std::env::remove_var(name);
            }
            std::env::set_var("GIT_CONFIG_GLOBAL", &global);
            std::env::set_var("GIT_CONFIG_NOSYSTEM", "1");
            Isolated(saved)
        }
    }

    impl Drop for Isolated {
        fn drop(&mut self) {
            for (name, value) in &self.0 {
                match value {
                    Some(value) => std::env::set_var(name, value),
                    None => std::env::remove_var(name),
                }
            }
        }
    }

    fn reads(dir: &Path) -> usize {
        history_memos().reads.get(dir).copied().unwrap_or(0)
    }

    /// The first page as a refresh lists it.
    fn listed(dir: &Path, view: &RefView) -> String {
        format!("{:?}", load_view_checked(dir, 50, view).unwrap().commits)
    }

    /// The first page read afresh.
    fn fresh(dir: &Path, view: &RefView) -> String {
        history_memos().pages.remove(dir);
        listed(dir, view)
    }

    /// After `change`, a refresh reads the history again and shows what reading it afresh shows;
    /// the refresh after that reuses it.
    fn read_again_after(dir: &Path, label: &str, change: impl FnOnce()) {
        let view = RefView::default();
        change();
        let before = reads(dir);
        let shown = listed(dir, &view);
        assert_eq!(reads(dir), before + 1, "{label}: read again");
        assert_eq!(shown, fresh(dir, &view), "{label}: shows the change");
        let before = reads(dir);
        assert_eq!(listed(dir, &view), shown, "{label}: same page");
        assert_eq!(reads(dir), before, "{label}: reused once read");
    }

    /// Read on every refresh, never reused.
    fn always_read(dir: &Path, label: &str, view: &RefView) {
        for _ in 0..2 {
            let before = reads(dir);
            listed(dir, view);
            assert_eq!(reads(dir), before + 1, "{label}: read every time");
        }
    }

    #[test]
    fn an_unchanged_history_is_reused_and_whatever_changes_it_is_read_again() {
        let temp = tempfile::tempdir().unwrap();
        let _isolated = Isolated::new(temp.path());
        let dir = temp.path().join("repo");
        init(&dir);
        history_memos().always_slow.insert(dir.clone());
        let view = RefView::default();
        let first = listed(&dir, &view);
        let before = reads(&dir);
        assert_eq!(listed(&dir, &view), first);
        assert_eq!(reads(&dir), before, "an unchanged history is reused");

        let three = git(&dir, &["rev-parse", "HEAD"]);
        let two = git(&dir, &["rev-parse", "HEAD~1"]);
        let tree = git(&dir, &["rev-parse", "HEAD~1^{tree}"]);
        let one = git(&dir, &["rev-parse", "HEAD~2"]);
        read_again_after(&dir, "a new commit", || {
            std::fs::write(dir.join("four.txt"), "four").unwrap();
            git(&dir, &["add", "."]);
            git(&dir, &["commit", "-q", "-m", "four.txt"]);
        });
        read_again_after(&dir, "a replace ref", || {
            let other = git(&dir, &["commit-tree", &tree, "-p", &one, "-m", "replaced"]);
            git(&dir, &["replace", &two, &other]);
        });
        read_again_after(&dir, "a replace ref pointing elsewhere", || {
            let other = git(&dir, &["commit-tree", &tree, "-p", &one, "-m", "replaced again"]);
            git(&dir, &["replace", "-f", &two, &other]);
        });
        read_again_after(&dir, "replace refs turned off", || {
            git(&dir, &["config", "core.useReplaceRefs", "false"]);
        });
        read_again_after(&dir, "replace refs turned back on", || {
            git(&dir, &["config", "--unset", "core.useReplaceRefs"]);
        });
        read_again_after(&dir, "a packed replace ref", || {
            git(&dir, &["pack-refs", "--all"]);
        });
        read_again_after(&dir, "a replace ref removed", || {
            git(&dir, &["replace", "-d", &two]);
        });
        let grafts = dir.join(".git").join("info").join("grafts");
        read_again_after(&dir, "a graft", || {
            std::fs::create_dir_all(grafts.parent().unwrap()).unwrap();
            std::fs::write(&grafts, format!("{three}\n")).unwrap();
        });
        read_again_after(&dir, "a graft removed", || {
            std::fs::remove_file(&grafts).unwrap();
        });
        read_again_after(&dir, "a mailmap", || {
            std::fs::write(dir.join(".mailmap"), "Bea <b@example.com>\n").unwrap();
        });
        read_again_after(&dir, "a mailmap edited", || {
            std::fs::write(dir.join(".mailmap"), "Bee <b@example.com>\n").unwrap();
        });
        read_again_after(&dir, "the log's encoding", || {
            git(&dir, &["config", "i18n.logOutputEncoding", "ISO-8859-1"]);
        });
        git(&dir, &["config", "--unset", "i18n.logOutputEncoding"]);
        // Read once after that change, so the next check sees only the commits' encoding.
        listed(&dir, &view);
        read_again_after(&dir, "the commits' encoding", || {
            git(&dir, &["config", "i18n.commitEncoding", "ISO-8859-1"]);
        });
        git(&dir, &["config", "--unset", "i18n.commitEncoding"]);

        // What this can't check for certain is read every time.
        // A symbolic replace ref: its target can change without the replace ref changing.
        let symbolic = dir.join(".git").join("refs").join("replace").join(&two);
        let other = git(&dir, &["commit-tree", &tree, "-p", &one, "-m", "replaced through a name"]);
        git(&dir, &["update-ref", "refs/custom/replacement", &other]);
        std::fs::create_dir_all(symbolic.parent().unwrap()).unwrap();
        std::fs::write(&symbolic, "ref: refs/custom/replacement\n").unwrap();
        always_read(&dir, "a symbolic replace ref", &view);
        std::fs::remove_file(&symbolic).unwrap();
        // A mailmap that isn't UTF-8: two different files could read alike, so it isn't checked.
        std::fs::write(dir.join(".mailmap"), b"Mapped <mapped@example.com> <a\xff@example.com>\n").unwrap();
        always_read(&dir, "a mailmap that isn't UTF-8", &view);
        std::fs::write(dir.join(".mailmap"), "Bee <b@example.com>\n").unwrap();
        git(&dir, &["config", "log.showSignature", "true"]);
        always_read(&dir, "signatures shown in the log", &view);
        git(&dir, &["config", "--unset", "log.showSignature"]);
        std::fs::write(dir.join("names"), "Cy <b@example.com>\n").unwrap();
        git(&dir, &["config", "mailmap.file", "names"]);
        always_read(&dir, "a mailmap file elsewhere", &view);
        git(&dir, &["config", "--unset", "mailmap.file"]);
        let filtered = RefView { filter: HistoryFilter { author: Some("Ann".into()), ..Default::default() }, ..Default::default() };
        always_read(&dir, "a filtered history", &filtered);
        // GIT_CONFIG changes what `git config` reads, not what `git log` uses.
        std::fs::write(dir.join("other-config"), "").unwrap();
        std::env::set_var("GIT_CONFIG", dir.join("other-config"));
        always_read(&dir, "GIT_CONFIG set", &view);
        std::env::remove_var("GIT_CONFIG");
        // A linked .mailmap: Git doesn't follow it, and the check mustn't read where it points.
        std::fs::remove_file(dir.join(".mailmap")).unwrap();
        #[cfg(unix)]
        let linked = std::os::unix::fs::symlink(dir.join("names"), dir.join(".mailmap")).is_ok();
        #[cfg(windows)]
        let linked = std::os::windows::fs::symlink_file(dir.join("names"), dir.join(".mailmap")).is_ok();
        if linked {
            always_read(&dir, "a linked mailmap", &view);
            std::fs::remove_file(dir.join(".mailmap")).unwrap();
        }
        // A state file too large to check quickly.
        std::fs::write(dir.join(".mailmap"), vec![b'#'; STATE_FILE_BYTES as usize + 1]).unwrap();
        always_read(&dir, "a mailmap too large to check", &view);
        std::fs::write(dir.join(".mailmap"), "Bee <b@example.com>\n").unwrap();

        // Kept again once read, while nothing changes.
        listed(&dir, &view);
        assert!(history_memos().pages.contains_key(&dir));
        read_again_after(&dir, "a page kept too long", || {
            let mut memos = history_memos();
            let memo = memos.pages.get_mut(&dir).unwrap();
            memo.read_at = memo.read_at.checked_sub(REUSE_HISTORY_FOR).unwrap();
        });

        // A history that reads quickly keeps nothing, whatever this machine's speed: the read
        // time is given rather than measured.
        history_memos().always_slow.remove(&dir);
        let log = GitOut { ok: true, stdout: "page".into(), stderr: String::new() };
        let revs = vec!["tip".to_owned()];
        remember_history(&dir, &crate::prefs::git_program(), REUSE_HISTORY_AFTER, &revs, 50, false, Some("state".into()), &log);
        assert!(history_memos().pages.contains_key(&dir) && history_is_slow(&dir), "a slow read is kept");
        remember_history(&dir, &crate::prefs::git_program(), REUSE_HISTORY_AFTER / 2, &revs, 50, false, Some("state".into()), &log);
        assert!(!history_memos().pages.contains_key(&dir), "nothing kept for a quick read");
        assert!(!history_is_slow(&dir), "a quick read is no longer slow");
        // A page read with a Git that is no longer the chosen one isn't kept.
        remember_history(&dir, "another-git", REUSE_HISTORY_AFTER, &revs, 50, false, Some("state".into()), &log);
        assert!(!history_memos().pages.contains_key(&dir), "nothing kept after the Git preference changed");
    }

    #[test]
    fn a_shallow_clone_made_deeper_is_read_again() {
        let temp = tempfile::tempdir().unwrap();
        let _isolated = Isolated::new(temp.path());
        let origin = temp.path().join("origin");
        init(&origin);
        let path = origin.to_string_lossy().replace('\\', "/");
        let url = if path.starts_with('/') { format!("file://{path}") } else { format!("file:///{path}") };
        git(temp.path(), &["clone", "-q", "--depth", "1", &url, "shallow"]);
        let dir = temp.path().join("shallow");
        history_memos().always_slow.insert(dir.clone());
        let view = RefView::default();
        let first = listed(&dir, &view);
        let before = reads(&dir);
        assert_eq!(listed(&dir, &view), first);
        assert_eq!(reads(&dir), before, "an unchanged history is reused");
        read_again_after(&dir, "a deeper clone", || {
            git(&dir, &["fetch", "-q", "--deepen", "1"]);
        });
        assert_ne!(listed(&dir, &view), first, "the deeper history is shown");
    }
}

#[test]
fn blank_line_filter_keeps_newline_terminated_content_changes() {
    let temp = tempfile::tempdir().unwrap();
    let dir = temp.path();
    std::fs::write(dir.join("before"), "base\n").unwrap();
    let options = DiffOptions { whitespace: Whitespace::BlankLines, ..Default::default() };
    for (text, changed) in [("base\n\n", false), ("base\n \t\n", false), ("base\n\x0b\n", false), ("base\n\x0c\n", false), ("base\n\x0bx\x0c\n", true), (" base\n", true), ("other\n", true)] {
        std::fs::write(dir.join("after"), text).unwrap();
        let output = git_cmd(dir).args(["diff", "--no-index"]).args(options.args())
            .args(["--", "before", "after"]).output().unwrap();
        assert_eq!(output.status.code(), Some(i32::from(changed)), "{text:?}");
        assert_eq!(!output.stdout.is_empty(), changed, "{text:?}");
    }
}

#[test]
fn blank_line_filter_checks_the_entire_untracked_insertion() {
    let temp = tempfile::tempdir().unwrap();
    let read = |whitespace| file_diff_with(
        temp.path(), &DiffSource::Unstaged, "new.txt", true, None,
        &DiffOptions { whitespace, ..Default::default() },
    );
    for text in ["\n\n", "\n \t\n", "\x0b\n\x0c\n"] {
        std::fs::write(temp.path().join("new.txt"), text).unwrap();
        assert!(read(Whitespace::BlankLines).is_empty(), "{text:?}");
        assert_eq!(read(Whitespace::Exact).iter().filter(|line| line.kind == DiffLineKind::Added).count(), 2);
    }
    std::fs::write(temp.path().join("new.txt"), "\ntext\n\x0b\n").unwrap();
    let mixed = read(Whitespace::BlankLines);
    assert_eq!(mixed, read(Whitespace::Exact));
    assert_eq!(mixed.iter().filter(|line| line.kind == DiffLineKind::Added).count(), 3);
}
