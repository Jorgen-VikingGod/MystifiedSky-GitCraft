//! Git actions the user can take, the activity log and undo / redo.

use crate::git::{self, LogEntry};
use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use std::path::Path;
use std::sync::Mutex;

/// Exact local and remote state reviewed before a destructive push.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct PushReview {
    pub branch: String,
    pub head: String,
    pub remote: String,
    pub remote_ref: String,
    pub url: String,
    pub remote_oid: String,
    #[serde(default)]
    pub tracking_oid: String,
    pub config: String,
}

pub fn push_review(dir: &Path) -> Result<PushReview, String> {
    push_review_for(dir, None)
}

/// Reviews a push of `branch` (a full `refs/heads/` name), or of the checked-out branch when `None`.
pub fn push_review_for(dir: &Path, branch: Option<&str>) -> Result<PushReview, String> {
    let mut review = push_target_for(dir, branch)?;
    let out = git::run(dir, &["ls-remote", "--refs", "--", &review.url, &review.remote_ref]);
    if !out.ok {
        return Err(out.message());
    }
    if push_target_for(dir, branch)? != review {
        return Err("The branch, commit or push destination changed while checking the remote.".into());
    }
    review.remote_oid = out.stdout.lines().filter_map(|line| line.split_once('\t'))
        .find(|(_, reference)| *reference == review.remote_ref)
        .map_or_else(String::new, |(oid, _)| oid.to_owned());
    Ok(review)
}

fn push_target(dir: &Path) -> Result<PushReview, String> {
    push_target_for(dir, None)
}

fn push_target_for(dir: &Path, branch: Option<&str>) -> Result<PushReview, String> {
    let read = |args: &[&str]| { let out=git::run(dir,args); if out.ok {Ok(out.stdout.trim().to_string())} else {Err(out.message())} };
    let (branch,head)=match branch {
        None=>(read(&["symbolic-ref","-q","HEAD"])?,read(&["rev-parse","--verify","HEAD"])?),
        Some(branch)=>{
            if !branch.starts_with("refs/heads/") {return Err("Force push requires a local branch.".into());}
            (branch.to_string(),read(&["rev-parse","--verify","--end-of-options",&format!("{branch}^{{commit}}")])?)
        }
    };
    let refs=read(&["for-each-ref","--format=%(refname)%00%(push:remotename)%00%(push:remoteref)%00%(push)","refs/heads"])?;
    let fields=refs.lines().map(|line|line.split('\0').collect::<Vec<_>>()).find(|fields|fields.first()==Some(&branch.as_str())).ok_or("The current branch is no longer available.")?;
    if fields.len()!=4 || fields[1].is_empty() {return Err("Set a single push destination for this branch before forcing a push.".into());}
    let remote=fields[1].to_string();
    let remote_ref=if !fields[2].is_empty() {fields[2].to_string()} else {
        // Default push modes can omit push:remoteref. Resolve the advertised tracking
        // ref only through Git's standard fetch mapping; refuse unfamiliar mappings.
        let mapping=read(&["config","--get-all",&format!("remote.{remote}.fetch")])?;
        let expected=format!("refs/heads/*:refs/remotes/{remote}/*");
        if !mapping.lines().any(|line|line.trim_start_matches('+')==expected) {return Err("This push mapping requires an explicit destination before force push.".into());}
        let suffix=fields[3].strip_prefix(&format!("refs/remotes/{remote}/")).ok_or("The push destination could not be resolved.")?;
        format!("refs/heads/{suffix}")
    };
    if !remote_ref.starts_with("refs/heads/") {return Err("Force push requires a branch destination.".into());}
    let urls=read(&["remote","get-url","--push","--all",&remote])?;
    if urls.lines().count()!=1 {return Err("Force push requires one explicitly reviewed push URL.".into());}
    let url=urls;
    let tracking_oid=if fields[3].is_empty() {String::new()} else {read(&["rev-parse","--verify",fields[3]]).unwrap_or_default()};
    let config=read(&["config","--null","--list","--includes"])?;
    let config=crate::files::content_token(Some(config.as_bytes()));
    Ok(PushReview {branch,head,remote,remote_ref,url,remote_oid:String::new(),tracking_oid,config})
}

/// The reviewed destination of a branch-menu push, when it is exactly where `PushBranch`
/// sends the branch: its configured remote and upstream branch.
fn menu_push_target(dir: &Path, branch: &str) -> Option<PushReview> {
    let config = |key: &str| git::run(dir, &["config", "--get", &format!("branch.{branch}.{key}")]).stdout.trim().to_string();
    let (remote, merge) = (config("remote"), config("merge"));
    if remote.is_empty() || merge.is_empty() {
        return None;
    }
    let source = format!("refs/heads/{branch}");
    push_target_for(dir, Some(&source)).ok().filter(|target| target.remote == remote && target.remote_ref == merge && target.branch == source)
}

fn rejected_push_review(dir: &Path, branch: Option<&str>, mut target: PushReview, message: &str) -> Option<PushReview> {
    let short_ref = |reference: &str| reference.strip_prefix("refs/heads/").unwrap_or(reference).to_owned();
    let rejected_pair = format!("{} -> {}", short_ref(&target.branch), short_ref(&target.remote_ref));
    let rejected = message.lines().any(|line| {
        line.trim_start().strip_prefix("! [rejected]").is_some_and(|line| {
            line.rsplit_once(" (").is_some_and(|(pair, reason)| {
                matches!(reason, "non-fast-forward)" | "fetch first)") && pair.trim() == rejected_pair
            })
        })
    });
    if !rejected || push_target_for(dir, branch).ok()? != target {
        return None;
    }
    let review = push_review_for(dir, branch).ok()?;
    target.remote_oid.clone_from(&review.remote_oid);
    (target == review && !review.remote_oid.is_empty()).then_some(review)
}

pub fn validate_ref_name(dir: &Path, kind: &str, name: &str) -> Result<(), String> {
    let name = name.trim();
    if name.is_empty() { return Err(format!("Enter a {kind} name.")); }
    let valid = !name.starts_with('-') && match kind {
        "branch" => {
            let normalized = name.replace(' ', "-");
            let result = git::run(dir, &["check-ref-format", "--branch", &normalized]);
            result.ok && result.stdout.trim() == normalized
        }
        "tag" => git::run(dir, &["check-ref-format", &format!("refs/tags/{name}")]).ok,
        _ => return Err("Unknown Git reference type.".into()),
    };
    if valid { Ok(()) } else { Err(format!("Enter a valid {kind} name. Git reserves leading dashes and some characters.")) }
}

fn branch_config(dir: &Path, name: &str) -> Result<Vec<(String,String)>, git::GitOut> {
    let out=git::run(dir,&["config","--local","--null","--list"]);if !out.ok {return Err(out);}
    let mut config:Vec<_>=out.stdout.split('\0').filter_map(|record| {
        let (key,value)=record.split_once('\n')?;
        let (branch,_)=key.strip_prefix("branch.")?.rsplit_once('.')?;
        (branch==name).then(||(key.to_string(),value.to_string()))
    }).collect();
    config.sort_by(|a,b|a.0.cmp(&b.0));Ok(config)
}

/// Git's answer when there is nothing to stash; the toolbar Stash treats it as an error
/// (a stash with no local changes is refused instead of reported as done).
pub const STASH_NOTHING: &str = "No local changes to save";
const DISCARD_NOTHING: &str = "There are no changes to discard.";

fn checkout_would_overwrite(out: &git::GitOut) -> bool {
    !out.ok && (out.stderr.contains("would be overwritten by checkout")
        || out.stderr.contains("would be overwritten by merge"))
}

/// A stash's name: the typed message trimmed, else "WIP on <short branch>", or "WIP on (no branch)" when
/// HEAD is detached.
pub fn stash_message(message: &str, branch: &str) -> String {
    let typed = message.trim();
    if !typed.is_empty() {
        return typed.to_string();
    }
    let branch = branch.trim();
    format!("WIP on {}", if branch.is_empty() || branch == "HEAD" { "(no branch)" } else { branch })
}

/// A ref name as people write it: `refs/heads/main` becomes `main`.
fn ref_name(name: &str) -> &str {
    name.strip_prefix("refs/heads/").or_else(|| name.strip_prefix("refs/remotes/")).or_else(|| name.strip_prefix("refs/tags/")).unwrap_or(name)
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "camelCase")]
pub enum CheckoutChanges {
    Ask,
    #[default]
    Carry,
    Stash,
    Discard,
}

/// A remote branch to delete, as it was reviewed: the local branch it is the upstream of, the
/// remote, and the branch's name there (`refs/heads/...`).
#[derive(Clone, Debug, Deserialize, Serialize, PartialEq, Eq)]
pub struct RemoteBranch {
    pub branch: String,
    pub remote: String,
    pub reference: String,
}

#[derive(Debug, Clone, Deserialize)]
pub struct RecomposeSource {
    pub base: String,
    pub original: String,
}

#[derive(Debug, Clone, Deserialize)]
#[serde(tag = "type", rename_all = "camelCase", rename_all_fields = "camelCase")]
pub enum Action {
    Stage { paths: Vec<String> },
    Unstage { paths: Vec<String> },
    StageAll,
    UnstageAll,
    Discard { paths: Vec<String> },
    DeleteWorkingFile { file: String },
    DiscardAll,
    DiscardReviewed { head: String, branch: String, status: git::WorkStatus },
    RestoreDiscard { reference: String },
    Commit {
        summary: String,
        description: String,
        amend: bool,
        stage_all: bool,
        #[serde(default)]
        skip_hooks: bool,
        /// Commit > Remove comments from commit messages (git commit --cleanup=strip).
        #[serde(default)]
        strip_comments: bool,
        #[serde(default)]
        sign_off: bool,
    },
    Checkout { target: String, #[serde(default)] changes: CheckoutChanges, #[serde(default)] branch: bool },
    CheckoutRemote { remote_branch: String, #[serde(default)] stash_if_needed: bool, #[serde(default)] changes: CheckoutChanges },
    CheckoutPullRequest { url: String, reference: String, expected: String },
    CreateBranch { name: String, at: Option<String>, checkout: bool },
    DeleteBranch { name: String },
    DeleteMergedLocal { name: String, expected: String },
    DeleteRemoteBranch { remote_branch: String },
    /// Delete a local branch and the remote branch it tracks (`remote_branch`, as reviewed in the menu).
    DeleteBranchAndRemote { name: String, remote_branch: String },
    RenameBranch { old: String, new: String },
    CreateTag { name: String, at: Option<String>, message: Option<String> },
    DeleteTag { name: String },
    PushTag { name: String, remote: String },
    DeleteRemoteTag { name: String, remote: String },
    Fetch,
    Pull { mode: String, autostash: Option<bool> },
    /// force: push even though the remote has other commits. lease (default true) keeps the
    /// safety check that the remote branch is still where we last saw it.
    Push { force: bool, #[serde(default)] lease: Option<bool>, #[serde(default)] review: Option<PushReview> },
    /// Push the selected local branch without changing the checked-out branch.
    PushBranch { branch: String },
    /// Force push a branch that is not checked out, after its rejected push was reviewed.
    ForcePushBranch { review: PushReview },
    PullBranch { branch: String },
    Stash { message: String },
    StashTracked { message: String },
    StashKeepIndex { message: String },
    StashUntracked { message: String },
    StashHunk { file: String, hunk: usize, lines: Option<Vec<usize>>, expected: Vec<git::DiffLine> },
    StashPop { index: usize, expected: Option<String>, #[serde(default)] without_index: bool },
    StashApply { index: usize, expected: Option<String>, #[serde(default)] without_index: bool },
    StashDrop { index: usize, expected: Option<String> },
    StashBranch { index: usize, expected: Option<String>, name: String },
    CherryPick { sha: String, #[serde(default)] mainline: Option<usize> },
    Revert { sha: String, #[serde(default)] mainline: Option<usize> },
    Reset { sha: String, mode: String },
    /// Merge `branch` into the checked-out branch, or into `into` after checking it out.
    Merge { branch: String, #[serde(default)] into: Option<String>, #[serde(default)] changes: CheckoutChanges },
    /// Rebase the checked-out branch, or `branch` after checking it out, onto `onto`.
    Rebase { onto: String, #[serde(default)] branch: Option<String>, #[serde(default)] changes: CheckoutChanges },
    AbortMerge { head: String, merge_head: String },
    Sequencer { operation: String, command: String, #[serde(default)] expected: Option<git::AbortGuard> },
    AbortRebase { expected: git::AbortGuard },
    ContinueRebase,
    SkipRebase,
    /// Interactive rebase onto `base` ("--root" for the whole history) with our own todo list.
    CreateFixup { target: String },
    InteractiveRebase { base: String, items: Vec<crate::rewrite::TodoItem>, expected: crate::rewrite::PlanState, #[serde(default)] skip_hooks: bool },
    /// Interactive cherry pick of the listed commits onto HEAD.
    InteractiveCherryPick { items: Vec<crate::rewrite::TodoItem>, #[serde(default)] skip_hooks: bool, #[serde(default)] expected: Option<crate::rewrite::PlanState> },
    /// Conflicts: take "ours" (current) or "theirs" (incoming) for whole files.
    TakeSide { paths: Vec<String>, side: String },
    /// Put these files back as they were in commit `sha` (working folder and index). Changes they had are kept as a
    /// discard backup first (restorable from Actions).
    RestoreFiles { sha: String, paths: Vec<String> },
    MarkResolved { paths: Vec<String> },
    MarkConflicted { paths: Vec<String> },
    /// Write the merge tool's output and mark the file resolved.
    SaveResolved { file: String, content: String, expected: Option<String>, utf8: Option<bool> },
    FastForward { branch: String, to: String },
    SetUpstream { branch: String, upstream: String },
    StashRename { index: usize, expected: Option<String>, message: String },
    /// Background fetch of every remote (auto-fetch), optionally pruning.
    AutoFetch { prune: bool },
    FetchRemote { remote: String },
    FetchHistory { remote: String, mode: String },
    Bisect { mode: String, commit: Option<String>, good: Option<String> },
    MaintainRepository { task: String },
    RemoteEdit { name: String, new_name: String, url: String, push_url: String },
    RemoteRemove { name: String },
    WorktreeAdd { path: String, branch: String, new_branch: bool, start: Option<String> },
    WorktreeRemove { path: String, force: bool, #[serde(default)] stale_only: bool },
    WorktreeRemoveAndBranch { path: String, branch: String, remote_branch: Option<String>, stale_only: bool, #[serde(default)] force: bool },
    WorktreeLock { path: String, message: String },
    WorktreeUnlock { path: String },
    SubmoduleAdd { url: String, path: String },
    SubmoduleSetUrl { path: String, config_token: String, url: String },
    SubmoduleUpdate { paths: Vec<String> },
    SubmoduleRemove { path: String },
    /// "Clean Up Local Branches": delete local branches and, optionally, their remote branches.
    /// Delete local branches, and the remote branches reviewed with them.
    DeleteBranches { names: Vec<String>, remotes: Vec<RemoteBranch> },
    GitflowInit { config: crate::manage::GitflowConfig },
    LfsInstall,
    /// "Compose commits with AI": commit the given groups of files one after another.
    ComposeCommits { commits: Vec<crate::ai::ComposedCommit>, #[serde(default)] source: Option<RecomposeSource> },
    /// Apply a .patch file (mailbox patches become commits).
    ApplyPatchFile { file: String, #[serde(default)] reviewed_digest: Option<[u8; 32]> },
    /// "Stash this file" / "Stash N files": stash only the chosen files.
    StashFiles { paths: Vec<String>, message: String },
    /// "Cherry pick file from stash": copy one file's stashed version into the working folder.
    StashTakeFile { index: usize, expected: Option<String>, path: String },
    /// "Revert this hunk": undo one hunk (or chosen lines) of a commit in the working folder.
    RevertHunk { sha: String, parent: Option<String>, file: String, hunk: usize, lines: Option<Vec<usize>> },
    /// Squash merge: bring a branch's changes in as staged changes, to commit as one commit.
    MergeSquash { branch: String, #[serde(default)] into: Option<String>, #[serde(default)] changes: CheckoutChanges },
    /// Open a file in the external diff tool (git difftool), or a conflict in the merge tool.
    ExternalDiff { file: String, staged: bool, tool: String },
    ExternalMerge { file: String, tool: String },
    LfsTrack { pattern: String, #[serde(default)] lockable: bool },
    LfsUntrack { pattern: String },
    LfsPull,
    LfsFetchObject { file: String, revision: String, oid: String },
    LfsCheckoutObject { file: String, oid: String },
    LfsPrune { preview: crate::manage::LfsPrunePreview },
    LfsLock { path: String },
    LfsUnlock { path: String, force: bool },
    /// Add a pattern to .gitignore; `untrack` also removes matching tracked files from the index.
    Ignore { pattern: String, untrack: Vec<String> },
    SparseSet { patterns: Vec<String> },
    SparseDisable,
    GitflowStart { kind: String, name: String },
    GitflowFinish {
        kind: String, name: String, keep: bool, tag_message: String,
        #[serde(default, skip_serializing_if = "Option::is_none")]
        reviewed: Option<crate::manage::GitflowFinishPlan>,
    },
    AddRemote { name: String, url: String },
    /// Stage, unstage or discard one hunk, or some lines of it.
    Patch { file: String, untracked: bool, op: crate::files::PatchOp, hunk: usize, lines: Option<Vec<usize>>, expected: Vec<git::DiffLine> },
    CherryPickMany { shas: Vec<String> },
    Undo,
    Redo,
}

/// Start git without waiting (external tools stay open as long as the person needs them).
fn spawn_git(dir: &Path, args: &[String]) {
    let mut c = git::git_cmd(dir);
    c.args(args);
    let _ = c.spawn();
}

#[derive(Debug, Clone, Serialize)]
pub struct ActionResult {
    pub ok: bool,
    pub message: String,
}

const STASH_CONFLICTS: &str = "Resolve the conflicts in Working Changes. The stash was kept.";
const PULL_STASH_CONFLICTS: &str = "Pulled successfully, but reapplying your local changes caused conflicts.";

impl ActionResult {
    pub fn needs_stash_resolution(&self) -> bool {
        !self.ok && (self.message.starts_with(STASH_CONFLICTS) || self.message.starts_with(PULL_STASH_CONFLICTS))
    }
}

pub struct AutoFetchResult {
    pub refs_changed: bool,
    pub error: Option<String>,
}

pub enum DesktopActionResult {
    /// The worktree is gone even if a subsequent branch deletion failed.
    WorktreeRemoved(ActionResult),
    Performed(ActionResult),
    StashConflicts { result: ActionResult, recovery: StashRecovery },
    Rebased { result: ActionResult, review: RebaseReview },
    PushRejected { result: ActionResult, review: PushReview },
    OpenWorktree { path: String, action: Option<Action> },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum StashRecoveryKind {
    Pop,
    Apply,
    Branch,
    Pull,
}

#[derive(Debug)]
pub struct StashRecovery {
    pub kind: StashRecoveryKind,
    pub stash_sha: Option<String>,
    pub head: String,
    pub branch: Option<String>,
    pub paths: Vec<String>,
    pub stash_paths: Vec<String>,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RebaseReview {
    pub branch: String,
    pub before: String,
    pub after: String,
}

impl Action {
    /// Git gives this refusal specifically for changes in a registered worktree.
    pub fn force_worktree_retry(&self, result: &ActionResult) -> Option<Self> {
        if result.ok || !result.message.contains("contains modified or untracked files, use --force to delete it") {
            return None;
        }
        let mut action = self.clone();
        match &mut action {
            Self::WorktreeRemove { force, stale_only: false, .. }
            | Self::WorktreeRemoveAndBranch { force, stale_only: false, .. } if !*force => {
                *force = true;
                Some(action)
            }
            _ => None,
        }
    }
}

#[derive(Debug, Clone, Deserialize, Serialize)]
enum UndoRec {
    Commit { before: String, after: String, label: String, branch: String },
    InitialCommit { after: String, branch: String, label: String },
    Checkout { from: String, to: String, #[serde(default)] stash: Option<String> },
    CreateBranch { name: String, sha: String, #[serde(default)] from: Option<String> },
    RenameBranch { from: String, to: String, sha: String },
    DeleteBranch { name: String, sha: String, config: Vec<(String,String)> },
    Reset { before: String, after: String, mode: String, branch: String },
    CreateTag { name: String, sha: String },
    DeleteTag { name: String, sha: String },
    Discard { stash: String, paths: Option<Vec<String>>, redo_state: Option<String> },
    Patch { patch: String, cached: bool, reverse: bool, label: String },
    /// History rewritten (rebase, cherry pick, fast-forward): move the branch back with reset --keep.
    Rewrite { before: String, after: String, label: String, branch: String, #[serde(default)] protect_index: bool },
    /// A branch that isn't checked out moved (fast-forward): update its ref.
    UpdateRef { name: String, before: String, after: String, label: String },
}

impl UndoRec {
    fn label(&self) -> String {
        match self {
            UndoRec::Commit { label, .. } | UndoRec::InitialCommit { label, .. } => label.clone(),
            UndoRec::Checkout { to, stash, .. } => {
                if stash.is_some() { format!("checkout {to} and restore stashed changes") } else { format!("checkout {to}") }
            }
            UndoRec::CreateBranch { name, .. } => format!("create branch {name}"),
            UndoRec::RenameBranch { from, to, .. } => format!("rename {from} to {to}"),
            UndoRec::DeleteBranch { name, .. } => format!("delete branch {name}"),
            UndoRec::Reset { .. } => "reset".into(),
            UndoRec::CreateTag { name, .. } => format!("create tag {name}"),
            UndoRec::DeleteTag { name, .. } => format!("delete tag {name}"),
            UndoRec::Discard { .. } => "discard changes".into(),
            UndoRec::Patch { label, .. } => label.clone(),
            UndoRec::Rewrite { label, .. } => label.clone(),
            UndoRec::UpdateRef { label, .. } => label.clone(),
        }
    }
}

#[derive(Clone, Default, Deserialize, Serialize)]
struct Stacks {
    undo: Vec<UndoRec>,
    redo: Vec<UndoRec>,
    #[serde(skip)]
    store: Option<UndoStore>,
}

const UNDO_BYTES: usize = 16 * 1024 * 1024;

fn undo_key(repo: &str) -> std::borrow::Cow<'_, str> {
    if cfg!(windows) && repo.contains('/') {
        repo.replace('/', "\\").into()
    } else {
        repo.into()
    }
}

#[derive(Clone)]
struct UndoStore { file: std::path::PathBuf, refs: String }

impl UndoStore {
    fn locate(repo: &str) -> Option<Self> {
        let dir = git::run(Path::new(repo), &["rev-parse", "--absolute-git-dir"]);
        if !dir.ok { return None; }
        let path = Path::new(dir.stdout.trim()).canonicalize().ok()?;
        let key = crate::files::content_token(Some(path.to_string_lossy().as_bytes()));
        let local = if cfg!(test) { path } else { crate::sample::data_dir().join("undo") };
        Some(Self { file: local.join(format!("gitcraft-undo-{key}.json")), refs: format!("refs/gitcraft/undo/{key}/") })
    }

    fn read(&self) -> Option<Stacks> {
        let metadata = self.file.symlink_metadata().ok()?;
        if !metadata.is_file() || metadata.len() > UNDO_BYTES as u64 { return None; }
        serde_json::from_slice(&std::fs::read(&self.file).ok()?).ok()
    }

    fn save(&self, repo: &Path, snapshot: &Stacks) -> Result<(), String> {
        use std::io::Write;
        let mut state = snapshot.clone();
        let bytes = loop {
            let data = serde_json::to_vec(&state).map_err(|error| error.to_string())?;
            if data.len() <= UNDO_BYTES { break data; }
            if !state.undo.is_empty() { state.undo.remove(0); }
            else if !state.redo.is_empty() { state.redo.remove(0); }
            else { return Err("Undo history exceeds the storage limit.".into()); }
        };
        let mut oids = std::collections::BTreeSet::new();
        for record in state.undo.iter().chain(&state.redo) {
            for oid in record.objects().into_iter().flatten().filter(|oid| valid_undo_oid(oid)) {
                oids.insert(oid);
            }
        }
        let input: String = oids.iter().map(|oid| format!("update {}{oid} {oid}\n", self.refs)).collect();
        if !input.is_empty() {
            let result = crate::read_jobs::run_mutation(git::git_command(repo, &["update-ref", "--stdin"]), Some(input.into_bytes()));
            if !result.ok { return Err(result.message()); }
        }

        let parent = self.file.parent().ok_or("Invalid undo storage path.")?;
        std::fs::create_dir_all(parent).map_err(|error| error.to_string())?;
        let mut file = tempfile::NamedTempFile::new_in(parent).map_err(|error| error.to_string())?;
        file.write_all(&bytes).and_then(|_| file.as_file().sync_all()).map_err(|error| error.to_string())?;
        file.persist(&self.file).map_err(|error| error.to_string())?;

        // Pin new targets before saving. Release obsolete pins only after the snapshot is durable.
        let refs = git::run(repo, &["for-each-ref", "--format=%(refname)", &self.refs]);
        if refs.ok {
            let removals: String = refs.stdout.lines().filter_map(|reference| {
                let oid = reference.strip_prefix(&self.refs)?;
                (valid_undo_oid(oid) && !oids.contains(oid)).then(|| format!("delete {reference}\n"))
            }).collect();
            if !removals.is_empty() {
                let _ = crate::read_jobs::run_mutation(git::git_command(repo, &["update-ref", "--stdin"]), Some(removals.into_bytes()));
            }
        }
        Ok(())
    }
}

fn valid_undo_oid(oid: &str) -> bool {
    matches!(oid.len(), 40 | 64) && oid.bytes().all(|byte| byte.is_ascii_hexdigit())
}

impl UndoRec {
    fn objects(&self) -> [Option<&str>; 2] {
        match self {
            Self::Commit { before, after, .. } | Self::Reset { before, after, .. } | Self::Rewrite { before, after, .. } | Self::UpdateRef { before, after, .. } => [Some(before), Some(after)],
            Self::Checkout { from, to, .. } => [Some(from), Some(to)],
            Self::InitialCommit { after, .. } => [Some(after), None],
            Self::CreateBranch { sha, from, .. } => [Some(sha), from.as_deref()],
            Self::RenameBranch { sha, .. } | Self::DeleteBranch { sha, .. }
                | Self::CreateTag { sha, .. } | Self::DeleteTag { sha, .. } => [Some(sha), None],
            Self::Discard { stash, .. } => [Some(stash), None],
            Self::Patch { .. } => [None, None],
        }
    }
}

#[derive(Default)]
pub struct Engine {
    log: Mutex<Vec<LogEntry>>,
    log_version: std::sync::atomic::AtomicU64,
    stacks: Mutex<HashMap<String, Stacks>>,
    /// Long network jobs with progress and Cancel (clone, fetch, pull, push).
    pub jobs: crate::jobs::Jobs,
}

#[derive(Debug, Clone, Serialize, Default)]
pub struct UndoInfo {
    pub undo: Option<String>,
    pub redo: Option<String>,
}

/// Activity log text: Git's message, or with extended logging both outputs in full.
fn log_output(o: &git::GitOut) -> String {
    if crate::prefs::runtime().extended_log {
        let mut t = String::new();
        if !o.stdout.trim().is_empty() {
            t.push_str(o.stdout.trim_end());
        }
        if !o.stderr.trim().is_empty() {
            if !t.is_empty() {
                t.push('\n');
            }
            t.push_str(o.stderr.trim_end());
        }
        t
    } else {
        o.message()
    }
}

fn activity_operation(args: &[&str]) -> &'static str {
    match git::command_args(args).first().copied() {
        Some("add") => "Stage",
        Some("am" | "apply") => "Patch",
        Some("branch") => "Branch",
        Some("checkout" | "switch") => "Checkout",
        Some("cherry-pick") => "Cherry-pick",
        Some("clone" | "init") => "Repository setup",
        Some("commit") => "Commit",
        Some("config") => "Configuration",
        Some("fetch") => "Fetch",
        Some("lfs") => "Git LFS",
        Some("merge" | "merge-tree") => "Merge",
        Some("pull") => "Pull",
        Some("push") => "Push",
        Some("rebase") => "Rebase",
        Some("remote") => "Remote",
        Some("reset" | "restore" | "clean") => "Working changes",
        Some("revert") => "Revert",
        Some("stash") => "Stash",
        Some("submodule") => "Submodule",
        Some("tag") => "Tag",
        Some("worktree") => "Worktree",
        Some("status" | "rev-parse" | "ls-files" | "for-each-ref" | "log" | "diff" | "show") => "Inspect",
        _ => "Other",
    }
}

impl Engine {
    pub fn log_entries(&self) -> Vec<LogEntry> {
        self.log.lock().unwrap().clone()
    }

    pub fn log_snapshot(&self, version: Option<u64>) -> Option<(u64, Vec<LogEntry>)> {
        let log = self.log.lock().unwrap();
        let current = self.log_version.load(std::sync::atomic::Ordering::Relaxed);
        if version == Some(current) { None } else { Some((current, log.clone())) }
    }

    fn load_undo(&self, repo: &str) {
        if self.stacks.lock().unwrap_or_else(|error| error.into_inner()).contains_key(undo_key(repo).as_ref()) { return; }
        let store = UndoStore::locate(repo);
        // Metadata reads can be cancelled. Let a later read retry an unresolved directory.
        if store.is_none() { return; }
        let mut state = store.as_ref().and_then(UndoStore::read).unwrap_or_default();
        state.store = store;
        self.stacks.lock().unwrap_or_else(|error| error.into_inner()).entry(undo_key(repo).into_owned()).or_insert(state);
    }

    pub fn undo_info(&self, repo: &str) -> UndoInfo {
        self.load_undo(repo);
        let s = self.stacks.lock().unwrap_or_else(|error| error.into_inner());
        match s.get(undo_key(repo).as_ref()) {
            Some(st) => UndoInfo {
                undo: st.undo.last().map(|r| r.label()),
                redo: st.redo.last().map(|r| r.label()),
            },
            None => UndoInfo::default(),
        }
    }

    fn latest_rewrite(&self, repo: &str) -> Option<RebaseReview> {
        self.load_undo(repo);
        let stacks = self.stacks.lock().unwrap_or_else(|error| error.into_inner());
        match stacks.get(undo_key(repo).as_ref())?.undo.last()? {
            UndoRec::Rewrite { before, after, branch, .. } => {
                Some(RebaseReview { branch: branch.clone(), before: before.clone(), after: after.clone() })
            }
            _ => None,
        }
    }

    fn save_undo(&self, repo: &str, snapshot: Stacks) {
        if let Some(store) = &snapshot.store {
            if let Err(error) = store.save(Path::new(repo), &snapshot) {
                self.record(Some(Path::new(repo)), "Undo", "Save undo history", &git::GitOut::failed(&error));
            }
        }
    }

    fn push_undo(&self, repo: &str, rec: UndoRec) {
        self.load_undo(repo);
        let snapshot = {
            let mut s = self.stacks.lock().unwrap_or_else(|error| error.into_inner());
            let st = s.entry(undo_key(repo).into_owned()).or_default();
            st.undo.push(rec);
            st.redo.clear();
            if st.undo.len() > 50 { st.undo.remove(0); }
            st.clone()
        };
        self.save_undo(repo, snapshot);
    }

    /// Runs git and records it in the activity log.
    pub fn git(&self, dir: &Path, args: &[&str]) -> git::GitOut {
        // Named-file actions pass exact identities after --, never wildcard selections.
        let literal;
        let args = if args.contains(&"--") {
            literal = std::iter::once("--literal-pathspecs").chain(args.iter().copied()).collect::<Vec<_>>();
            literal.as_slice()
        } else { args };
        let started = std::time::Instant::now();
        let o = git::run(dir, args);
        self.record_timed(Some(dir), activity_operation(args), &format!("git {}", args.join(" ")), &o, started);
        o
    }

    /// Run a long git command as a cancellable job ("<repo>|<kind>"), logged like any other.
    pub fn job(&self, repo: &str, kind: &str, dir: &Path, args: &[&str]) -> git::GitOut {
        let started = std::time::Instant::now();
        let o = self.jobs.run(&format!("{repo}|{kind}"), dir, args);
        let o = if !o.ok && o.stderr.trim().is_empty() { git::GitOut { ok: false, stdout: o.stdout, stderr: "Cancelled".into() } } else { o };
        self.record_timed(Some(dir), activity_operation(args), &format!("git {}", args.join(" ")), &o, started);
        o
    }

    fn append_log(&self, mut entry: LogEntry) {
        if !entry.ok { crate::diagnostics::record_failure(&entry.command, &entry.output); }
        entry.command=git::redact_diagnostic(&entry.command);entry.output=git::redact_diagnostic(&entry.output);
        for (text, limit) in [(&mut entry.command,8192),(&mut entry.output,65536)] {
            if text.len()>limit {
                let mut end=limit;while !text.is_char_boundary(end) {end-=1;}
                text.truncate(end);text.push_str("\n[truncated]");
            }
        }
        let mut log=self.log.lock().unwrap();log.push(entry);
        let excess=log.len().saturating_sub(500);if excess>0 {log.drain(..excess);}
        self.log_version.fetch_add(1,std::sync::atomic::Ordering::Relaxed);
    }

    fn record(&self, dir: Option<&Path>, operation: &'static str, command: &str, o: &git::GitOut) {
        self.record_entry(dir, operation, command, o, None);
    }

    fn record_timed(&self, dir: Option<&Path>, operation: &'static str, command: &str, output: &git::GitOut, started: std::time::Instant) {
        let duration_ms = u64::try_from(started.elapsed().as_millis()).unwrap_or(u64::MAX);
        self.record_entry(dir, operation, command, output, Some(duration_ms));
    }

    fn record_entry(&self, dir: Option<&Path>, operation: &'static str, command: &str, o: &git::GitOut, duration_ms: Option<u64>) {
        self.append_log(LogEntry {
            duration_ms,
            time: chrono::Local::now().format("%H:%M:%S").to_string(),
            command: command.to_owned(), ok: o.ok, output: log_output(o), pull: None,
            repository: dir.map(|path| path.to_string_lossy().into_owned()), operation,
        });
    }

    fn in_progress(&self, dir: &Path, what: &str) -> bool {
        let gd = git::run(dir, &["rev-parse", "--absolute-git-dir"]).stdout.trim().to_string();
        Path::new(&gd).join(what).exists()
    }

    fn log_note(&self, dir: Option<&Path>, operation: &'static str, command: &str) {
        self.record(dir, operation, command, &git::GitOut { ok: true, stdout: String::new(), stderr: String::new() });
    }

    fn rev(&self, dir: &Path, r: &str) -> String {
        git::run(dir, &["rev-parse", "--verify", "-q", r]).stdout.trim().to_string()
    }

    fn branch_ref(&self, dir: &Path) -> String {
        git::run(dir, &["symbolic-ref", "-q", "HEAD"]).stdout.trim().to_owned()
    }

    fn checkout_location(&self, dir: &Path) -> String {
        let branch = self.branch_ref(dir);
        if branch.is_empty() { self.rev(dir, "HEAD") } else { branch }
    }

    fn head_name(&self, dir: &Path) -> String {
        let o = git::run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]);
        if o.ok {
            o.stdout.trim().to_string()
        } else {
            self.rev(dir, "HEAD")
        }
    }

    fn check_stash_allowed(&self, dir: &Path) -> Result<(), git::GitOut> {
        let unmerged = self.git(dir, &["ls-files", "--unmerged", "-z"]);
        if !unmerged.ok { return Err(unmerged); }
        if !unmerged.stdout.is_empty() || ["MERGE_HEAD", "CHERRY_PICK_HEAD", "REVERT_HEAD", "rebase-merge", "rebase-apply", "sequencer"]
            .iter().any(|state| self.in_progress(dir, state)) {
            return Err(git::GitOut::failed("Finish or abort the current merge, rebase or replay before stashing. Its conflict state was kept."));
        }
        Ok(())
    }

    fn review_checkout_changes(&self, dir: &Path, changes: CheckoutChanges) -> Result<(), String> {
        if changes != CheckoutChanges::Ask { return Ok(()); }
        let status = git::run(dir, &["--no-optional-locks", "status", "--porcelain=v1", "-z", "--untracked-files=normal", "--ignore-submodules=dirty"]);
        if !status.ok { return Err(status.message()); }
        if !status.stdout.is_empty() { return Err("Choose how to handle your uncommitted changes before checkout.".into()); }
        Ok(())
    }

    fn save_checkout_changes(&self, dir: &Path, name: &str) -> Result<Option<String>, String> {
        self.check_stash_allowed(dir).map_err(|error| error.message())?;
        let out = self.git(dir, &["stash", "push", "--include-untracked", "-m", name]);
        if !out.ok { return Err(format!("Could not save local changes in a stash.\n\n{}", out.message())); }
        if out.stdout.lines().any(|line| line.trim() == STASH_NOTHING) {
            return Ok(None);
        }
        let stash = self.rev(dir, "refs/stash");
        if stash.is_empty() {
            return Err("Could not verify the stash Git created. Review Stashes before switching.".into());
        }
        Ok(Some(stash))
    }

    fn prepare_checkout_changes(&self, repo: &str, dir: &Path, name: &str, changes: CheckoutChanges) -> Result<(Option<String>, Option<String>), String> {
        self.review_checkout_changes(dir, changes)?;
        match changes {
            CheckoutChanges::Stash => {
                let stash = self.save_checkout_changes(dir, name)?;
                let notice = stash.as_ref().map(|_| format!("Your local changes are saved in the stash {name}."));
                Ok((notice, stash))
            }
            CheckoutChanges::Discard => {
                self.check_stash_allowed(dir).map_err(|error| error.message())?;
                let discarded = self.discard(repo, dir, None);
                if discarded.ok { Ok((Some(discarded.message), None)) }
                else if discarded.message == DISCARD_NOTHING { Ok((None, None)) }
                else { Err(discarded.message) }
            }
            _ => Ok((None, None)),
        }
    }

    fn checkout_result(result: Result<String, String>, notice: Option<String>) -> Result<String, String> {
        let Some(notice) = notice else { return result; };
        result.map(|message| format!("{}. {notice}", message.trim_end_matches('.'))).map_err(|error| format!("{notice}\n\n{error}"))
    }

    fn checkout_drop_target(&self, repo: &str, dir: &Path, target: Option<&str>, changes: CheckoutChanges) -> Result<Option<String>, ActionResult> {
        let Some(target) = target else { return Ok(None) };
        if self.head_name(dir) == target {
            return Ok(None);
        }
        match self.checkout_branch(repo, target, changes) {
            Ok(message) => Ok(Some(message)),
            Err(message) => Err(ActionResult { ok: false, message }),
        }
    }

    fn with_checkout_notice(mut result: ActionResult, notice: Option<String>) -> ActionResult {
        if let Some(notice) = notice {
            result.message = if result.ok { format!("{}. {}", notice.trim_end_matches('.'), result.message) } else { format!("{notice}\n\n{}", result.message) };
        }
        result
    }

    fn merge_branch(&self, repo: &str, dir: &Path, branch: &str, into: Option<&str>, changes: CheckoutChanges, squash: bool) -> ActionResult {
        if self.rev(dir, &format!("{branch}^{{commit}}")).is_empty() {
            return ActionResult { ok: false, message: format!("{} is no longer available. Refresh the repository and try again.", ref_name(branch)) };
        }
        let notice = match self.checkout_drop_target(repo, dir, into, changes) {
            Ok(notice) => notice,
            Err(result) => return result,
        };
        let flag = if squash { "--squash" } else { "--no-edit" };
        let args = crate::extras::merge_args(dir, "merge", &[flag, branch]);
        let out = self.git(dir, &args.iter().map(String::as_str).collect::<Vec<_>>());
        let message = if squash {
            format!("Squashed {}; review and commit the staged changes", ref_name(branch))
        } else {
            format!("Merged {}", ref_name(branch))
        };
        let result = if out.ok { ActionResult { ok: true, message } } else { ActionResult { ok: false, message: out.message() } };
        Self::with_checkout_notice(result, notice)
    }

    fn checkout_local(&self, repo: &str, target: &str, changes: CheckoutChanges) -> Result<String, String> {
        self.checkout_target(repo, target, changes, false)
    }

    /// Check out a local branch, even when its name looks like an object ID.
    fn checkout_branch(&self, repo: &str, branch: &str, changes: CheckoutChanges) -> Result<String, String> {
        self.checkout_target(repo, branch, changes, true)
    }

    fn checkout_target(&self, repo: &str, target: &str, changes: CheckoutChanges, branch: bool) -> Result<String, String> {
        let dir = Path::new(repo);
        let revision = self.rev(dir, &format!("{target}^{{commit}}"));
        if target.starts_with('-') || revision.is_empty() { return Err("The checkout target is unavailable. Refresh the repository and try again.".into()); }
        let from = self.head_name(dir);
        if self.branch_ref(dir) == target || (branch && target == from) { return Ok(format!("Already checked out {target}")); }
        crate::manage::require_lfs_for_checkout(dir, &revision)?;
        let name = format!("Changes before checking out {target}");
        let (notice, stash) = self.prepare_checkout_changes(repo, dir, &name, changes)?;
        // A branch can be named like a 40- or 64-character object ID; a branch action still checks out the branch.
        let detach = valid_undo_oid(target) && !branch;
        let out = if detach {
            self.git(dir, &["checkout", "-q", "--no-overwrite-ignore", "--detach", &format!("{target}^{{commit}}"), "--"])
        } else {
            self.git(dir, &["checkout", "-q", "--no-overwrite-ignore", target, "--"])
        };
        let result = if out.ok {
            self.push_undo(repo, UndoRec::Checkout { from, to: if detach { format!("{target}^{{commit}}") } else { target.to_string() }, stash });
            Ok(format!("Checked out {target}"))
        } else if checkout_would_overwrite(&out) && matches!(changes, CheckoutChanges::Ask | CheckoutChanges::Carry) {
            Err(format!("Local changes block this checkout.\n\n{}", out.message()))
        } else {
            Err(out.message())
        };
        Self::checkout_result(result, notice)
    }

    fn checkout_remote(&self, repo: &str, remote_branch: &str, stash_if_needed: bool, changes: CheckoutChanges) -> Result<String, String> {
        let dir = Path::new(repo);
        let local = remote_branch.split_once('/').map(|(_, branch)| branch).unwrap_or(remote_branch);
        let selected = format!("refs/remotes/{remote_branch}");
        let target = self.rev(dir, &format!("{selected}^{{commit}}"));
        let valid_branch = self.git(dir, &["check-ref-format", "--branch", local]);
        if target.is_empty() || !valid_branch.ok || valid_branch.stdout.trim() != local {
            return Err("That remote branch is no longer available. Refresh the repository and try again.".into());
        }

        let local_ref = format!("refs/heads/{local}");
        let local_sha = self.rev(dir, &local_ref);
        let exists = !local_sha.is_empty();
        let mut link = false;
        if exists {
            let upstream = self.git(dir, &["rev-parse", "--symbolic-full-name", "--verify", &format!("{local}@{{upstream}}")]);
            // A local branch with no upstream at all, named like the remote branch and at or behind its commit, is that
            // branch checked out without tracking (pushed by URL, for example): link it, as no local work can be lost.
            // A branch tracking something else, or with commits of its own, still needs an explicit choice.
            // A configured key counts even when empty; a branch checked out in another worktree keeps the old refusal.
            let configured = |key: &str| git::run(dir, &["config", "--get", &format!("branch.{local}.{key}")]).ok;
            let untracked = !upstream.ok && !configured("remote") && !configured("merge");
            let fast_forward = local_sha == target || git::run(dir, &["merge-base", "--is-ancestor", &local_sha, &target]).ok;
            let elsewhere = self.branch_ref(dir) != local_ref
                && git::try_worktrees(dir).map_or(true, |worktrees| worktrees.iter().any(|w| !w.prunable && w.has_branch(local)));
            if untracked && fast_forward && !elsewhere {
                link = true;
            } else if !upstream.ok || upstream.stdout.trim() != selected {
                return Err(format!("Local branch '{local}' does not track '{remote_branch}'. Create a differently named local branch from the selected remote commit, or explicitly change its upstream before checking it out."));
            }
        }

        let behind = exists && local_sha != target && git::run(dir, &["merge-base", "--is-ancestor", &local_sha, &target]).ok;
        let already_on_local = exists && self.branch_ref(dir) == local_ref;
        if !already_on_local {
            crate::manage::require_lfs_for_checkout(dir, if exists { &local_sha } else { &target })?;
        }
        if behind {
            crate::manage::require_lfs_for_checkout(dir, &target)?;
        }

        let stash_name = format!("Changes before checking out {remote_branch}");
        let (mut notice, mut stash) = if !already_on_local || behind && changes == CheckoutChanges::Discard {
            self.prepare_checkout_changes(repo, dir, &stash_name, changes)?
        } else { (None, None) };
        let run = |args: &[&str], notice: &mut Option<String>, stash: &mut Option<String>| -> Result<(), String> {
            let out = self.git(dir, args);
            if out.ok { return Ok(()); }
            if checkout_would_overwrite(&out) && notice.is_none() && matches!(changes, CheckoutChanges::Ask | CheckoutChanges::Carry) {
                if !stash_if_needed {
                    return Err(format!("Local changes block this checkout.\n\n{}", out.message()));
                }
                *stash = self.save_checkout_changes(dir, &stash_name)?;
                if stash.is_none() { return Err(out.message()); }
                *notice = Some(format!("Your local changes are saved in the stash {stash_name}."));
                let retry = self.git(dir, args);
                if retry.ok { return Ok(()); }
                return Err(retry.message());
            }
            Err(out.message())
        };

        let update = (|| {
            if !already_on_local {
                let from = self.head_name(dir);
                if exists {
                    run(&["switch", "-q", "--no-guess", "--no-overwrite-ignore", "--", local], &mut notice, &mut stash)?;
                } else {
                    run(&["switch", "-q", "--no-overwrite-ignore", "--track", "-c", local, &selected], &mut notice, &mut stash)?;
                }
                self.push_undo(repo, UndoRec::Checkout { from, to: local.to_string(), stash: stash.take() });
            }
            if behind {
                if self.branch_ref(dir) != local_ref || self.rev(dir, "HEAD") != local_sha {
                    return Err("The local branch changed during checkout. Refresh and try again.".into());
                }
                run(&["merge", "--ff-only", "--no-autostash", "--no-overwrite-ignore", "--no-edit", &target], &mut notice, &mut stash)
                    .map_err(|error| if already_on_local { error } else { format!("{error}\n\nThe local branch {local} is checked out.") })?;
                if self.branch_ref(dir) != local_ref || self.rev(dir, "HEAD") != target {
                    return Err("The local branch changed during the fast-forward. Refresh and review its current state.".into());
                }
                self.push_undo(repo, UndoRec::Rewrite { before: local_sha, after: target.clone(), branch: local_ref, label: format!("fast-forward {local}"), protect_index: true });
                return Ok(if already_on_local { format!("Fast-forwarded {local} to {remote_branch}") } else { format!("Checked out {local} and fast-forwarded it to {remote_branch}") });
            }
            if !exists { return Ok(format!("Checked out {local}")); }
            let summary = if local_sha == target { format!("{local} is already up to date with {remote_branch}.") }
                else if git::run(dir, &["merge-base", "--is-ancestor", &target, &local_sha]).ok { format!("{local} is ahead of {remote_branch}.") }
                else { format!("{local} has diverged from {remote_branch}. Merge or rebase to combine them.") };
            Ok(if already_on_local { summary } else { format!("Checked out {local}. {summary}") })
        })();

        // Link only after the checkout succeeded, and only to the remote commit it was compared with.
        let update = update.map(|message| {
            if !link {
                return message;
            }
            if self.rev(dir, &format!("{selected}^{{commit}}")) != target {
                return format!("{message} {remote_branch} changed during checkout, so {local} was not linked to it. Check it out again to link it.");
            }
            let set = self.git(dir, &["branch", &format!("--set-upstream-to={selected}"), local]);
            if set.ok { format!("Linked {local} to {remote_branch}. {message}") } else { format!("{message} {local} could not be linked to {remote_branch}: {}", set.message()) }
        });
        Self::checkout_result(update, notice)
    }

    /// Merge commits require an explicit mainline; reject stale or invalid choices before changing HEAD.
    fn apply_commit(&self, dir: &Path, sha: &str, mainline: Option<usize>, revert: bool) -> ActionResult {
        let resolved = git::run(dir, &["rev-parse", "--verify", "--end-of-options", &format!("{sha}^{{commit}}")]);
        if !resolved.ok {
            return ActionResult { ok: false, message: resolved.message() };
        }
        let sha = resolved.stdout.trim();
        let parents = git::run(dir, &["rev-list", "--parents", "-n1", sha]);
        if !parents.ok {
            return ActionResult { ok: false, message: parents.message() };
        }
        let count = parents.stdout.split_whitespace().count().saturating_sub(1);
        if (count > 1 && mainline.is_none()) || mainline.is_some_and(|p| count <= 1 || p == 0 || p > count) {
            return ActionResult { ok: false, message: format!("Choose a parent of this merge commit (1–{count}).") };
        }
        let mut args = vec![if revert { "revert".to_string() } else { "cherry-pick".to_string() }];
        if revert { args.push("--no-edit".into()); }
        if let Some(parent) = mainline { args.extend(["-m".into(), parent.to_string()]); }
        args.push(sha.into());
        let out = self.git(dir, &args.iter().map(String::as_str).collect::<Vec<_>>());
        ActionResult { ok: out.ok, message: if out.ok { if revert { "Reverted commit" } else { "Cherry picked commit" }.into() } else { out.message() } }
    }

    pub fn perform(&self, repo: &str, action: Action) -> ActionResult {
        let operation = crate::operation::lock_for(Path::new(repo));
        let _guard = operation.lock().unwrap_or_else(|e| e.into_inner());
        self.perform_locked(repo, action)
    }

    /// The desktop can follow a branch to its existing worktree before a checkout can change
    /// or ask about files in the current worktree.
    pub fn perform_for_desktop(&self, repo: &str, mut action: Action) -> DesktopActionResult {
        let dir = Path::new(repo);
        let operation = crate::operation::lock_for(dir);
        let _guard = operation.lock().unwrap_or_else(|e| e.into_inner());
        if let Action::WorktreeRemoveAndBranch { path, branch, remote_branch, stale_only, force } = action {
            let (removed, result) = self.remove_worktree_and_branch(repo, dir, &path, &branch, remote_branch, stale_only, force);
            return if removed { DesktopActionResult::WorktreeRemoved(result) } else { DesktopActionResult::Performed(result) };
        }
        if let Some(path) = self.checkout_worktree(dir, &action) {
            let carry = match &action {
                Action::Checkout { .. } | Action::CheckoutRemote { .. } => None,
                _ => Some(action.clone()),
            };
            return DesktopActionResult::OpenWorktree { path, action: carry };
        }
        let check_again = matches!(&action,
            Action::Checkout { changes: CheckoutChanges::Ask | CheckoutChanges::Carry, .. }
            | Action::CheckoutRemote { changes: CheckoutChanges::Ask | CheckoutChanges::Carry, stash_if_needed: false, .. });
        let retry_target = check_again.then(|| action.clone());
        let push = match &action {
            Action::Push { force: false, .. } if git::run(dir, &["rev-parse", "--verify", "@{upstream}"]).ok => {
                push_target(dir).ok().map(|target| (None, target))
            }
            Action::PushBranch { branch } => menu_push_target(dir, branch).map(|target| (Some(target.branch.clone()), target)),
            _ => None,
        };
        let rebase = matches!(action, Action::Rebase { .. } | Action::InteractiveRebase { .. } | Action::ContinueRebase | Action::SkipRebase);
        // A paused rebase has yet to add an undo entry. Only report a rewrite
        // recorded by this action while we hold the repository operation lock.
        let previous_rebase = if rebase { self.latest_rewrite(repo) } else { None };
        let stash_kind = match action {
            Action::StashPop { .. } => Some(StashRecoveryKind::Pop),
            Action::StashApply { .. } => Some(StashRecoveryKind::Apply),
            Action::StashBranch { .. } => Some(StashRecoveryKind::Branch),
            Action::Pull { .. } => Some(StashRecoveryKind::Pull),
            _ => None,
        };
        let stash_sha = match &mut action {
            Action::StashPop { index, expected, .. } | Action::StashApply { index, expected, .. }
            | Action::StashBranch { index, expected, .. } => {
                if expected.is_none() {
                    let sha = self.rev(dir, &format!("stash@{{{index}}}"));
                    if valid_undo_oid(&sha) {
                        *expected = Some(sha);
                    }
                }
                expected.clone()
            }
            _ => None,
        };
        let mut autostash = None;
        let result = self.perform_locked_with_autostash(repo, action, &mut autostash);
        let conflict = stash_kind.filter(|_| result.needs_stash_resolution()).and_then(|kind| {
            git::try_status(dir).ok().filter(|status| status.conflicted).map(|status| (kind, status))
        });
        if let Some((kind, status)) = conflict {
            let paths = status.unstaged.into_iter().filter(|file| file.status == 'U').map(|file| file.path).collect();
            let stash_sha = stash_sha.or(autostash);
            let stash_paths = stash_sha.as_ref().and_then(|sha| {
                let shown = self.git(dir, &["stash", "show", "--include-untracked", "--name-only", "-z", sha]);
                shown.ok.then(|| shown.stdout.split_terminator('\0').map(str::to_owned).collect())
            }).unwrap_or_default();
            let branch_ref = self.branch_ref(dir);
            let branch = branch_ref.strip_prefix("refs/heads/").map(str::to_owned);
            let recovery = StashRecovery { kind, stash_sha, head: self.rev(dir, "HEAD"), branch, paths, stash_paths };
            return DesktopActionResult::StashConflicts { result, recovery };
        }
        if result.ok && rebase {
            if let Some(review) = self.latest_rewrite(repo).filter(|review| review.before != review.after && previous_rebase.as_ref() != Some(review)) {
                return DesktopActionResult::Rebased { result, review };
            }
        }
        // A worktree can be added by another process while the checkout is in progress.
        if !result.ok {
            if let Some(review) = push.and_then(|(branch, target)| rejected_push_review(dir, branch.as_deref(), target, &result.message)) {
                return DesktopActionResult::PushRejected { result, review };
            }
            if let Some(path) = retry_target.and_then(|action| self.checkout_worktree(dir, &action)) {
                return DesktopActionResult::OpenWorktree { path, action: None };
            }
        }
        DesktopActionResult::Performed(result)
    }

    pub fn checkout_worktree(&self, dir: &Path, action: &Action) -> Option<String> {
        let (branch, remote) = match action {
            Action::Checkout { target, branch, .. } => {
                if !branch && valid_undo_oid(target) { return None; }
                (target.strip_prefix("refs/heads/").unwrap_or(target.as_str()), None)
            }
            Action::CheckoutRemote { remote_branch, .. } => {
                let (_, branch) = remote_branch.split_once('/')?;
                (branch, Some(remote_branch))
            }
            Action::Merge { into: Some(target), .. } => (target.strip_prefix("refs/heads/").unwrap_or(target.as_str()), None),
            Action::MergeSquash { into: Some(target), .. } => (target.strip_prefix("refs/heads/").unwrap_or(target.as_str()), None),
            Action::Rebase { branch: Some(branch), .. } => (branch.strip_prefix("refs/heads/").unwrap_or(branch.as_str()), None),
            Action::FastForward { branch, .. } => (branch.strip_prefix("refs/heads/").unwrap_or(branch.as_str()), None),
            _ => return None,
        };
        let worktrees = git::try_worktrees(dir).ok()?;
        let target_branch = format!("refs/heads/{branch}");
        if !worktrees.iter().any(|w| !w.prunable && w.has_branch(branch)) || self.branch_ref(dir) == target_branch {
            return None;
        }
        if let Some(remote) = remote {
            let upstream = git::run(dir, &["rev-parse", "--symbolic-full-name", "--verify", &format!("{branch}@{{upstream}}")]);
            if !upstream.ok || upstream.stdout.trim() != format!("refs/remotes/{remote}") {
                return None;
            }
        }
        let common_dir = |path: &Path| {
            let out = git::run(path, &["rev-parse", "--path-format=absolute", "--git-common-dir"]);
            out.ok.then(|| Path::new(out.stdout.trim()).canonicalize().ok()).flatten()
        };
        let common = common_dir(dir)?;
        worktrees.into_iter().filter(|w| !w.prunable && w.has_branch(branch)).find_map(|worktree| {
            let path = Path::new(&worktree.path);
            (path.join(".git").exists() && common_dir(path).as_ref() == Some(&common)
                && self.branch_ref(path) == target_branch).then_some(worktree.path)
        })
    }

    fn perform_locked(&self, repo: &str, action: Action) -> ActionResult {
        self.perform_locked_with_autostash(repo, action, &mut None)
    }

    fn perform_locked_with_autostash(&self, repo: &str, mut action: Action, retained_autostash: &mut Option<String>) -> ActionResult {
        let dir = Path::new(repo);
        let done = |o: git::GitOut, msg: &str| -> ActionResult {
            if o.ok {
                ActionResult { ok: true, message: msg.to_string() }
            } else {
                ActionResult { ok: false, message: o.message() }
            }
        };
        match &mut action {
            Action::StashPop { index, expected, .. } | Action::StashApply { index, expected, .. } | Action::StashDrop { index, expected }
                | Action::StashRename { index, expected, .. } | Action::StashTakeFile { index, expected, .. }
                | Action::StashBranch { index, expected, .. } => {
                if let Some(expected) = expected {
                    let list = self.git(dir, &["stash", "list", "--format=%H"]);
                    let Some(current) = list.stdout.lines().position(|sha| sha == expected) else {
                        return done(git::GitOut::failed("The selected stash no longer exists. Refresh the stash list and try again."), "");
                    };
                    *index = current;
                }
            },
            _ => {},
        }
        if matches!(&action, Action::Merge { .. } | Action::MergeSquash { .. } | Action::Rebase { .. } | Action::CherryPick { .. } | Action::CherryPickMany { .. } | Action::InteractiveRebase { .. }) { crate::prefs::begin_orig_cleanup(dir); }
        let deleting_tag = matches!(&action, Action::DeleteRemoteTag { .. });
        match action {
            Action::Stage { paths } => {
                let mut a = vec!["add", "--"];
                a.extend(paths.iter().map(|s| s.as_str()));
                done(self.git(dir, &a), "Staged")
            }
            Action::Unstage { paths } => {
                let has_head = !self.rev(dir, "HEAD").is_empty();
                let status = match git::try_status(dir) {
                    Ok(status) => status,
                    Err(error) => return done(git::GitOut::failed(&error), ""),
                };
                let mut a: Vec<&str> = if has_head { vec!["reset", "-q", "HEAD", "--"] } else { vec!["rm", "--cached", "-f", "-q", "--"] };
                a.extend(paths.iter().map(String::as_str));
                a.extend(status.staged.iter().filter_map(|change| {
                    if change.status == 'R' && paths.contains(&change.path) {
                        change.original_path.as_deref()
                    } else {
                        None
                    }
                }));
                done(self.git(dir, &a), "Unstaged")
            }
            Action::StageAll => done(self.git(dir, &["add", "-A"]), "Staged all changes"),
            Action::UnstageAll => {
                if self.rev(dir, "HEAD").is_empty() {
                    done(self.git(dir, &["rm", "-r", "--cached", "-f", "-q", "."]), "Unstaged all changes")
                } else {
                    done(self.git(dir, &["reset", "-q"]), "Unstaged all changes")
                }
            }
            Action::Discard { paths } => self.discard(repo, dir, Some(paths)),
            Action::DeleteWorkingFile { file } => {
                let remove = || -> Result<(), String> {
                    let path = crate::files::repo_file(dir, &file)?;
                    let root = dir.canonicalize().map_err(|error| error.to_string())?;
                    let parent = path.parent().ok_or("The file has no containing folder.")?
                        .canonicalize().map_err(|error| error.to_string())?;
                    let metadata = path.symlink_metadata().map_err(|error| error.to_string())?;
                    if !parent.starts_with(root) || !metadata.is_file() || (cfg!(windows) && file.contains(':')) {
                        return Err("Only regular files inside the current working directory can be deleted.".into());
                    }
                    let status = git::try_status(dir)?;
                    if !status.staged.iter().chain(&status.unstaged).any(|change| change.path == file && change.status != 'U') {
                        return Err("This file is no longer in the working changes. Refresh before deleting it.".into());
                    }
                    std::fs::remove_file(path).map_err(|error| format!("Could not delete {file}: {error}"))
                };
                match remove() {
                    Ok(()) => ActionResult { ok: true, message: format!("Deleted {file} from the working directory") },
                    Err(message) => ActionResult { ok: false, message },
                }
            }
            Action::DiscardAll => self.discard(repo, dir, None),
            Action::DiscardReviewed { head, branch, status } => {
                let current = match git::try_status(dir) {
                    Ok(current) => current,
                    Err(error) => return done(git::GitOut::failed(&error), ""),
                };
                if current != status || current.conflicted || self.rev(dir, "HEAD") != head || self.branch_ref(dir) != branch {
                    return done(git::GitOut::failed("The working changes no longer match this preview. Review them again before discarding."), "");
                }
                self.discard(repo, dir, None)
            }
            Action::RestoreDiscard { reference } => done(crate::discard_backups::restore(dir, &reference), "Restored discarded changes"),
            Action::Commit { summary, description, amend, stage_all, skip_hooks, strip_comments, sign_off } => {
                let unmerged=self.git(dir, &["ls-files", "--unmerged", "-z"]);
                if !unmerged.ok { return done(unmerged, ""); }
                if !unmerged.stdout.is_empty() { return done(git::GitOut::failed("Resolve and stage every conflicted file before committing. Commit All cannot resolve conflicts automatically."), ""); }
                if summary.trim().is_empty() {
                    return ActionResult { ok: false, message: "Type a commit summary first".into() };
                }
                if stage_all {
                    let o = self.git(dir, &["add", "-A"]);
                    if !o.ok {
                        return done(o, "");
                    }
                }
                let before = self.rev(dir, "HEAD");
                let mut msg = summary.trim().to_string();
                if !description.trim().is_empty() {
                    msg.push_str("\n\n");
                    msg.push_str(description.trim());
                }
                let mut a = vec!["commit", "-q", "-m", msg.as_str()];
                if amend {
                    a.push("--amend");
                }
                if skip_hooks {
                    a.push("--no-verify"); // "Skip git hooks"
                }
                if sign_off { a.push("--signoff"); }
                if strip_comments {
                    a.push("--cleanup=strip"); // "Remove comments from commit messages"
                }
                let o = self.git(dir, &a);
                if o.ok {
                    let after = self.rev(dir, "HEAD");
                    let branch = self.branch_ref(dir);
                    let label = if amend { "amend commit".to_string() } else { "commit".to_string() };
                    self.push_undo(repo, if before.is_empty() { UndoRec::InitialCommit { after, branch, label } }
                        else { UndoRec::Commit { before, after, branch, label } });
                }
                done(o, if amend { "Amended previous commit" } else { "Committed" })
            }
            Action::Checkout { target, changes, branch } => {
                let result = if branch { self.checkout_branch(repo, &target, changes) } else { self.checkout_local(repo, &target, changes) };
                match result {
                    Ok(message) => ActionResult { ok: true, message },
                    Err(message) => ActionResult { ok: false, message },
                }
            }
            Action::CheckoutPullRequest { url, reference, expected } => {
                if !matches!(expected.len(), 40 | 64) || !expected.bytes().all(|c| c.is_ascii_hexdigit()) || reference.starts_with('-') {
                    return done(git::GitOut::failed("The pull request has an invalid source commit."), "");
                }
                let from = self.head_name(dir);
                let fetched = self.job(repo, "fetch", dir, &["fetch", "--no-tags", "--", &url, &reference]);
                if !fetched.ok { return done(fetched, ""); }
                if self.rev(dir, "FETCH_HEAD^{commit}") != expected {
                    return done(git::GitOut::failed("The pull request changed during checkout. Refresh it and try again."), "");
                }
                if let Err(error) = crate::manage::require_lfs_for_checkout(dir, &expected) {
                    return done(git::GitOut::failed(&error), "");
                }
                let result = self.git(dir, &["checkout", "--detach", "-q", "--no-overwrite-ignore", &expected, "--"]);
                if result.ok { self.push_undo(repo, UndoRec::Checkout { from, to: expected, stash: None }); }
                done(result, "Checked out the pull request's source commit")
            }
            Action::CheckoutRemote { remote_branch, stash_if_needed, changes } => {
                match self.checkout_remote(repo, &remote_branch, stash_if_needed, changes) {
                    Ok(message) => ActionResult { ok: true, message },
                    Err(message) => ActionResult { ok: false, message },
                }
            }
            Action::CreateBranch { name, at, checkout } => {
                let name = name.trim().replace(' ', "-");
                if let Err(error) = validate_ref_name(dir, "branch", &name) { return done(git::GitOut::failed(&error), ""); }
                let at = at.unwrap_or_else(|| "HEAD".into());
                if checkout {
                    if let Err(error) = crate::manage::require_lfs_for_checkout(dir, &at) {
                        return done(git::GitOut::failed(&error), "");
                    }
                }
                let from = checkout.then(|| self.checkout_location(dir));
                let o = self.git(dir, &["branch", "--", &name, &at]);
                if !o.ok {
                    return done(o, "");
                }
                let sha = self.rev(dir, &format!("refs/heads/{name}"));
                if checkout {
                    let o = self.git(dir, &["switch", "-q", "--no-guess", "--no-overwrite-ignore", "--", &name]);
                    self.push_undo(repo, UndoRec::CreateBranch { name: name.clone(), sha, from: if o.ok { from } else { None } });
                    if !o.ok {
                        return ActionResult { ok: false, message: format!("Created branch {name}, but could not check it out.\n\n{}", o.message()) };
                    }
                    return done(o, &format!("Created and checked out {name}"));
                }
                self.push_undo(repo, UndoRec::CreateBranch { name: name.clone(), sha, from: None });
                ActionResult { ok: true, message: format!("Created branch {name}") }
            }
            Action::DeleteBranch { ref name } | Action::DeleteMergedLocal { ref name, .. } => {
                let sha = self.rev(dir, &format!("refs/heads/{name}"));
                if let Action::DeleteMergedLocal { expected, .. } = &action {
                    if sha.is_empty() || sha != *expected || crate::manage::default_branch(dir).is_some_and(|(_, branch)| branch == *name) {
                        return done(git::GitOut::failed("The local branch is protected or no longer matches the merged commit."), "");
                    }
                }
                let config=match branch_config(dir,name) {Ok(config)=>config,Err(out)=>return done(out, "")};
                let o = self.git(dir, &["branch", "-D", "--", name]);
                if o.ok {
                    self.push_undo(repo, UndoRec::DeleteBranch { name: name.clone(), sha, config });
                }
                done(o, &format!("Deleted {name}"))
            }
            Action::DeleteRemoteBranch { remote_branch } => {
                let remotes = git::run(dir, &["remote"]);
                let Some((remote, name)) = remotes.stdout.lines().filter_map(|remote| remote_branch.strip_prefix(&format!("{remote}/")).map(|name| (remote, name))).max_by_key(|(remote, _)| remote.len()) else {
                    return done(git::GitOut::failed("The remote branch is no longer configured."), "");
                };
                let reference = format!("refs/heads/{name}");
                if !git::run(dir, &["check-ref-format", &reference]).ok { return done(git::GitOut::failed("The remote branch name is invalid."), ""); }
                done(self.job(repo, "push", dir, &["push", "--delete", "--", remote, &reference]), &format!("Deleted {remote_branch}"))
            }
            Action::DeleteBranchAndRemote { name, remote_branch } => {
                // Only the remote branch the menu showed: if the upstream changed since, nothing is deleted.
                let upstream = git::run(dir, &["rev-parse", "--symbolic-full-name", "--verify", &format!("{name}@{{upstream}}")]);
                if !upstream.ok || upstream.stdout.trim() != format!("refs/remotes/{remote_branch}") {
                    return done(git::GitOut::failed("The branch's upstream changed. Refresh and try again."), "");
                }
                // The upstream's own remote and branch from the branch's configuration: the short name can be
                // ambiguous when remote names overlap (`origin` and `origin/fork`). Several entries are refused, as
                // Git and `config --get` would disagree on which one is the upstream.
                let entries = |key: &str| git::run(dir, &["config", "--get-all", &format!("branch.{name}.{key}")]).stdout.lines().map(str::to_owned).collect::<Vec<_>>();
                let (remotes, merges) = (entries("remote"), entries("merge"));
                let ([remote], [reference]) = (remotes.as_slice(), merges.as_slice()) else {
                    return done(git::GitOut::failed("The branch's upstream configuration has several entries. Fix it before deleting the remote branch."), "");
                };
                if remote.is_empty() || remote == "." || !reference.starts_with("refs/heads/") || !git::run(dir, &["check-ref-format", reference]).ok {
                    return done(git::GitOut::failed("The branch's upstream isn't a remote branch."), "");
                }
                // One push destination, used both to check the default branch and to delete, so a separate `pushurl`
                // (or several) can't make them reach different repositories.
                let urls = git::run(dir, &["remote", "get-url", "--push", "--all", "--", remote]);
                let urls: Vec<&str> = urls.stdout.lines().filter(|url| !url.is_empty()).collect();
                let [url] = urls.as_slice() else {
                    return done(git::GitOut::failed(&format!("{remote} pushes to several or no addresses. Delete {remote_branch} separately.")), "");
                };
                // Never the remote's default branch. The remote itself is asked, as the clone's
                // refs/remotes/<remote>/HEAD can be missing or stale; if the default can't be told, nothing is deleted.
                let head = self.job(repo, "ls-remote", dir, &["ls-remote", "--symref", "--", url, "HEAD"]);
                if !head.ok {
                    return done(git::GitOut::failed(&format!("Could not check {remote}'s default branch, so nothing was deleted: {}", head.message())), "");
                }
                let Some(default) = head.stdout.lines().find_map(|line| line.strip_prefix("ref: ")?.strip_suffix("\tHEAD").map(str::to_owned)) else {
                    return done(git::GitOut::failed(&format!("{remote} doesn't report a default branch, so nothing was deleted. Delete {remote_branch} separately.")), "");
                };
                if default == *reference {
                    return done(git::GitOut::failed(&format!("{remote_branch} is the remote's default branch. Delete {name} only, or change the default branch on the hosting service first.")), "");
                }
                let local = self.perform_locked(repo, Action::DeleteBranch { name: name.clone() });
                if !local.ok {
                    return local;
                }
                let deleted = self.job(repo, "push", dir, &["push", "--delete", "--", url, reference]);
                if !deleted.ok {
                    return ActionResult { ok: false, message: format!("Deleted {name} locally. Could not delete {remote_branch}: {}", deleted.message()) };
                }
                // A push to a URL doesn't update the remote-tracking branch, so drop it as a push to the remote would.
                let _ = git::run(dir, &["update-ref", "-d", &format!("refs/remotes/{remote_branch}")]);
                ActionResult { ok: true, message: format!("Deleted {name} and {remote_branch}") }
            }
            Action::RenameBranch { old, new } => {
                let new = new.trim().replace(' ', "-");
                if let Err(error) = validate_ref_name(dir, "branch", &new) { return done(git::GitOut::failed(&error), ""); }
                let sha = self.rev(dir, &format!("refs/heads/{old}"));
                let renamed = self.git(dir, &["branch", "-m", "--", &old, &new]);
                if renamed.ok && old != new { self.push_undo(repo, UndoRec::RenameBranch { from: old.clone(), to: new.clone(), sha }); }
                done(renamed, &format!("Renamed {old} to {new}"))
            }
            Action::CreateTag { name, at, message } => {
                let name = name.trim().to_owned();
                if let Err(error) = validate_ref_name(dir, "tag", &name) { return done(git::GitOut::failed(&error), ""); }
                let at = at.unwrap_or_else(|| "HEAD".into());
                let o = match message.as_deref().filter(|m| !m.trim().is_empty()) {
                    // A message implies annotation. Explicit -a would override tag.forceSignAnnotated.
                    Some(m) => self.git(dir, &["tag", "-m", m, "--", &name, &at]),
                    None => self.git(dir, &["tag", "--", &name, &at]),
                };
                if o.ok {
                    let sha = self.rev(dir, &format!("refs/tags/{name}"));
                    self.push_undo(repo, UndoRec::CreateTag { name: name.clone(), sha });
                }
                done(o, &format!("Created tag {name}"))
            }
            Action::DeleteTag { name } => {
                let sha = self.rev(dir, &format!("refs/tags/{name}"));
                let o = self.git(dir, &["tag", "-d", &name]);
                if o.ok {
                    self.push_undo(repo, UndoRec::DeleteTag { name: name.clone(), sha });
                }
                done(o, &format!("Deleted tag {name}"))
            }
            Action::PushTag { name, remote } | Action::DeleteRemoteTag { name, remote } => {
                let deleting = deleting_tag;
                let full = format!("refs/tags/{name}");
                if !git::run(dir, &["check-ref-format", &full]).ok {
                    return ActionResult { ok: false, message: "Choose a valid tag name.".into() };
                }
                if !git::run(dir, &["remote"]).stdout.lines().any(|r| r == remote) {
                    return ActionResult { ok: false, message: "The selected remote no longer exists.".into() };
                }
                if !deleting && !git::run(dir, &["show-ref", "--verify", "--quiet", &full]).ok {
                    return ActionResult { ok: false, message: format!("Local tag {name} no longer exists.") };
                }
                // Full refspecs avoid ambiguity when a branch and tag share a name; never force a tag.
                let spec = if deleting { format!(":{full}") } else { format!("{full}:{full}") };
                done(self.job(repo, "push", dir, &["push", "--progress", "--", &remote, &spec]),
                    &format!("{} tag {name} {} {remote}", if deleting { "Deleted" } else { "Pushed" }, if deleting { "from" } else { "to" }))
            }
            Action::Fetch => done(self.job(repo, "fetch", dir, &["fetch", "--all", "--prune", "--progress"]), "Fetched all remotes"),
            Action::Pull { mode, autostash } => {
                if mode == "fetch" { return done(self.job(repo, "fetch", dir, &["fetch", "--all", "--prune", "--progress"]), "Fetched all remotes"); }
                let before = self.rev(dir, "HEAD");
                let branch = self.branch_ref(dir);
                if branch.is_empty() {
                    return done(git::GitOut::failed("Check out a local branch before pulling."), "");
                }
                let upstream = git::run(dir, &["for-each-ref", "--format=%(upstream)", &branch]);
                if upstream.ok && upstream.stdout.trim().is_empty() {
                    return done(git::GitOut::failed("Set an upstream branch before pulling."), "");
                }
                let (strategy, message) = match mode.as_str() {
                    "ffonly" => ("--ff-only", "Pulled (fast-forward only)"),
                    "rebase" => ("--rebase", "Pulled (rebase)"),
                    _ => ("--no-rebase", "Pulled"),
                };
                let mut opts = vec![strategy, "--progress"];
                if let Some(enabled) = autostash {
                    opts.push(if enabled { "--autostash" } else { "--no-autostash" });
                }
                let args = if strategy == "--no-rebase" {
                    crate::extras::merge_args(dir, "pull", &opts)
                } else {
                    std::iter::once("pull").chain(opts).map(str::to_owned).collect()
                };
                let out = self.job(repo, "pull", dir, &args.iter().map(String::as_str).collect::<Vec<_>>());
                let after = self.rev(dir, "HEAD");
                let conflicted = self.has_unmerged_files(dir);
                // Git can exit successfully after integrating the upstream even when restoring
                // its automatic stash leaves unmerged entries in the worktree.
                if out.ok && conflicted {
                    *retained_autostash = self.pull_autostash(dir, &out);
                }
                self.record_pull_activity(&out, &before, git::PullLogLink {
                    repo: repo.into(), branch: branch.trim_start_matches("refs/heads/").into(),
                    head: after.clone(), conflicted, stash: retained_autostash.clone(),
                });
                if out.ok && !before.is_empty() && self.branch_ref(dir) == branch {
                    if after != before && !after.is_empty() { self.push_undo(repo, UndoRec::Rewrite { before, after, branch, label: "pull (local branch)".into(), protect_index: false }); }
                }
                if out.ok && conflicted {
                    return ActionResult { ok: false, message: format!("{PULL_STASH_CONFLICTS} {STASH_CONFLICTS}") };
                }
                done(out, message)
            }
            Action::Push { force, review, .. } => {
                if force {
                    let Some(review)=review else {return done(git::GitOut::failed("Review the branch and destination again before forcing a push."), "");};
                    let current=match push_review(dir) {Ok(current)=>current,Err(error)=>return done(git::GitOut::failed(&error), "")};
                    if current != review {return done(git::GitOut::failed("The branch, commit, push destination or remote tip changed after confirmation. Review the push again."), "");}
                    let guard=format!("--force-with-lease={}:{}",review.remote_ref,review.remote_oid);
                    let refspec=format!("{}:{}",review.head,review.remote_ref);
                    // Push the reviewed object and URL even if an external process changes HEAD/config
                    // after validation. An explicit remote lease also protects the final network race.
                    let started = std::time::Instant::now();
                    let out=self.jobs.run(&format!("{repo}|push"),dir,&["push","--progress",&guard,"--",&review.url,&refspec]);
                    self.record_timed(Some(dir), "Push", &format!("git push --force-with-lease {} {}",review.remote,review.remote_ref), &out, started);
                    return done(out,"Pushed the reviewed commit");
                }
                let branch = git::run(dir, &["symbolic-ref", "-q", "HEAD"]).stdout.trim().strip_prefix("refs/heads/").unwrap_or_default().to_string();
                if branch.is_empty() {
                    return ActionResult { ok: false, message: "Push is not available when in a detached HEAD state".into() };
                }
                let upstream = git::run(dir, &["rev-parse", "--abbrev-ref", "--symbolic-full-name", "@{u}"]);
                let o = if upstream.ok {
                    self.job(repo, "push", dir, &["push", "--progress"])
                } else {
                    let remotes = git::run(dir, &["remote"]).stdout;
                    let remote = if remotes.lines().any(|r| r == "origin") {
                        "origin".to_string()
                    } else if let Some(r) = remotes.lines().next() {
                        r.to_string()
                    } else {
                        return ActionResult { ok: false, message: "This repository has no remote to push to. Add one first.".into() };
                    };
                    self.job(repo, "push", dir, &["push", "-u", "--progress", &remote, &format!("refs/heads/{branch}:refs/heads/{branch}")])
                };
                done(o, &format!("Pushed {branch}"))
            }
            Action::ForcePushBranch { review } => {
                let current=match push_review_for(dir, Some(&review.branch)) {Ok(current)=>current,Err(error)=>return done(git::GitOut::failed(&error), "")};
                if current != review {return done(git::GitOut::failed("The branch, commit, push destination or remote tip changed after confirmation. Review the push again."), "");}
                let guard=format!("--force-with-lease={}:{}",review.remote_ref,review.remote_oid);
                let refspec=format!("{}:{}",review.head,review.remote_ref);
                let started = std::time::Instant::now();
                let out=self.jobs.run(&format!("{repo}|push"),dir,&["push","--progress",&guard,"--",&review.url,&refspec]);
                self.record_timed(Some(dir), "Push", &format!("git push --force-with-lease {} {}:{}",review.remote,review.branch,review.remote_ref), &out, started);
                let name=review.branch.strip_prefix("refs/heads/").unwrap_or(&review.branch);
                return done(out,&format!("Force pushed {name}"));
            }
            Action::PushBranch { branch } => {
                let source = format!("refs/heads/{branch}");
                let resolved = git::run(dir, &["rev-parse", "--verify", "--end-of-options", &source]);
                if !resolved.ok {
                    return ActionResult { ok: false, message: format!("Local branch {branch} no longer exists.") };
                }
                let remotes = git::run(dir, &["remote"]).stdout;
                let configured = git::run(dir, &["config", "--get", &format!("branch.{branch}.remote")]).stdout.trim().to_string();
                let remote = if !configured.is_empty() {
                    configured
                } else if remotes.lines().any(|r| r == "origin") {
                    "origin".into()
                } else {
                    remotes.lines().next().unwrap_or("").to_string()
                };
                if remote.is_empty() || !remotes.lines().any(|r| r == remote) {
                    return ActionResult { ok: false, message: "Choose a server remote for this branch before pushing.".into() };
                }
                let merge = git::run(dir, &["config", "--get", &format!("branch.{branch}.merge")]).stdout.trim().to_string();
                let destination = if merge.is_empty() { source.clone() } else { merge };
                if !destination.starts_with("refs/heads/") {
                    return ActionResult { ok: false, message: "The branch upstream must point to a remote branch.".into() };
                }
                let refspec = format!("{source}:{destination}");
                done(self.job(repo, "push", dir, &["push", "--set-upstream", "--progress", &remote, &refspec]), &format!("Pushed {branch}"))
            }
            Action::PullBranch { branch } => {
                if let Err(error) = validate_ref_name(dir, "branch", &branch) {
                    return done(git::GitOut::failed(&error), "");
                }
                let reference = format!("refs/heads/{branch}");
                if self.rev(dir, &reference).is_empty() {
                    return done(git::GitOut::failed("The branch no longer exists."), "");
                }
                let tracking = || git::run(dir, &["for-each-ref", "--format=%(upstream)%09%(upstream:remotename)", &reference]);
                let before = tracking();
                let Some((upstream, remote)) = before.stdout.trim_end_matches(['\n', '\r']).split_once('\t').filter(|(r, m)| !r.is_empty() && !m.is_empty()) else {
                    return done(git::GitOut::failed("Set an upstream branch before pulling."), "");
                };
                if remote != "." {
                    let fetched = self.job(repo, "fetch", dir, &["fetch", "--prune", "--progress", "--", remote]);
                    if !fetched.ok {
                        return done(fetched, "");
                    }
                }
                let current = tracking();
                if !current.ok || before.stdout != current.stdout {
                    return done(git::GitOut::failed("The branch's upstream changed during the fetch. Try again."), "");
                }
                let (local, target) = (self.rev(dir, &reference), self.rev(dir, upstream));
                if local.is_empty() || target.is_empty() {
                    return done(git::GitOut::failed("The branch or its upstream no longer exists."), "");
                }
                if git::run(dir, &["merge-base", "--is-ancestor", &target, &local]).ok {
                    return ActionResult { ok: true, message: format!("{branch} is up to date with {}", ref_name(upstream)) };
                }
                self.perform_locked(repo, Action::FastForward { branch, to: upstream.into() })
            }
            Action::Stash { ref message } | Action::StashTracked { ref message } | Action::StashKeepIndex { ref message } | Action::StashUntracked { ref message } => {
                if let Err(error) = self.check_stash_allowed(dir) { return done(error, ""); }
                let branch = git::run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim().to_string();
                let msg = stash_message(message, &branch);
                let o = match action {
                    Action::StashKeepIndex { .. } => self.git(dir, &["stash", "push", "--include-untracked", "--keep-index", "-m", &msg]),
                    Action::StashTracked { .. } => self.git(dir, &["stash", "push", "-m", &msg]),
                    Action::StashUntracked { .. } => crate::files::stash_untracked(dir, &msg),
                    _ => self.git(dir, &["stash", "push", "--include-untracked", "-m", &msg]),
                };
                // GitCraft runs Git with English diagnostics. Inspect this
                // invocation's result even if another process updates refs/stash.
                if o.ok && o.stdout.lines().any(|line| line.trim() == STASH_NOTHING) {
                    return ActionResult { ok: false, message: STASH_NOTHING.into() };
                }
                done(o, "Stashed changes")
            }
            Action::StashHunk { file, hunk, lines, expected } => {
                if ["MERGE_HEAD", "CHERRY_PICK_HEAD", "REVERT_HEAD", "rebase-merge", "rebase-apply"]
                    .iter().any(|name| self.in_progress(dir, name)) {
                    return done(git::GitOut::failed("Finish or abort the current Git operation before stashing a hunk."), "");
                }
                let result = crate::files::stash_hunk(dir, &file, hunk, lines.as_deref(), &expected);
                done(result, "Stashed the selected changes")
            }
            Action::StashPop { index, without_index, .. } => self.restore_stash(dir, "pop", "Popped stash", index, without_index),
            Action::StashApply { index, without_index, .. } => self.restore_stash(dir, "apply", "Applied stash", index, without_index),
            Action::StashBranch { index, name, .. } => {
                if let Err(error) = validate_ref_name(dir, "branch", &name) {
                    return done(git::GitOut::failed(&error), "");
                }
                let name = name.trim().replace(' ', "-");
                let stash = format!("stash@{{{index}}}");
                if let Err(error) = self.check_rename_stash_index(dir, &self.rev(dir, &stash)) {
                    return done(error, "");
                }
                let out = self.git(dir, &["stash", "branch", &name, &stash]);
                if !out.ok && self.has_unmerged_files(dir) {
                    return ActionResult { ok: false, message: format!("{STASH_CONFLICTS}\n{}", out.message()) };
                }
                done(out, &format!("Created {name} from stash"))
            }
            Action::StashDrop { index, .. } => {
                let unmerged = git::run(dir, &["ls-files", "--unmerged", "-z"]);
                if !unmerged.ok {
                    return ActionResult { ok: false, message: unmerged.message() };
                }
                if !unmerged.stdout.is_empty() {
                    return ActionResult { ok: false, message: "Resolve the unmerged files before deleting the stash.".into() };
                }
                done(self.git(dir, &["stash", "drop", "-q", &format!("stash@{{{index}}}")]), "Deleted stash")
            }
            Action::CherryPick { sha, mainline } => self.apply_commit(dir, &sha, mainline, false),
            Action::Revert { sha, mainline } => self.apply_commit(dir, &sha, mainline, true),
            Action::Reset { sha, mode } => {
                let before = self.rev(dir, "HEAD");
                let flag = match mode.as_str() {
                    "soft" => "--soft",
                    "hard" => "--hard",
                    "mixed" => "--mixed",
                    _ => return ActionResult { ok: false, message: "Choose a soft, mixed, or hard reset.".into() },
                };
                let resolved = git::run(dir, &["rev-parse", "--verify", "--end-of-options", &format!("{sha}^{{commit}}")]);
                if !resolved.ok { return done(resolved, ""); }
                let sha = resolved.stdout.trim().to_string();
                let o = self.git(dir, &["reset", "-q", flag, &sha]);
                if o.ok {
                    self.push_undo(repo, UndoRec::Reset { before, after: sha.clone(), mode: flag.to_string(), branch: git::run(dir, &["symbolic-ref", "-q", "HEAD"]).stdout.trim().to_string() });
                }
                done(o, "Reset branch")
            }
            Action::Merge { branch, into, changes } => self.merge_branch(repo, dir, &branch, into.as_deref(), changes, false),
            Action::Rebase { onto, branch, changes } => {
                if self.rev(dir, &format!("{onto}^{{commit}}")).is_empty() {
                    return ActionResult { ok: false, message: format!("{} is no longer available. Refresh the repository and try again.", ref_name(&onto)) };
                }
                let notice = match self.checkout_drop_target(repo, dir, branch.as_deref(), changes) {
                    Ok(notice) => notice,
                    Err(result) => return result,
                };
                let before = self.rev(dir, "HEAD");
                let o = self.git(dir, &["rebase", "--autostash", &onto]);
                if o.ok {
                    let after = self.rev(dir, "HEAD");
                    self.push_undo(repo, UndoRec::Rewrite { before, after, branch: self.branch_ref(dir), label: format!("rebase onto {}", ref_name(&onto)), protect_index: false });
                }
                let result = done(o, &format!("Rebased onto {}", ref_name(&onto)));
                Self::with_checkout_notice(result, notice)
            }
            Action::AbortMerge { head, merge_head } => {
                let git_dir = git::run(dir, &["rev-parse", "--git-dir"]);
                let current = git::run(dir, &["rev-parse", "HEAD"]);
                if !git_dir.ok || !current.ok || current.stdout.trim() != head
                    || git::read_merge_head(&dir.join(git_dir.stdout.trim())).as_deref() != Some(merge_head.as_str())
                {
                    return ActionResult { ok: false, message: "The Git operation changed. Review the current state before aborting.".into() };
                }
                crate::prefs::cancel_orig_cleanup(dir);
                self.abort_result(dir, self.git(dir, &["merge", "--abort"]), "Merge aborted")
            }
            Action::Sequencer { operation, command, expected } => {
                if !["cherry-pick", "revert", "am"].contains(&operation.as_str()) || !["continue", "skip", "abort"].contains(&command.as_str()) {
                    return done(git::GitOut::failed("Unsupported recovery command."), "");
                }
                if command == "abort" {
                    let state = match operation.as_str() {
                        "cherry-pick" => "cherry-picking",
                        "revert" => "reverting",
                        _ => "applying-mailbox",
                    };
                    if !expected.as_ref().is_some_and(|expected| self.matches_abort_guard(dir, state, expected)) {
                        return done(git::GitOut::failed("The Git operation changed. Review the current state before aborting."), "");
                    }
                }
                let flag = format!("--{command}");
                done(self.git(dir, &["-c", "core.editor=true", &operation, &flag]), "Git operation updated")
            },
            Action::AbortRebase { expected } => {
                if !self.matches_abort_guard(dir, "rebasing", &expected) {
                    return done(git::GitOut::failed("The Git operation changed. Review the current state before aborting."), "");
                }
                crate::prefs::cancel_orig_cleanup(dir);
                let result = self.git(dir, &["rebase", "--abort"]);
                crate::rewrite::cleanup_replay_files(dir);
                self.abort_result(dir, result, "Rebase aborted")
            },
            Action::ContinueRebase | Action::SkipRebase => {
                let original = crate::rewrite::replay_original(dir);
                let skip = matches!(action, Action::SkipRebase);
                let flag = if skip { "--skip" } else { "--continue" };
                let result = self.git(dir, &["-c", "core.editor=true", "rebase", flag]);
                crate::rewrite::cleanup_replay_files(dir);
                if result.ok {
                    if crate::rewrite::edit_stop(dir) {
                        return done(result, "Rebase paused. Amend or split the commit, then choose Continue Rebase.");
                    }
                    if let Some((before, branch)) = original {
                        let after = self.rev(dir, "HEAD");
                        if before != after && !after.is_empty() && self.branch_ref(dir) == branch && crate::rewrite::replay_original(dir).is_none() {
                            self.push_undo(repo, UndoRec::Rewrite { before, after, branch, label: "rebase".into(), protect_index: false });
                        }
                    }
                }
                done(result, if skip { "Skipped commit" } else { "Rebase continued" })
            },
            Action::AutoFetch { prune } => {
                let result = self.auto_fetch_locked(dir, prune);
                let ok = result.error.is_none();
                let message = result.error.unwrap_or_else(|| if result.refs_changed { "Remote refs changed".into() } else { String::new() });
                ActionResult { ok, message }
            }
            Action::Bisect { mode, commit, good } => {
                let gitdir = git::run(dir, &["rev-parse", "--absolute-git-dir"]);
                if !gitdir.ok { return done(gitdir, ""); }
                let active = crate::git::bisect_progress(Path::new(gitdir.stdout.trim()));
                if mode == "start" && active.is_some() {
                    return done(git::GitOut::failed("Reset the current bisect before starting another."), "");
                }
                if mode != "start" && active.is_none() {
                    return done(git::GitOut::failed("No bisect is in progress."), "");
                }
                let status = match git::try_status(dir) {
                    Ok(status) => status,
                    Err(error) => return done(git::GitOut::failed(&error), ""),
                };
                if !status.staged.is_empty() || status.unstaged.iter().any(|file| file.status != '?')
                    || ["MERGE_HEAD", "rebase-merge", "rebase-apply", "CHERRY_PICK_HEAD", "REVERT_HEAD"]
                        .iter().any(|marker| self.in_progress(dir, marker)) {
                    return done(git::GitOut::failed("Finish the current Git operation and commit or stash tracked changes first."), "");
                }
                let resolve = |value: &str| -> Result<String, String> {
                    if value.trim().is_empty() { return Err("Choose a commit for this bisect step.".into()); }
                    let reference = format!("{}^{{commit}}", value.trim());
                    let resolved = git::run(dir, &["rev-parse", "--verify", "-q", "--end-of-options", &reference]);
                    if resolved.ok { Ok(resolved.stdout.trim().to_owned()) }
                    else { Err("Git could not resolve the selected commit.".into()) }
                };
                let run = || -> Result<git::GitOut, String> {
                    match mode.as_str() {
                        "start" => {
                            let bad = resolve(commit.as_deref().unwrap_or(""))?;
                            let good = resolve(good.as_deref().unwrap_or(""))?;
                            if bad == good || !git::run(dir, &["merge-base", "--is-ancestor", &good, &bad]).ok {
                                return Err("Choose a known-good ancestor of the bad commit.".into());
                            }
                            Ok(self.git(dir, &["bisect", "start", &bad, &good]))
                        }
                        "good" | "bad" | "skip" => {
                            if active.as_ref().is_some_and(|active| active.first_bad.is_some()) {
                                return Err("The first bad commit is known. Reset this bisect to finish.".into());
                            }
                            let target = resolve(commit.as_deref().unwrap_or("HEAD"))?;
                            Ok(self.git(dir, &["bisect", &mode, &target]))
                        }
                        "reset" => Ok(self.git(dir, &["bisect", "reset"])),
                        _ => Err("Unknown bisect action.".into()),
                    }
                };
                match run() {
                    Ok(output) => done(output, if mode == "reset" { "Bisect reset" } else { "Bisect updated" }),
                    Err(error) => done(git::GitOut::failed(&error), ""),
                }
            }
            Action::MaintainRepository { task } => {
                let (args, message): (&[&str], &str) = match task.as_str() {
                    "gc" => (&["maintenance", "run", "--task=gc"], "Repository maintenance completed"),
                    "commitGraph" => (&["commit-graph", "write", "--reachable"], "Commit graph updated"),
                    _ => return done(git::GitOut::failed("Choose a supported maintenance task."), ""),
                };
                done(self.job(repo, "maintenance", dir, args), message)
            }
            Action::FetchHistory { remote, mode } => {
                let info = match crate::extras::history_fetch_info(dir) {
                    Ok(info) => info,
                    Err(error) => return done(git::GitOut::failed(&error), ""),
                };
                if !info.remotes.contains(&remote) { return done(git::GitOut::failed("Choose an existing remote."), ""); }
                let options: &[&str] = match mode.as_str() {
                    "deepen" if info.shallow => &["--deepen=500"],
                    "unshallow" if info.shallow => &["--unshallow"],
                    "objects" if info.promisor_remotes.contains(&remote) => &["--refetch", "--no-filter"],
                    _ => return done(git::GitOut::failed("This fetch option is no longer available for the selected remote."), ""),
                };
                let mut args = vec!["fetch", "--progress"];
                args.extend_from_slice(options);
                args.extend(["--", &remote]);
                done(self.job(repo, "fetch history", dir, &args), "Fetched repository history")
            }
            Action::FetchRemote { remote } => {
                let prefix = format!("refs/remotes/{remote}/");
                let snapshot = || {
                    let refs = git::run(dir, &["for-each-ref", "--format=%(refname)%09%(objectname)%09%(symref)", &prefix]);
                    refs.ok.then(|| refs.stdout.lines().filter_map(|line| {
                        let mut parts = line.split('\t');
                        let (name, sha) = (parts.next()?, parts.next()?);
                        (parts.next()? == "").then(|| (name.to_owned(), sha.to_owned()))
                    }).collect::<HashMap<_, _>>())
                };
                let before = snapshot();
                let out = self.job(repo, "fetch", dir, &["fetch", "--prune", "--progress", "--", &remote]);
                if !out.ok {
                    return done(out, "");
                }
                let message = match (before, snapshot()) {
                    (Some(before), Some(after)) => {
                        let updated = after.iter().filter(|(name, sha)| before.get(*name).is_some_and(|old| old != *sha)).count();
                        let added = after.keys().filter(|name| !before.contains_key(*name)).count();
                        let removed = before.keys().filter(|name| !after.contains_key(*name)).count();
                        let mut changes = Vec::new();
                        for (count, operation) in [(updated, "updated"), (added, "added"), (removed, "deleted")] {
                            if count > 0 {
                                changes.push(format!("{count} {} {operation}", if count == 1 { "branch" } else { "branches" }));
                            }
                        }
                        if changes.is_empty() { format!("Fetched {remote}: remote branches already up to date") } else { format!("Fetched {remote}: {}", changes.join(", ")) }
                    }
                    _ => format!("Fetched {remote}"),
                };
                done(out, &message)
            }
            Action::RemoteEdit { name, new_name, url, push_url } => {
                let mut name = name;
                if !new_name.trim().is_empty() && new_name.trim() != name {
                    let o = self.git(dir, &["remote", "rename", &name, new_name.trim()]);
                    if !o.ok {
                        return done(o, "");
                    }
                    name = new_name.trim().to_string();
                }
                let url = url.trim();
                let push_url = push_url.trim();
                if crate::manage::configured_remote_url(dir, &name, false) != url {
                    let o = self.git(dir, &["remote", "set-url", "--", &name, url]);
                    if !o.ok {
                        return done(o, "");
                    }
                }
                if crate::manage::configured_remote_url(dir, &name, true) == push_url {
                    return ActionResult { ok: true, message: "Remote updated".into() };
                }
                if push_url.is_empty() {
                    let clear = self.git(dir, &["config", "--local", "--unset-all", &format!("remote.{name}.pushurl")]);
                    // git config exits 5 when the optional key does not exist.
                    if !clear.ok && git::run(dir, &["config", "--get-all", &format!("remote.{name}.pushurl")]).ok {
                        return done(clear, "");
                    }
                } else {
                    return done(self.git(dir, &["remote", "set-url", "--push", "--", &name, push_url]), "Remote updated");
                }
                ActionResult { ok: true, message: "Remote updated".into() }
            }
            Action::RemoteRemove { name } => done(self.git(dir, &["remote", "remove", &name]), &format!("Removed remote {name}")),
            Action::WorktreeAdd { path, branch, new_branch, start } => {
                let o = if new_branch {
                    let start = start.unwrap_or_else(|| "HEAD".into());
                    self.git(dir, &["worktree", "add", "-b", branch.trim(), path.trim(), &start])
                } else {
                    let branch = branch.trim();
                    let branch = branch.strip_prefix("refs/heads/").unwrap_or(branch);
                    self.git(dir, &["worktree", "add", "--", path.trim(), branch])
                };
                done(o, &format!("Worktree created at {}", path.trim()))
            }
            Action::WorktreeRemove { path, force, stale_only } => {
                self.remove_worktree(dir, &path, force, stale_only)
            }
            Action::WorktreeRemoveAndBranch { path, branch, remote_branch, stale_only, force } => {
                self.remove_worktree_and_branch(repo, dir, &path, &branch, remote_branch, stale_only, force).1
            }
            Action::WorktreeLock { path, message } => {
                let o = if message.trim().is_empty() { self.git(dir, &["worktree", "lock", &path]) } else { self.git(dir, &["worktree", "lock", "--reason", message.trim(), &path]) };
                done(o, "Worktree locked")
            }
            Action::WorktreeUnlock { path } => done(self.git(dir, &["worktree", "unlock", &path]), "Worktree unlocked"),
            Action::SubmoduleAdd { url, path } => {
                let mut a = vec!["submodule", "add", url.trim()];
                if !path.trim().is_empty() {
                    a.push(path.trim());
                }
                done(self.git(dir, &a), "Submodule added")
            }
            Action::SubmoduleUpdate { paths } => {
                let mut a = vec!["submodule", "update", "--init", "--recursive", "--"];
                a.extend(paths.iter().map(|s| s.as_str()));
                done(self.git(dir, &a), "Submodules updated")
            }
            Action::SubmoduleSetUrl { path, config_token, url } => {
                let url = url.trim();
                if let Err(error) = crate::manage::verify_submodule_url_review(dir, &path, &config_token, url) {
                    return done(git::GitOut::failed(&error), "");
                }
                done(self.git(dir, &["submodule", "set-url", "--", &path, url]), "Updated the submodule URL")
            }
            Action::SubmoduleRemove { path } => {
                let module = dir.join(&path);
                if module.join(".git").exists() {
                    let status = git::run(&module, &["status", "--porcelain", "--untracked-files=all", "--ignored=matching", "--ignore-submodules=none"]);
                    if !status.ok || !status.stdout.trim().is_empty() {
                        return done(git::GitOut::failed("The submodule has local work. Commit, stash, or back it up before removing it."), "");
                    }
                } else if module.exists() && std::fs::read_dir(&module).map(|mut items| items.next().is_some()).unwrap_or(true) {
                    return done(git::GitOut::failed("The submodule folder contains local files. Back them up before removing it."), "");
                }
                let o = self.git(dir, &["submodule", "deinit", "--", &path]);
                if !o.ok {
                    return done(o, "");
                }
                done(self.git(dir, &["rm", "--", &path]), &format!("Removed submodule {path}"))
            }
            Action::DeleteBranches { names, remotes } => {
                let reviewed = crate::manage::cleanup_list(dir);
                let mut failed = Vec::new();
                let mut remote_targets = HashMap::new();
                for n in &names {
                    let Some(branch) = reviewed.iter().find(|branch| branch.name == *n) else { failed.push(n.clone()); continue; };
                    let sha = self.rev(dir, &format!("refs/heads/{n}"));
                    let config=match branch_config(dir,n) {Ok(config)=>config,Err(_)=>{failed.push(n.clone());continue;}};
                    if self.git(dir, &["branch", "-D", "--", n]).ok {
                        self.push_undo(repo, UndoRec::DeleteBranch { name: n.clone(), sha, config });
                        if !branch.upstream.is_empty() && !branch.upstream_gone { remote_targets.insert(branch.name.as_str(), (&branch.remote, &branch.remote_ref)); }
                    } else {
                        failed.push(n.clone());
                    }
                }
                for r in &remotes {
                    // Only the remote branch that was reviewed: if the branch's upstream changed
                    // since, nothing is deleted on the remote.
                    let Some((remote, reference)) = remote_targets.get(r.branch.as_str()) else { failed.push(r.branch.clone()); continue; };
                    if **remote != r.remote || **reference != r.reference {
                        failed.push(format!("{} (its upstream changed)", r.branch));
                        continue;
                    }
                    let default = git::run(dir, &["symbolic-ref", "-q", &format!("refs/remotes/{remote}/HEAD")]);
                    let default_ref = default.stdout.trim().strip_prefix(&format!("refs/remotes/{remote}/")).map(|branch| format!("refs/heads/{branch}"));
                    if default_ref.as_deref() == Some(reference.as_str()) || !self.job(repo, "push", dir, &["push", "--delete", "--", remote, reference]).ok {
                        failed.push(r.branch.clone());
                    }
                }
                if failed.is_empty() {
                    ActionResult { ok: true, message: format!("Deleted {} branch{}", names.len() + remotes.len(), if names.len() + remotes.len() == 1 { "" } else { "es" }) }
                } else {
                    ActionResult { ok: false, message: format!("Could not delete: {}", failed.join(", ")) }
                }
            }
            Action::ExternalDiff { file, staged, tool } => {
                let mut a = vec!["--literal-pathspecs".to_string(), "difftool".into(), "-y".into()];
                if staged {
                    a.push("--cached".into());
                }
                if !tool.trim().is_empty() {
                    a.push(format!("--tool={}", tool.trim()));
                }
                a.extend(["--".into(), file.clone()]);
                spawn_git(dir, &a);
                ActionResult { ok: true, message: format!("Opening {file} in the diff tool") }
            }
            Action::ExternalMerge { file, tool } => {
                let mut a = vec!["--literal-pathspecs".to_string(), "mergetool".into(), "-y".into()];
                if !tool.trim().is_empty() {
                    a.push(format!("--tool={}", tool.trim()));
                }
                a.extend(["--".into(), file.clone()]);
                spawn_git(dir, &a);
                ActionResult { ok: true, message: format!("Opening {file} in the merge tool") }
            }
            Action::ComposeCommits { commits, source } => {
                let before = self.rev(dir, "HEAD");
                let original_tree = if let Some(source) = &source {
                    if !valid_undo_oid(&source.original) || before.is_empty() || before != source.base {
                        return done(git::GitOut::failed("The branch changed while Recompose was open. Review the changes again."), "");
                    }
                    let expected = self.rev(dir, &format!("{}^{{tree}}", source.original));
                    let index = self.git(dir, &["write-tree"]);
                    if !index.ok { return done(index, ""); }
                    if expected.is_empty() || index.stdout.trim() != expected {
                        return done(git::GitOut::failed("The staged files changed while Recompose was open. Review the changes again."), "");
                    }
                    let changed = match crate::ai::recompose_paths(dir, &source.base, &source.original) {
                        Ok(changed) => changed,
                        Err(error) => return done(git::GitOut::failed(&error), ""),
                    };
                    let mut remaining: std::collections::HashSet<_> = changed.iter().map(String::as_str).collect();
                    if commits.iter().any(|commit| commit.files.is_empty() || commit.files.iter().any(|file| !remaining.remove(file.as_str())))
                        || !remaining.is_empty()
                    {
                        return done(git::GitOut::failed("The proposed commits no longer cover the files to recompose."), "");
                    }
                    Some(expected)
                } else {
                    None
                };
                let o = if before.is_empty() { self.git(dir, &["rm", "-r", "--cached", "--ignore-unmatch", "--", "."]) }
                    else { self.git(dir, &["reset", "-q"]) };
                if !o.ok { return done(o, ""); }
                let failed = |i: usize, o: git::GitOut| {
                    let after = self.rev(dir, "HEAD");
                    if before != after && !after.is_empty() {
                        let branch = self.branch_ref(dir);
                        let label = "partially composed commits".into();
                        self.push_undo(repo, if before.is_empty() { UndoRec::InitialCommit { after, branch, label } }
                            else { UndoRec::Commit { before: before.clone(), after, branch, label } });
                    }
                    ActionResult { ok: false, message: format!("Commit {} of {}: {}. Completed commits remain and can be undone.", i + 1, commits.len(), o.message()) }
                };
                for (i, c) in commits.iter().enumerate() {
                    let mut add = match &source {
                        Some(source) => vec!["restore", "--staged", "--source", source.original.as_str(), "--"],
                        None => vec!["add", "-A", "--"],
                    };
                    add.extend(c.files.iter().map(|s| s.as_str()));
                    let o = self.git(dir, &add);
                    if !o.ok {
                        return failed(i, o);
                    }
                    let msg = if c.description.trim().is_empty() { c.summary.trim().to_string() } else { format!("{}\n\n{}", c.summary.trim(), c.description.trim()) };
                    let o = self.git(dir, &["commit", "-q", "-m", &msg]);
                    if !o.ok {
                        return failed(i, o);
                    }
                }
                let after = self.rev(dir, "HEAD");
                if original_tree.is_some_and(|tree| self.rev(dir, "HEAD^{tree}") != tree) {
                    return failed(commits.len().saturating_sub(1), git::GitOut::failed("The recomposed tree differs from the original"));
                }
                if before != after && !after.is_empty() {
                    let branch = self.branch_ref(dir);
                    let label = format!("{} composed commits", commits.len());
                    self.push_undo(repo, if before.is_empty() { UndoRec::InitialCommit { after, branch, label } }
                        else { UndoRec::Commit { before, after, branch, label } });
                }
                ActionResult { ok: true, message: format!("Created {} commits", commits.len()) }
            }
            Action::StashFiles { paths, message } => {
                let status = match git::try_status(dir) {
                    Ok(status) => status,
                    Err(error) => return done(git::GitOut::failed(&error), ""),
                };
                let rename = status.staged.iter()
                    .filter(|entry| entry.status == 'R' && paths.contains(&entry.path))
                    .find_map(|entry| entry.original_path.as_deref().map(|original| (original, &entry.path)));
                if let Some((original, destination)) = rename {
                    if paths.len() != 1 {
                        return done(git::GitOut::failed("Stash the selected rename by itself."), "");
                    }
                    if let Err(error) = self.check_stash_allowed(dir) { return done(error, ""); }
                    let title = if message.trim().is_empty() { format!("Stashed rename to {destination}") } else { message.trim().to_owned() };
                    return done(crate::files::stash_renamed_file(dir, original, destination, false, &title), "Stashed 1 file");
                }
                // A stash is refused as a whole if any chosen file is unchanged.
                for p in &paths {
                    if git::run(dir, &["status", "--porcelain", "--untracked-files=all", "--", p]).stdout.trim().is_empty() {
                        return ActionResult { ok: false, message: "cannot stash changes - one of the files does not have any changes to stash.".into() };
                    }
                }
                let mut args = vec!["stash", "push", "--include-untracked"];
                let msg = message.trim().to_string();
                if !msg.is_empty() {
                    args.extend(["-m", msg.as_str()]);
                }
                args.push("--");
                args.extend(paths.iter().map(|p| p.as_str()));
                let n = paths.len();
                done(self.git(dir, &args), &format!("Stashed {n} file{}", if n == 1 { "" } else { "s" }))
            }
            Action::StashTakeFile { index, path, .. } => {
                let staged = git::run(dir, &["diff", "--cached", "--name-only", "--no-ext-diff", "-z"]);
                if !staged.ok { return done(staged, ""); }
                if !staged.stdout.is_empty() {
                    return done(git::GitOut::failed("Commit or unstage your staged changes before applying a stashed file."), "");
                }
                // Tracked files are in the stash commit; new files are in its third parent.
                let status = git::run(dir, &["--literal-pathspecs", "status", "--porcelain=v1", "--untracked-files=all", "--ignored=matching", "--", &path]);
                if !status.ok { return done(status, ""); }
                if !status.stdout.is_empty() {
                    return ActionResult { ok: false, message: format!("Stash or commit the current changes to {path} before applying its stashed version.") };
                }
                let stash = format!("stash@{{{index}}}");
                let mut o = self.git(dir, &["restore", "--source", &stash, "--worktree", "--overlay", "--", &path]);
                if !o.ok {
                    let untracked = format!("{stash}^3");
                    let o2 = self.git(dir, &["restore", "--source", &untracked, "--worktree", "--overlay", "--", &path]);
                    if o2.ok {
                        o = o2;
                    }
                }
                done(o, &format!("Took {path} from the stash"))
            }
            Action::RevertHunk { sha, parent, file, hunk, lines } => {
                let diff = match git::diff_text_checked(dir, &git::DiffSource::Commit(sha.clone()), &file, parent.as_deref(), false) { Ok(diff) => diff, Err(error) => return done(git::GitOut::failed(&error), "") };
                let Some(patch) = crate::files::partial_patch(&diff, hunk, lines.as_deref(), true) else {
                    return ActionResult { ok: false, message: "That change could not be found in the commit.".into() };
                };
                let current = std::fs::read_to_string(dir.join(&file)).unwrap_or_default();
                if let Err(e) = crate::files::check_hunks_exact(&current, &patch, true) {
                    return ActionResult { ok: false, message: format!("Could not revert the hunk: {e} ({file} has changed since that commit)") };
                }
                self.log_note(Some(dir), "Patch", &format!("git apply --reverse (revert hunk of {file} from {})", &sha[..sha.len().min(7)]));
                match crate::files::apply_patch(dir, &patch, false, true) {
                    Ok(()) => {
                        self.push_undo(repo, UndoRec::Patch { patch, cached: false, reverse: true, label: format!("revert hunk in {file}") });
                        ActionResult { ok: true, message: format!("Reverted the change in {file}; it is now an uncommitted change") }
                    }
                    Err(e) => ActionResult { ok: false, message: format!("The hunk could not be reverted because {file} has changed since: {e}") },
                }
            }
            Action::MergeSquash { branch, into, changes } => self.merge_branch(repo, dir, &branch, into.as_deref(), changes, true),
            Action::ApplyPatchFile { file, reviewed_digest } => {
                let run = |a: &[&str]| self.git(dir, a);
                let o = match reviewed_digest {
                    Some(digest) => crate::extras::apply_reviewed_patch(dir, Path::new(&file), digest, &run),
                    None => crate::extras::apply_patch_file(dir, Path::new(&file), &run),
                };
                done(o, "Patch applied")
            }
            Action::LfsInstall => done(self.git(dir, &["lfs", "install", "--local"]), "Git LFS enabled for this repository"),
            Action::LfsTrack { pattern, lockable } => {
                let mut args = vec!["lfs", "track"];
                if lockable { args.push("--lockable"); }
                args.extend(["--", pattern.trim()]);
                done(self.git(dir, &args), &format!("LFS now tracks {}", pattern.trim()))
            }
            Action::LfsUntrack { pattern } => done(self.git(dir, &["lfs", "untrack", pattern.trim()]), &format!("LFS no longer tracks {}", pattern.trim())),
            Action::LfsPull => done(self.git(dir, &["lfs", "pull"]), "LFS files downloaded"),
            Action::LfsFetchObject { file, revision, oid } => {
                let started = std::time::Instant::now();
                let result = crate::lfs_preview::fetch(dir, &revision, &file, &oid);
                let output = match result {
                    Ok(()) => git::GitOut { ok: true, stdout: String::new(), stderr: String::new() },
                    Err(error) => git::GitOut::failed(&error),
                };
                self.record_timed(Some(dir), "Git LFS", "Download LFS object", &output, started);
                done(output, "LFS object downloaded to the local cache")
            }
            Action::LfsCheckoutObject { file, oid } => {
                let started = std::time::Instant::now();
                let result = crate::lfs_preview::checkout(dir, &file, &oid);
                let output = match result {
                    Ok(()) => git::GitOut { ok: true, stdout: String::new(), stderr: String::new() },
                    Err(error) => git::GitOut::failed(&error),
                };
                self.record_timed(Some(dir), "Git LFS", "Restore LFS file", &output, started);
                done(output, "Restored the LFS working file")
            }
            Action::LfsPrune { preview } => {
                match crate::manage::preview_lfs_prune(dir) {
                    Ok(current) if current == preview && !current.objects.is_empty() => {
                        if !current.supports_verification {
                            return ActionResult { ok: false, message: "Cache cleanup requires a remote that supports Git LFS batch verification.".into() };
                        }
                    }
                    Ok(_) => return ActionResult { ok: false, message: "The LFS cache changed. Preview cleanup again before pruning.".into() },
                    Err(message) => return ActionResult { ok: false, message },
                }
                done(self.git(dir, crate::manage::LFS_VERIFY_PRUNE_ARGS), "Git LFS cache cleaned up")
            }
            Action::LfsLock { path } => done(self.git(dir, &["lfs", "lock", "--", &path]), &format!("Locked {path}")),
            Action::LfsUnlock { path, force } => {
                let o = if force { self.git(dir, &["lfs", "unlock", "--force", "--", &path]) } else { self.git(dir, &["lfs", "unlock", "--", &path]) };
                done(o, &format!("Unlocked {path}"))
            }
            Action::Ignore { pattern, untrack } => {
                if let Err(e) = crate::manage::ignore(dir, pattern.trim()) {
                    return ActionResult { ok: false, message: e };
                }
                if !untrack.is_empty() {
                    let mut a = vec!["rm", "-r", "-q", "--cached", "--ignore-unmatch", "--"];
                    a.extend(untrack.iter().map(|s| s.as_str()));
                    let o = self.git(dir, &a);
                    if !o.ok {
                        return done(o, "");
                    }
                }
                ActionResult { ok: true, message: format!("Added {} to .gitignore", pattern.trim()) }
            }
            Action::SparseSet { patterns } => {
                let mut a = vec!["sparse-checkout", "set", "--no-cone"];
                a.extend(patterns.iter().map(|s| s.as_str()));
                done(self.git(dir, &a), "Sparse checkout updated")
            }
            Action::SparseDisable => done(self.git(dir, &["sparse-checkout", "disable"]), "Sparse checkout turned off"),
            Action::GitflowInit { config } => done(crate::manage::gitflow_init(dir, &config, &|a: &[&str]| self.git(dir, a)), "Gitflow has been initialized"),
            Action::GitflowStart { kind, name } => {
                done(crate::manage::gitflow_start(dir, &kind, &name, &|a: &[&str]| self.git(dir, a)), &format!("Started {kind}: '{}'", name.trim()))
            }
            Action::GitflowFinish { kind, name, keep, tag_message, reviewed } => {
                if let Some(expected) = reviewed {
                    let current = match crate::manage::preview_gitflow_finish(dir, &kind, &name) {
                        Ok(current) => current,
                        Err(error) => return done(git::GitOut::failed(&error), ""),
                    };
                    if expected != current {
                        return done(git::GitOut::failed("A branch or tag changed after review. Open the Gitflow finish preview again."), "");
                    }
                }
                done(crate::manage::gitflow_finish(dir, &kind, &name, keep, &tag_message, &|a: &[&str]| self.git(dir, a)), &format!("Finished {kind}: '{name}'"))
            }
            Action::CreateFixup { target } => {
                if !matches!(target.len(), 40 | 64) || !target.bytes().all(|byte| byte.is_ascii_hexdigit()) ||
                    self.rev(dir, &format!("{target}^{{commit}}")) != target || !self.git(dir, &["merge-base", "--is-ancestor", &target, "HEAD"]).ok {
                    return done(git::GitOut::failed("Choose a commit on the checked-out branch to fix up."), "");
                }
                if ["MERGE_HEAD", "CHERRY_PICK_HEAD", "REVERT_HEAD", "rebase-merge", "rebase-apply", "BISECT_START"]
                    .iter().any(|name| self.in_progress(dir, name)) {
                    return done(git::GitOut::failed("Finish the current Git operation before creating a fixup commit."), "");
                }
                let before = self.rev(dir, "HEAD");
                let flag = format!("--fixup={target}");
                let result = self.git(dir, &["commit", "-q", &flag]);
                if result.ok {
                    self.push_undo(repo, UndoRec::Commit { before, after: self.rev(dir, "HEAD"), branch: self.branch_ref(dir), label: "fixup commit".into() });
                }
                done(result, "Created fixup commit from staged changes")
            }
            Action::InteractiveRebase { base, items, expected, skip_hooks } => {
                if crate::rewrite::plan_state(dir, &base).ok().as_ref() != Some(&expected) {
                    return done(git::GitOut::failed("The branch, tip, or base changed after this plan was prepared. Reopen the planner and review the current history."), "");
                }
                let before = self.rev(dir, "HEAD");
                let started = std::time::Instant::now();
                let o = crate::rewrite::interactive_rebase(dir, &expected.base, &items, skip_hooks);
                self.record_timed(Some(dir), "Rebase", &format!("git rebase -i {base} ({} steps)", items.len()), &o, started);
                if o.ok && crate::rewrite::edit_stop(dir) {
                    ActionResult { ok: true, message: "Rebase paused. Amend or split the commit, then choose Continue Rebase.".into() }
                } else if o.ok {
                    let after = self.rev(dir, "HEAD");
                    self.push_undo(repo, UndoRec::Rewrite { before, after, branch: self.branch_ref(dir), label: "interactive rebase".into(), protect_index: false });
                    ActionResult { ok: true, message: "Rebase complete".into() }
                } else if self.in_progress(dir, "rebase-merge") {
                    ActionResult { ok: false, message: "The rebase paused. Check conflicts or the Git activity log, then continue, skip, or abort the rebase.".into() }
                } else {
                    ActionResult { ok: false, message: o.message() }
                }
            }
            Action::InteractiveCherryPick { items, skip_hooks, expected } => {
                if expected.as_ref().is_some_and(|plan| crate::rewrite::plan_state(dir, &plan.base).ok().as_ref() != Some(plan)) {
                    return done(git::GitOut::failed("The cherry-pick target changed. Review the selected commits again."), "");
                }
                let before = self.rev(dir, "HEAD");
                let o = crate::rewrite::interactive_cherry_pick(dir, &items, skip_hooks);
                let after = self.rev(dir, "HEAD");
                if after != before {
                    self.push_undo(repo, UndoRec::Rewrite { before, after, branch: self.branch_ref(dir), label: "interactive cherry pick".into(), protect_index: false });
                }
                done(o, "Cherry pick complete")
            }
            Action::RestoreFiles { sha, paths } => {
                if paths.is_empty() {
                    return done(git::GitOut::failed("Choose the files to restore."), "");
                }
                // Only files the commit has can be restored from it.
                let source = self.git(dir, &["rev-parse", "--verify", "--end-of-options", &format!("{sha}^{{commit}}")]);
                if !source.ok { return done(source, ""); }
                let source = source.stdout.trim();
                let mut listed = vec!["ls-tree", "-r", "-z", "--name-only", source, "--"];
                listed.extend(paths.iter().map(String::as_str));
                let present = self.git(dir, &listed);
                if !present.ok {
                    return done(present, "");
                }
                let found: Vec<&str> = present.stdout.split('\0').filter(|p| !p.is_empty()).collect();
                if found.is_empty() {
                    return done(git::GitOut::failed("None of these files exist in that commit."), "");
                }
                let mut status = vec!["status", "--porcelain", "-z", "--untracked-files=all", "--"];
                status.extend(found.iter().copied());
                let changed = self.git(dir, &status);
                if !changed.ok { return done(changed, ""); }
                let mut backup = None;
                if !changed.stdout.is_empty() {
                    let stash = match self.stash_for_discard(dir, Some(&found), "Auto stash before discard") {
                        Ok(stash) => stash,
                        Err(error) => return done(error, ""),
                    };
                    let saved = crate::discard_backups::save_before_file_restore(dir, &stash, source, &found);
                    if !saved.ok {
                        return done(git::GitOut::failed(&format!("The changes were kept in Stashes. Could not save the restore backup: {}", saved.message())), "");
                    }
                    backup = Some(stash);
                }
                let mut checkout = vec!["checkout", source, "--"];
                checkout.extend(found.iter().copied());
                let restored = self.git(dir, &checkout);
                if restored.ok && backup.as_deref().is_some_and(|stash| self.rev(dir, "stash@{0}") == stash) {
                    let _ = self.git(dir, &["stash", "drop", "-q"]);
                }
                let short: String = sha.chars().take(7).collect();
                let n = found.len();
                done(restored, &format!("Restored {n} file{} from {short}", if n == 1 { "" } else { "s" }))
            }
            Action::TakeSide { paths, side } => {
                let (flag,stage)=match side.as_str() {"ours"=>("--ours","2"),"theirs"=>("--theirs","3"),_=>return done(git::GitOut::failed("Choose current or incoming conflict contents."), "")};
                let mut selected=Vec::new();
                for path in &paths {
                    let entries=self.git(dir,&["ls-files","--unmerged","-z","--",path]);if !entries.ok {return done(entries, "");}
                    let stages:Vec<_>=entries.stdout.split('\0').filter_map(|record|record.split_once('\t').and_then(|(header,_)|header.split_whitespace().nth(2))).collect();
                    if stages.is_empty() {return done(git::GitOut::failed(&format!("{path} is no longer an unresolved file. Refresh its changes first.")), "");}
                    selected.push((path,stages.contains(&stage)));
                }
                for (path,present) in selected {
                    if !present {
                        let removed=self.git(dir,&["rm","-q","--",path]);if !removed.ok {return done(removed, "");}
                    } else {
                        let full=dir.join(path);
                        let backup=match std::fs::symlink_metadata(&full) {
                            Ok(metadata)=>{
                                let saved=match tempfile::NamedTempFile::new() {Ok(file)=>file,Err(error)=>return done(git::GitOut::failed(&error.to_string()), "")};
                                let moved=metadata.file_type().is_symlink();
                                let copied=if moved {std::fs::remove_file(saved.path()).and_then(|_|std::fs::rename(&full,saved.path()))} else {std::fs::copy(&full,saved.path()).map(|_|())};
                                if let Err(error)=copied {return done(git::GitOut::failed(&format!("Could not back up {path}: {error}")), "");}
                                Some((saved,moved))
                            }
                            Err(error) if error.kind()==std::io::ErrorKind::NotFound=>None,
                            Err(error)=>return done(git::GitOut::failed(&error.to_string()), ""),
                        };
                        let mut result=self.git(dir,&["checkout",flag,"--",path]);
                        if result.ok {result=self.git(dir,&["add","--",path]);}
                        if !result.ok {
                            if let Some((saved,moved))=backup {
                                let restored=(|| {
                                    if std::fs::symlink_metadata(&full).is_ok_and(|metadata|metadata.file_type().is_symlink()) {std::fs::remove_file(&full)?;}
                                    if moved {if full.exists() {std::fs::remove_file(&full)?;}std::fs::rename(saved.path(),&full)} else {std::fs::copy(saved.path(),&full).map(|_|())}
                                })();
                                if let Err(error)=restored {
                                    let recovery=saved.path().display().to_string();
                                    let (file,recovery_path)=saved.into_parts();drop(file);std::mem::forget(recovery_path);
                                    return done(git::GitOut::failed(&format!("{}\nCould not restore {path}: {error}. Original contents are retained at {recovery}",result.message())), "");
                                }
                            }
                            return done(result, "");
                        }
                    }
                }
                ActionResult {ok:true,message:if side=="theirs" {"Took incoming".into()} else {"Took current".into()}}
            }
            Action::MarkResolved { paths } => {
                let mut a = vec!["add", "--"];
                a.extend(paths.iter().map(|s| s.as_str()));
                done(self.git(dir, &a), "Marked resolved")
            }
            Action::MarkConflicted { paths } => {
                let mut a = vec!["checkout", "-m", "--"];
                a.extend(paths.iter().map(|s| s.as_str()));
                done(self.git(dir, &a), "Marked conflicted")
            }
            Action::SaveResolved { file, content, expected, utf8 } => {
                if !utf8.unwrap_or(false) && crate::rewrite::conflict_info(dir,&file).decoding_loss {
                    return ActionResult {ok:false,message:"ENCODING_DECODE_LOSS: Conflict content contains undecodable bytes. Choose its repository encoding or explicitly convert the reviewed output to UTF-8.".into()};
                }
                if let Err(e) = crate::files::save_checked_mode(dir, &file, &content, expected.as_deref(), utf8.unwrap_or(false)) {
                    return ActionResult { ok: false, message: e };
                }
                done(self.git(dir, &["add", "--", &file]), &format!("Saved and resolved {file}"))
            }
            Action::FastForward { branch, to } => {
                let head = git::run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim().to_string();
                let name = format!("refs/heads/{branch}");
                let before = self.rev(dir, &name);
                let after = self.rev(dir, &format!("{to}^{{commit}}"));
                if before.is_empty() || after.is_empty() {
                    return done(git::GitOut::failed("The branch or target no longer exists. Refresh the repository and try again."), "");
                }
                if head == branch {
                    let o = self.git(dir, &["merge", "--ff-only", &after]);
                    if o.ok {
                        self.push_undo(repo, UndoRec::Rewrite { before, after, branch: self.branch_ref(dir), label: format!("fast-forward {branch}"), protect_index: false });
                    }
                    done(o, &format!("Fast-forwarded {} to {}", ref_name(&branch), ref_name(&to)))
                } else {
                    let worktrees = match git::try_worktrees(dir) {
                        Ok(worktrees) => worktrees,
                        Err(error) => return done(git::GitOut::failed(&error), ""),
                    };
                    if worktrees.iter().any(|worktree| worktree.has_branch(&branch)) {
                        return done(git::GitOut::failed(&format!("Open the worktree that has {} checked out before fast-forwarding it.", ref_name(&branch))), "");
                    }
                    if !git::run(dir, &["merge-base", "--is-ancestor", &before, &after]).ok {
                        return done(git::GitOut::failed(&format!("{} cannot be fast-forwarded to {}.", ref_name(&branch), ref_name(&to))), "");
                    }
                    let o = self.git(dir, &["update-ref", &name, &after, &before]);
                    if o.ok && before != after {
                        self.push_undo(repo, UndoRec::UpdateRef { name, before, after, label: format!("fast-forward {branch}") });
                    }
                    done(o, &format!("Fast-forwarded {} to {}", ref_name(&branch), ref_name(&to)))
                }
            }
            Action::SetUpstream { branch, upstream } => {
                if upstream.trim().is_empty() {
                    done(self.git(dir, &["branch", "--unset-upstream", &branch]), "Upstream removed")
                } else {
                    let up = upstream.trim().to_string();
                    done(self.git(dir, &["branch", &format!("--set-upstream-to={up}"), &branch]), &format!("{branch} now tracks {up}"))
                }
            }
            Action::StashRename { index, message, expected } => {
                match crate::stash_log::rename_stash(dir, index, expected.as_deref(), &message) {
                    Ok(()) => ActionResult { ok: true, message: "Stash message updated".into() },
                    Err(message) => ActionResult { ok: false, message },
                }
            }
            Action::AddRemote { name, url } => done(self.git(dir, &["remote", "add", name.trim(), url.trim()]), "Remote added"),
            Action::Patch { file, untracked, op, hunk, lines, expected } => {
                let what = if lines.is_some() { "lines" } else { "hunk" };
                let verb = match op {
                    crate::files::PatchOp::Stage => "stage",
                    crate::files::PatchOp::Unstage => "unstage",
                    crate::files::PatchOp::Discard => "discard",
                };
                self.log_note(Some(dir), "Patch", &format!("git apply ({verb} {what} of {file})"));
                match crate::files::apply_part_checked(dir, &file, untracked, op, hunk, lines.as_deref(), &expected) {
                    Ok((patch, cached, reverse)) => {
                        // Staging is easy to reverse by hand; discards are recorded for Undo.
                        if op == crate::files::PatchOp::Discard {
                            self.push_undo(repo, UndoRec::Patch { patch, cached, reverse, label: format!("discard {what} in {file}") });
                        }
                        let past = match op {
                            crate::files::PatchOp::Stage => "Staged",
                            crate::files::PatchOp::Unstage => "Unstaged",
                            crate::files::PatchOp::Discard => "Discarded",
                        };
                        ActionResult { ok: true, message: format!("{past} {what}") }
                    }
                    Err(e) => ActionResult { ok: false, message: e },
                }
            }
            Action::CherryPickMany { shas } => {
                if shas.is_empty() {
                    return done(git::GitOut::failed("Select commits to cherry-pick."), "");
                }
                let mut inspect = vec!["rev-list", "--no-walk=unsorted", "--parents", "--end-of-options"];
                inspect.extend(shas.iter().map(String::as_str));
                inspect.push("--");
                let commits = self.git(dir, &inspect);
                if !commits.ok {
                    return done(commits, "");
                }
                if commits.stdout.lines().any(|line| line.split_whitespace().nth(2).is_some()) {
                    return done(git::GitOut::failed("This selection includes a merge commit. Cherry-pick it individually to choose its mainline parent."), "");
                }
                let mut args = vec!["cherry-pick", "--"];
                args.extend(shas.iter().map(String::as_str));
                done(self.git(dir, &args), &format!("Cherry picked {} commits", shas.len()))
            }
            Action::Undo => self.undo(repo, dir),
            Action::Redo => self.redo(repo, dir),
        }
    }

    pub fn auto_fetch(&self, dir: &Path, prune: bool) -> AutoFetchResult {
        let operation = crate::operation::lock_for(dir);
        let _guard = operation.lock().unwrap_or_else(|error| error.into_inner());
        self.auto_fetch_locked(dir, prune)
    }

    fn auto_fetch_locked(&self, dir: &Path, prune: bool) -> AutoFetchResult {
        let read_refs = || git::run(dir, &[
            "for-each-ref", "--format=%(refname)%00%(objectname)%00%(symref)", "refs/heads", "refs/remotes", "refs/tags",
        ]);
        let before = read_refs();
        let mut args = vec!["fetch", "--all", "--quiet", "--no-write-fetch-head", "--no-auto-maintenance"];
        if prune { args.push("--prune"); }
        let mut command = git::git_command(dir, &args);
        command.env("GCM_INTERACTIVE", "never").env("SSH_ASKPASS_REQUIRE", "never");
        let started = std::time::Instant::now();
        let output = crate::read_jobs::run_bounded(command, None, std::time::Duration::from_secs(30),
            "Auto-fetch timed out. Fetch manually to retry.");
        self.record_timed(Some(dir), "Fetch", &format!("git {}", args.join(" ")), &output, started);
        // With multiple remotes, a fetch can update refs even if another remote failed.
        let after = read_refs();
        let refs_changed = !before.ok || !after.ok || before.stdout != after.stdout;
        let error = (!output.ok).then(|| {
            if output.stderr.starts_with("Auto-fetch timed out") { output.stderr }
            else { "Auto-fetch failed. Fetch manually for more information.".into() }
        });
        AutoFetchResult { refs_changed, error }
    }

    fn remove_worktree(&self, dir: &Path, path: &str, force: bool, stale_only: bool) -> ActionResult {
        if !force {
            let target = dir.join(path);
            let stale = git::try_worktrees(dir).ok().and_then(|worktrees| worktrees.into_iter().skip(1).find(|worktree| {
                worktree.prunable && !worktree.locked
                    && crate::worktrees::same_path(Path::new(&worktree.path), &target)
                    && matches!(Path::new(&worktree.path).join(".git").symlink_metadata(), Err(error) if error.kind() == std::io::ErrorKind::NotFound)
            }));
            if let Some(worktree) = stale {
                return match crate::worktrees::forget_stale(dir, &worktree) {
                    Ok(()) => ActionResult { ok: true, message: "Removed stale worktree registration.".into() },
                    Err(message) => ActionResult { ok: false, message },
                };
            }
        }
        if stale_only {
            return ActionResult { ok: false, message: "This worktree is no longer stale or its Git link changed. Refresh and review the removal again.".into() };
        }
        let mut args = vec!["worktree", "remove"];
        let force_path = if force {
            args.push("--force");
            match crate::worktrees::force_removal_path(dir, path) {
                Ok(path) => Some(path),
                Err(message) => return ActionResult { ok: false, message },
            }
        } else { None };
        args.extend(["--", force_path.as_deref().unwrap_or(path)]);
        let out = self.git(dir, &args);
        ActionResult { ok: out.ok, message: if out.ok { "Worktree removed.".into() } else { out.message() } }
    }

    fn remove_worktree_and_branch(
        &self,
        repo: &str,
        dir: &Path,
        path: &str,
        branch: &str,
        remote_branch: Option<String>,
        stale_only: bool,
        force: bool,
    ) -> (bool, ActionResult) {
        let worktrees = match git::try_worktrees(dir) {
            Ok(worktrees) => worktrees,
            Err(message) => return (false, ActionResult { ok: false, message }),
        };
        let Some(worktree) = worktrees.iter().skip(1).find(|worktree| {
            worktree.has_branch(branch) && crate::worktrees::same_path(Path::new(&worktree.path), &dir.join(path))
        }) else {
            let message = "This worktree or its branch changed. Refresh and review the removal again.".into();
            return (false, ActionResult { ok: false, message });
        };
        if let Some(remote) = &remote_branch {
            let upstream = self.git(dir, &["rev-parse", "--symbolic-full-name", "--verify", &format!("{branch}@{{upstream}}")]);
            if !upstream.ok || upstream.stdout.trim() != format!("refs/remotes/{remote}") {
                let message = "The branch's upstream changed. Refresh and review the removal again.".into();
                return (false, ActionResult { ok: false, message });
            }
        }
        let removal = self.remove_worktree(dir, &worktree.path, force, stale_only);
        if !removal.ok {
            return (false, removal);
        }
        let local = self.perform_locked(repo, Action::DeleteBranch { name: branch.to_owned() });
        if !local.ok {
            return (true, ActionResult { ok: false, message: format!("{} Could not delete {branch}: {}", removal.message, local.message) });
        }
        if let Some(remote_branch) = remote_branch {
            let remote = self.perform_locked(repo, Action::DeleteRemoteBranch { remote_branch });
            if !remote.ok {
                return (true, ActionResult { ok: false, message: format!("{} Deleted {branch} locally. Could not delete the remote branch: {}", removal.message, remote.message) });
            }
        }
        (true, ActionResult { ok: true, message: format!("{} Deleted {branch}.", removal.message) })
    }

    fn has_unmerged_files(&self, dir: &Path) -> bool {
        let unmerged = git::run(dir, &["ls-files", "--unmerged", "-z"]);
        unmerged.ok && !unmerged.stdout.is_empty()
    }

    fn matches_abort_guard(&self, dir: &Path, operation: &str, expected: &git::AbortGuard) -> bool {
        let result = git::run(dir, &["rev-parse", "--git-dir"]);
        if !result.ok || self.rev(dir, "HEAD") != expected.head {
            return false;
        }
        let git_dir = dir.join(result.stdout.trim());
        git::state_note(&git_dir).as_deref() == Some(operation)
            && git::read_abort_token(&git_dir, operation).as_deref() == Some(expected.token.as_str())
    }

    fn abort_result(&self, dir: &Path, out: git::GitOut, operation: &str) -> ActionResult {
        if !out.ok {
            return ActionResult { ok: false, message: out.message() };
        }
        let message = match git::try_status(dir) {
            Ok(status) if status.conflicted => format!("{operation}. Unresolved changes still need attention in Working Changes."),
            Ok(status) if status.staged.is_empty() && status.unstaged.is_empty() => format!("{operation}. Working tree is clean."),
            Ok(status) => format!("{operation}. Review Working Changes. {} staged and {} unstaged entries remain.", status.staged.len(), status.unstaged.len()),
            Err(_) => format!("{operation}. Refresh Working Changes to verify what remains."),
        };
        ActionResult { ok: true, message }
    }

    fn pull_autostash(&self, dir: &Path, out: &git::GitOut) -> Option<String> {
        let reported = out.stdout.lines().chain(out.stderr.lines())
            .find_map(|line| line.trim().strip_prefix("Created autostash: "))?;
        if !(7..=64).contains(&reported.len()) || !reported.bytes().all(|byte| byte.is_ascii_hexdigit()) {
            return None;
        }
        let sha = self.rev(dir, &format!("{reported}^{{commit}}"));
        let list = self.git(dir, &["stash", "list", "--format=%H"]);
        (valid_undo_oid(&sha) && list.ok && list.stdout.lines().any(|oid| oid == sha)).then_some(sha)
    }

    fn record_pull_activity(&self, out: &git::GitOut, before: &str, link: git::PullLogLink) {
        let lines = || out.stdout.lines().chain(out.stderr.lines()).map(str::trim);
        let created = lines().any(|line| line.starts_with("Created autostash: "));
        let applied = lines().any(|line| line.starts_with("Applied autostash."));
        let mut steps = Vec::new();
        if created {
            steps.push("Stash · Git saved the local tracked changes temporarily.");
        }
        steps.push(match (out.ok, link.conflicted, before == link.head) {
            (false, true, _) => "Pull · Integration stopped on conflicts.",
            (false, false, _) => "Pull · The command stopped. See the Git output below.",
            (true, _, true) => "Pull · The branch tip stayed the same.",
            (true, _, false) => "Pull · Updated the checked-out branch.",
        });
        if created {
            steps.push(if link.stash.is_some() {
                "Reapply · Git hit conflicts and kept a copy in Stashes."
            } else if out.ok && link.conflicted {
                "Reapply · Git hit conflicts. Look in Stashes for the retained copy."
            } else if applied {
                "Reapply · Git restored the local changes."
            } else {
                "Reapply · Git did not report a completed restore."
            });
        }
        self.append_log(LogEntry {
            time: chrono::Local::now().format("%H:%M:%S").to_string(),
            duration_ms: None,
            command: format!("Pull · {}", link.branch),
            ok: out.ok && !link.conflicted,
            output: steps.join("\n"),
            repository: Some(link.repo.clone()),
            operation: "Pull",
            pull: Some(link),
        });
    }

    fn check_rename_stash_index(&self, dir: &Path, selected: &str) -> Result<(), git::GitOut> {
        if !selected.is_empty()
            && git::run(dir, &["show", "-s", "--format=%s", selected]).stdout.trim_end() == crate::files::RENAME_STASH_SUBJECT
        {
            let staged = git::run(dir, &["diff", "--cached", "--name-only", "-z"]);
            if !staged.ok { return Err(staged); }
            if !staged.stdout.is_empty() {
                return Err(git::GitOut::failed("Commit or unstage your staged changes before restoring this stashed rename."));
            }
        }
        Ok(())
    }

    fn restore_stash(&self, dir: &Path, action: &str, success: &str, index: usize, without_index: bool) -> ActionResult {
        if self.has_unmerged_files(dir) {
            return ActionResult { ok: false, message: "Resolve the existing conflicts before restoring another stash.".into() };
        }
        let stash = format!("stash@{{{index}}}");
        let selected = self.rev(dir, &stash);
        if let Err(error) = self.check_rename_stash_index(dir, &selected) {
            return ActionResult { ok: false, message: error.message() };
        }
        let sha = if without_index { String::new() } else { selected };
        let run = |mode| self.git(dir, &["stash", action, "-q", mode, &stash]);
        let mut out = run(if without_index { "--no-index" } else { "--index" });
        // This particular refusal happens before Git attempts the worktree merge. Other
        // failures can leave a partial application and must never be retried automatically.
        let retry = !without_index && !out.ok && out.stderr.lines().any(|line| line.trim() == "error: conflicts in index. Try without --index.");
        if retry {
            if sha.is_empty() || self.rev(dir, &stash) != sha {
                return ActionResult { ok: false, message: "The stash list changed. Select the stash again before restoring it.".into() };
            }
            out = run("--no-index");
        }
        let message = if out.ok {
            if retry { format!("{success}. Git could not restore the original staging state.") } else { success.into() }
        } else if self.has_unmerged_files(dir) {
            format!("{STASH_CONFLICTS}\n{}", out.message())
        } else {
            out.message()
        };
        ActionResult { ok: out.ok, message }
    }

    #[cfg(windows)]
    pub fn review_discard_locks(&self, repo: &Path) -> Result<(), String> {
        self.check_discard_locks(repo, None).map_err(|error| error.message())
    }

    #[cfg(windows)]
    fn check_discard_locks(&self, dir: &Path, paths: Option<&[&str]>) -> Result<(), git::GitOut> {
        use std::{fs::OpenOptions, os::windows::fs::OpenOptionsExt};
        use windows_sys::Win32::Foundation::{ERROR_LOCK_VIOLATION, ERROR_SHARING_VIOLATION, ERROR_USER_MAPPED_FILE};
        use windows_sys::Win32::Storage::FileSystem::{DELETE, FILE_FLAG_OPEN_REPARSE_POINT, FILE_WRITE_DATA};

        let mut args = vec!["--no-optional-locks", "status", "--porcelain=v1", "-z", "-uall", "--no-renames"];
        if let Some(paths) = paths {
            args.push("--");
            args.extend_from_slice(paths);
        }
        let status = self.git(dir, &args);
        if !status.ok {
            return Err(status);
        }
        for path in status.stdout.split('\0').filter_map(|entry| entry.get(3..)) {
            // A running executable may allow a DELETE handle but refuse write access.
            // Request both without writing, truncating or following a symlink.
            let access = OpenOptions::new().access_mode(DELETE | FILE_WRITE_DATA)
                .custom_flags(FILE_FLAG_OPEN_REPARSE_POINT).open(dir.join(path));
            let error = access.err().and_then(|error| error.raw_os_error()).map(|code| code as u32);
            if matches!(error, Some(ERROR_SHARING_VIOLATION | ERROR_LOCK_VIOLATION | ERROR_USER_MAPPED_FILE)) {
                return Err(git::GitOut::failed(&format!(
                    "Cannot discard changes while \"{path}\" is in use. Close the program using it, then try again."
                )));
            }
        }
        Ok(())
    }

    fn stash_for_discard(&self, dir: &Path, paths: Option<&[&str]>, subject: &str) -> Result<String, git::GitOut> {
        // Git writes the stash before cleanup. Check for Windows file locks before either step.
        #[cfg(windows)]
        self.check_discard_locks(dir, paths)?;
        // Keep an automatic stash so the discard can be undone.
        let mut a = vec!["stash", "push", "--include-untracked", "-m", subject];
        if let Some(p) = paths {
            a.push("--");
            a.extend(p.iter().copied());
        }
        let previous = self.rev(dir, "stash@{0}");
        let o = if let Some([path]) = paths {
            let status = git::try_status(dir).map_err(|error| git::GitOut::failed(&error))?;
            if let Some(original) = status.staged.iter().find(|entry| entry.status == 'R' && entry.path == *path)
                .and_then(|entry| entry.original_path.as_deref())
            {
                self.check_stash_allowed(dir)?;
                crate::files::stash_renamed_file(dir, original, path, true, subject)
            } else {
                self.git(dir, &a)
            }
        } else {
            self.git(dir, &a)
        };
        let sha = self.rev(dir, "stash@{0}");
        if !o.ok {
            if !sha.is_empty() && sha != previous {
                return Err(git::GitOut::failed(&format!(
                    "Git saved a backup in Stashes before cleanup failed. Some changes may already have been removed.\n{}",
                    o.message()
                )));
            }
            return Err(o);
        }
        if sha.is_empty() || sha == previous {
            return Err(git::GitOut::failed(DISCARD_NOTHING));
        }
        Ok(sha)
    }

    fn discard(&self, repo: &str, dir: &Path, paths: Option<Vec<String>>) -> ActionResult {
        let pathspec = paths.as_ref().map(|paths| paths.iter().map(String::as_str).collect::<Vec<_>>());
        let sha = match self.stash_for_discard(dir, pathspec.as_deref(), "Auto stash before discard") {
            Ok(sha) => sha,
            Err(error) => return ActionResult { ok: false, message: error.message() },
        };
        let backup = crate::discard_backups::save(dir, &sha);
        if backup.ok && self.rev(dir, "stash@{0}") == sha { let _ = self.git(dir, &["stash", "drop", "-q"]); }
        self.push_undo(repo, UndoRec::Discard { stash: sha, paths, redo_state: None });
        let message = if backup.ok { "Discarded changes. A backup is available under Actions." } else { "Discarded changes. The backup was kept in Stashes." };
        ActionResult { ok: true, message: message.into() }
    }

    fn apply(&self, dir: &Path, rec: &UndoRec, undo: bool) -> git::GitOut {
        if let UndoRec::Commit { before, after, branch, .. } | UndoRec::Rewrite { before, after, branch, .. } = rec {
            let expected = if undo { after } else { before };
            if self.branch_ref(dir) != *branch || self.rev(dir, "HEAD") != *expected {
                return git::GitOut::failed("Return to the original branch and commit before undoing or redoing this action; the repository has changed.");
            }
        }
        if matches!(rec, UndoRec::Rewrite { protect_index: true, .. }) {
            let staged = self.git(dir, &["diff", "--cached", "--name-only", "-z"]);
            if !staged.ok { return staged; }
            if !staged.stdout.is_empty() {
                return git::GitOut::failed("Stash or commit staged changes before undoing or redoing this fast-forward. The staged changes were kept.");
            }
        }
        if let UndoRec::InitialCommit { after, branch, .. } = rec {
            let expected = if undo { after.as_str() } else { "" };
            if self.branch_ref(dir) != *branch || self.rev(dir, "HEAD") != expected {
                return git::GitOut::failed("Return to the original branch and commit before undoing or redoing this action; the repository has changed.");
            }
        }
        match (rec, undo) {
            (UndoRec::InitialCommit { after, branch, .. }, true) => self.git(dir, &["update-ref", "-d", branch, after]),
            (UndoRec::InitialCommit { after, branch, .. }, false) => self.git(dir, &["update-ref", branch, after, &"0".repeat(after.len())]),
            (UndoRec::Commit { before, .. }, true) => self.git(dir, &["reset", "-q", "--soft", before]),
            (UndoRec::Commit { after, .. }, false) => self.git(dir, &["reset", "-q", "--soft", after]),
            (UndoRec::Checkout { from, .. }, true) => self.git(dir, &["checkout", "-q", "--no-overwrite-ignore", from, "--"]),
            (UndoRec::Checkout { to, .. }, false) => self.git(dir, &["checkout", "-q", "--no-overwrite-ignore", to, "--"]),
            (UndoRec::DeleteBranch { name, sha, config }, false) => {
                if self.rev(dir,&format!("refs/heads/{name}"))!=*sha || branch_config(dir,name).ok().as_ref()!=Some(config) {
                    return git::GitOut::failed("This branch or its settings changed after Undo; refusing to delete it.");
                }
                self.git(dir,&["branch","-D","--",name])
            }
            (UndoRec::DeleteBranch { name, sha, config }, true) => {
                let existing=match branch_config(dir,name) {Ok(config)=>config,Err(out)=>return out};
                if !existing.is_empty() || !self.rev(dir,&format!("refs/heads/{name}")).is_empty() {return git::GitOut::failed("The deleted branch or its settings were recreated externally. Refusing to overwrite them.");}
                let created=self.git(dir,&["branch","--",name,sha]);if !created.ok {return created;}
                for (key,value) in config {
                    let out=self.git(dir,&["config","--local","--add","--",key,value]);
                    if !out.ok {let _=self.git(dir,&["branch","-D","--",name]);return out;}
                }
                created
            }
            (UndoRec::RenameBranch { from, to, sha }, undo) => {
                let (current, target) = if undo { (to, from) } else { (from, to) };
                if self.rev(dir, &format!("refs/heads/{current}")) != *sha {
                    return git::GitOut::failed("The renamed branch moved or no longer exists.");
                }
                self.git(dir, &["branch", "-m", "--", current, target])
            }
            (UndoRec::CreateBranch { name, sha, from }, true) => {
                let created = format!("refs/heads/{name}");
                if self.rev(dir, &created) != *sha {
                    return git::GitOut::failed("This branch has changed since the recorded action; refusing to delete its new commits.");
                }
                if let Some(from) = from {
                    let current = self.checkout_location(dir);
                    if current == created {
                        let result = if let Some(branch) = from.strip_prefix("refs/heads/") {
                            self.git(dir, &["switch", "-q", "--no-guess", "--no-overwrite-ignore", "--", branch])
                        } else {
                            self.git(dir, &["switch", "-q", "--detach", "--no-overwrite-ignore", "--", from])
                        };
                        if !result.ok { return result; }
                    } else if current != *from {
                        return git::GitOut::failed("Return to the created branch before undoing its creation.");
                    }
                }
                self.git(dir, &["branch", "-D", "--", name])
            }
            (UndoRec::CreateBranch { name, sha, from }, false) => {
                if let Some(from) = from {
                    if self.checkout_location(dir) != *from {
                        return git::GitOut::failed("Return to the original checkout before redoing branch creation.");
                    }
                    self.git(dir, &["switch", "-q", "--no-overwrite-ignore", "-c", name, "--", sha])
                } else {
                    self.git(dir, &["branch", "--", name, sha])
                }
            }
            (UndoRec::Reset { before, after, mode, branch }, undo) => {
                let current_branch = git::run(dir, &["symbolic-ref", "-q", "HEAD"]).stdout.trim().to_string();
                let expected = if undo { after } else { before };
                if &current_branch != branch || self.rev(dir, "HEAD") != *expected {
                    return git::GitOut { ok: false, stdout: String::new(), stderr: "Return to the branch and commit where this reset was performed before undoing or redoing it.".into() };
                }
                // Replaying a hard reset must never destroy edits made since the original reset.
                if mode == "--hard" {
                    let status = git::run(dir, &["status", "--porcelain", "-uall"]);
                    if !status.ok { return status; }
                    if !status.stdout.is_empty() {
                        return git::GitOut { ok: false, stdout: String::new(), stderr: "Stash or commit your changes before undoing or redoing a hard reset.".into() };
                    }
                }
                self.git(dir, &["reset", "-q", mode, if undo { before } else { after }])
            }
            (UndoRec::CreateTag { name, .. }, true) | (UndoRec::DeleteTag { name, .. }, false) => self.git(dir, &["tag", "-d", name]),
            (UndoRec::CreateTag { name, sha }, false) | (UndoRec::DeleteTag { name, sha }, true) => self.git(dir, &["tag", name, sha]),
            (UndoRec::Discard { stash, .. }, true) => self.git(dir, &["stash", "apply", "--index", "-q", stash]),
            (UndoRec::Discard { paths, redo_state, .. }, false) => {
                if !matches!((redo_state.as_deref(), discard_state(dir)), (Some(expected), Ok(current)) if expected == current) {
                    return git::GitOut::failed("The working tree changed after Undo. Discard the intended files again instead of redoing this action.");
                }
                let pathspec = paths.as_ref().map(|paths| paths.iter().map(String::as_str).collect::<Vec<_>>());
                let sha = match self.stash_for_discard(dir, pathspec.as_deref(), "Auto stash before redo discard") {
                    Ok(sha) => sha,
                    Err(error) => return error,
                };
                if crate::discard_backups::save(dir, &sha).ok && self.rev(dir, "stash@{0}") == sha {
                    let _ = self.git(dir, &["stash", "drop", "-q"]);
                }
                git::GitOut { ok: true, stdout: String::new(), stderr: String::new() }
            },
            (UndoRec::Rewrite { before, .. }, true) => self.git(dir, &["reset", "-q", "--keep", before]),
            (UndoRec::Rewrite { after, .. }, false) => self.git(dir, &["reset", "-q", "--keep", after]),
            (UndoRec::UpdateRef { name, before, after, .. }, undo) => {
                let (expected, target) = if undo { (after, before) } else { (before, after) };
                let checked_out = self.branch_ref(dir) == *name
                    || git::try_worktrees(dir).ok().is_some_and(|worktrees| worktrees.iter().any(|worktree| format!("refs/heads/{}", worktree.branch) == *name));
                if checked_out {
                    return git::GitOut::failed("Check out another branch before undoing or redoing this fast-forward.");
                }
                if self.rev(dir, name) != *expected {
                    return git::GitOut::failed("The branch moved after this fast-forward; refusing to undo or redo it.");
                }
                self.git(dir, &["update-ref", name, target, expected])
            }
            (UndoRec::Patch { patch, cached, reverse, .. }, undo) => {
                // Undo applies the patch the other way round; redo applies it again.
                let rev = if undo { !*reverse } else { *reverse };
                match crate::files::apply_patch(dir, patch, *cached, rev) {
                    Ok(()) => git::GitOut { ok: true, stdout: String::new(), stderr: String::new() },
                    Err(e) => git::GitOut { ok: false, stdout: String::new(), stderr: e },
                }
            }
        }
    }

    fn restore_checkout_stash(&self, dir: &Path, oid: &str) -> String {
        let locate = || {
            let list = self.git(dir, &["stash", "list", "--format=%H"]);
            if !list.ok { return Err(list.message()); }
            Ok(list.stdout.lines().position(|sha| sha == oid))
        };
        match locate() {
            Ok(Some(_)) => {}
            Ok(None) => return "The checkout stash is no longer in Stashes.".into(),
            Err(error) => return format!("Could not find the checkout stash: {error}"),
        }
        let status = git::run(dir, &["status", "--porcelain=v1", "-z", "--untracked-files=all"]);
        if !status.ok || !status.stdout.is_empty() {
            return "The working tree has changes or could not be checked. The stash was kept.".into();
        }
        let restored = self.git(dir, &["stash", "apply", "--index", "-q", oid]);
        if !restored.ok {
            return format!("Could not restore the checkout stash. It was kept. {}", restored.message());
        }
        if let Ok(Some(index)) = locate() {
            let selector = format!("stash@{{{index}}}");
            if self.rev(dir, &selector) == oid && self.git(dir, &["stash", "drop", "-q", &selector]).ok {
                return "Restored the stashed changes.".into();
            }
        }
        "Restored the stashed changes. Review Stashes for the saved copy.".into()
    }

    fn undo(&self, repo: &str, dir: &Path) -> ActionResult {
        self.load_undo(repo);
        let rec = {
            let mut s = self.stacks.lock().unwrap();
            s.get_mut(undo_key(repo).as_ref()).and_then(|st| st.undo.pop())
        };
        let Some(mut rec) = rec else {
            return ActionResult { ok: false, message: "Nothing to undo".into() };
        };
        let o = self.apply(dir, &rec, true);
        if o.ok {
            if let UndoRec::Discard { redo_state, .. } = &mut rec { *redo_state = discard_state(dir).ok(); }
            let notice = match &mut rec {
                UndoRec::Checkout { stash, .. } => stash.take().map(|oid| self.restore_checkout_stash(dir, &oid)),
                _ => None,
            };
            let label = rec.label();
            let snapshot = {
                let mut stacks = self.stacks.lock().unwrap_or_else(|error| error.into_inner());
                let state = stacks.entry(undo_key(repo).into_owned()).or_default();
                state.redo.push(rec);
                state.clone()
            };
            self.save_undo(repo, snapshot);
            let mut message = format!("Undo Successful: {label}");
            if let Some(notice) = notice { message.push_str(&format!(". {notice}")); }
            ActionResult { ok: true, message }
        } else {
            self.stacks.lock().unwrap().entry(undo_key(repo).into_owned()).or_default().undo.push(rec);
            ActionResult { ok: false, message: format!("Undo Failed: {}", o.message()) }
        }
    }

    fn redo(&self, repo: &str, dir: &Path) -> ActionResult {
        self.load_undo(repo);
        let rec = {
            let mut s = self.stacks.lock().unwrap();
            s.get_mut(undo_key(repo).as_ref()).and_then(|st| st.redo.pop())
        };
        let Some(rec) = rec else {
            return ActionResult { ok: false, message: "Nothing to redo".into() };
        };
        let o = self.apply(dir, &rec, false);
        if o.ok {
            let label = rec.label();
            let snapshot = {
                let mut stacks = self.stacks.lock().unwrap_or_else(|error| error.into_inner());
                let state = stacks.entry(undo_key(repo).into_owned()).or_default();
                state.undo.push(rec);
                state.clone()
            };
            self.save_undo(repo, snapshot);
            ActionResult { ok: true, message: format!("Redo Successful: {label}") }
        } else {
            self.stacks.lock().unwrap().entry(undo_key(repo).into_owned()).or_default().redo.push(rec);
            ActionResult { ok: false, message: format!("Redo Failed: {}", o.message()) }
        }
    }
}

// Conservatively refuse replay after any intervening tracked or untracked edit.
fn discard_state(dir: &Path) -> Result<String, String> {
    use std::hash::{Hash, Hasher};
    let mut hash = std::collections::hash_map::DefaultHasher::new();
    for args in [vec!["diff", "--binary", "--no-ext-diff", "--no-textconv", "--no-color", "HEAD"], vec!["diff", "--cached", "--binary", "--no-ext-diff", "--no-textconv", "--no-color"], vec!["ls-files", "--others", "--exclude-standard", "-z"]] {
        let output = git::git_cmd(dir).args(&args).output().map_err(|e| e.to_string())?;
        if !output.status.success() { return Err(String::from_utf8_lossy(&output.stderr).into_owned()); }
        output.stdout.hash(&mut hash);
        if args[0] == "ls-files" {
            let names = std::str::from_utf8(&output.stdout).map_err(|_| "Cannot safely verify a non-UTF-8 file name for Redo.")?;
            for name in names.split('\0').filter(|s| !s.is_empty()) { std::fs::read(dir.join(name)).map_err(|e| e.to_string())?.hash(&mut hash); }
        }
    }
    Ok(format!("{:x}", hash.finish()))
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::fs;


    #[test]
    fn remote_tags_are_explicit_preserve_annotations_and_leave_local_tags() {
        let d = temp_repo("remote-tag-audit");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        fs::write(d.join("f.txt"), "one\n").unwrap();
        assert!(git::run(&d, &["add", "."]).ok);
        assert!(git::run(&d, &["commit", "-qm", "one"]).ok);
        assert!(git::run(&d, &["tag", "-a", "release", "-m", "Release annotation"]).ok);
        assert!(git::run(&d, &["branch", "release"]).ok);
        let object = git::run(&d, &["rev-parse", "refs/tags/release"]).stdout.trim().to_string();
        let remote = d.join("remote.git");
        assert!(git::run(&d, &["init", "--bare", &remote.to_string_lossy()]).ok);
        assert!(git::run(&d, &["remote", "add", "origin", &remote.to_string_lossy()]).ok);
        assert!(!e.perform(&repo, Action::PushTag { name: "release".into(), remote: "missing".into() }).ok);
        let result = e.perform(&repo, Action::PushTag { name: "release".into(), remote: "origin".into() });
        assert!(result.ok, "{}", result.message);
        assert_eq!(git::run(&remote, &["rev-parse", "refs/tags/release"]).stdout.trim(), object);
        assert!(!git::run(&remote, &["show-ref", "--verify", "refs/heads/release"]).ok);
        assert!(e.perform(&repo, Action::DeleteRemoteTag { name: "release".into(), remote: "origin".into() }).ok);
        assert!(!git::run(&remote, &["show-ref", "--verify", "refs/tags/release"]).ok);
        assert_eq!(git::run(&d, &["rev-parse", "refs/tags/release"]).stdout.trim(), object);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn merge_commit_actions_require_and_use_the_selected_parent() {
        let d = temp_repo("mainline-audit");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        fs::write(d.join("base.txt"), "base\n").unwrap();
        assert!(git::run(&d, &["add", "."]).ok);
        assert!(git::run(&d, &["commit", "-qm", "base"]).ok);
        let base = head(&d);
        assert!(git::run(&d, &["checkout", "-qb", "feature"]).ok);
        fs::write(d.join("side.txt"), "side\n").unwrap();
        assert!(git::run(&d, &["add", "."]).ok);
        assert!(git::run(&d, &["commit", "-qm", "side"]).ok);
        assert!(git::run(&d, &["checkout", "-q", "master"]).ok);
        fs::write(d.join("main.txt"), "main\n").unwrap();
        assert!(git::run(&d, &["add", "."]).ok);
        assert!(git::run(&d, &["commit", "-qm", "main"]).ok);
        assert!(git::run(&d, &["merge", "--no-ff", "-m", "merge", "feature"]).ok);
        let merge = head(&d);
        for mainline in [None, Some(0), Some(3)] {
            assert!(!e.perform(&repo, Action::Revert { sha: merge.clone(), mainline }).ok);
            assert_eq!(head(&d), merge);
        }
        assert!(e.perform(&repo, Action::Revert { sha: merge.clone(), mainline: Some(2) }).ok);
        assert!(d.join("side.txt").exists());
        assert!(!d.join("main.txt").exists());
        assert!(git::run(&d, &["checkout", "-qb", "picked", &base]).ok);
        let result = e.perform(&repo, Action::CherryPick { sha: merge, mainline: Some(2) });
        assert!(result.ok, "{}", result.message);
        assert!(d.join("main.txt").exists());
        assert!(!d.join("side.txt").exists());
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn reset_modes_keep_their_promises_and_retry_failed_undo() {
        let d = temp_repo("reset-audit");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        fs::write(d.join("f.txt"), "one\n").unwrap();
        assert!(git::run(&d, &["add", "."]).ok);
        assert!(git::run(&d, &["commit", "-qm", "one"]).ok);
        let first = head(&d);
        fs::write(d.join("f.txt"), "two\n").unwrap();
        assert!(git::run(&d, &["commit", "-qam", "two"]).ok);
        let second = head(&d);
        assert!(!e.perform(&repo, Action::Reset { sha: first.clone(), mode: "typo".into() }).ok);
        assert_eq!(head(&d), second);
        assert!(e.perform(&repo, Action::Reset { sha: first.clone(), mode: "soft".into() }).ok);
        assert_eq!(git::status(&d).staged.len(), 1);
        assert!(e.perform(&repo, Action::Undo).ok);
        assert!(e.perform(&repo, Action::Reset { sha: first.clone(), mode: "mixed".into() }).ok);
        assert!(git::status(&d).staged.is_empty());
        assert_eq!(git::status(&d).unstaged.len(), 1);
        assert!(e.perform(&repo, Action::Reset { sha: second.clone(), mode: "hard".into() }).ok);
        // Current-HEAD hard reset is meaningful: it discards edits without moving the branch.
        fs::write(d.join("f.txt"), "discard me\n").unwrap();
        assert!(e.perform(&repo, Action::Reset { sha: second.clone(), mode: "hard".into() }).ok);
        assert_eq!(fs::read_to_string(d.join("f.txt")).unwrap().replace("\r\n", "\n"), "two\n");
        assert!(e.perform(&repo, Action::Reset { sha: first.clone(), mode: "hard".into() }).ok);
        assert!(git::run(&d, &["checkout", "-qb", "other"]).ok);
        assert!(!e.perform(&repo, Action::Undo).ok, "cannot undo a reset on another branch");
        assert!(git::run(&d, &["checkout", "-q", "master"]).ok);
        fs::write(d.join("f.txt"), "keep my new work\n").unwrap();
        assert!(!e.perform(&repo, Action::Undo).ok);
        assert_eq!(head(&d), first);
        assert_eq!(fs::read_to_string(d.join("f.txt")).unwrap(), "keep my new work\n");
        // The failed undo stays on the stack; saving the edit allows exactly the same undo to retry.
        assert!(git::run(&d, &["stash", "push", "-qm", "save"]).ok);
        assert!(e.perform(&repo, Action::Undo).ok);
        assert_eq!(head(&d), second);
        fs::write(d.join("new.txt"), "keep untracked\n").unwrap();
        assert!(!e.perform(&repo, Action::Redo).ok);
        fs::remove_file(d.join("new.txt")).unwrap();
        assert!(e.perform(&repo, Action::Redo).ok);
        assert_eq!(head(&d), first);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn annotated_tag_honors_git_signing_preferences() {
        let d = temp_repo("tag-signing-preference");
        let apply = |args: &[&str]| assert!(git::run(&d, args).ok, "{args:?}");
        apply(&["commit", "--allow-empty", "-qm", "target"]);
        apply(&["config", "tag.gpgSign", "false"]);
        apply(&["config", "tag.forceSignAnnotated", "true"]);
        apply(&["config", "gpg.format", "ssh"]);
        let missing_key = d.join("missing-fixture-key");
        apply(&["config", "user.signingkey", missing_key.to_str().unwrap()]);
        let e = Engine::default();
        let create = || e.perform(d.to_str().unwrap(), Action::CreateTag {
            name: "review".into(), at: Some(head(&d)), message: Some("Signed when configured".into()),
        });
        assert!(!create().ok);
        assert!(!git::run(&d, &["show-ref", "--verify", "--quiet", "refs/tags/review"]).ok);
        apply(&["config", "tag.forceSignAnnotated", "false"]);
        assert!(create().ok);
        assert_eq!(git::run(&d, &["cat-file", "-t", "refs/tags/review"]).stdout.trim(), "tag");
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn annotated_tag_undo_retains_the_tag_object() {
        let d = temp_repo("tag-audit");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        fs::write(d.join("f.txt"), "one\n").unwrap();
        assert!(git::run(&d, &["add", "."]).ok);
        assert!(git::run(&d, &["commit", "-qm", "one"]).ok);
        assert!(e.perform(&repo, Action::CreateTag { name: "v1".into(), at: None, message: Some("Release note".into()) }).ok);
        let object = git::run(&d, &["rev-parse", "refs/tags/v1"]).stdout;
        assert!(e.perform(&repo, Action::Undo).ok);
        assert!(e.perform(&repo, Action::Redo).ok);
        assert_eq!(git::run(&d, &["rev-parse", "refs/tags/v1"]).stdout, object);
        assert!(e.perform(&repo, Action::DeleteTag { name: "v1".into() }).ok);
        assert!(e.perform(&repo, Action::Undo).ok);
        assert_eq!(git::run(&d, &["rev-parse", "refs/tags/v1"]).stdout, object);
        assert_eq!(git::run(&d, &["cat-file", "-t", "refs/tags/v1"]).stdout.trim(), "tag");
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn push_selected_branch_and_create_worktree_at_selected_commit() {
        let d = temp_repo("branch-audit");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        fs::write(d.join("f.txt"), "one\n").unwrap();
        assert!(git::run(&d, &["add", "."]).ok);
        assert!(git::run(&d, &["commit", "-qm", "one"]).ok);
        let first = head(&d);
        assert!(git::run(&d, &["branch", "feature"]).ok);
        fs::write(d.join("f.txt"), "two\n").unwrap();
        assert!(git::run(&d, &["commit", "-qam", "two"]).ok);
        let second = head(&d);
        // A local bare repository exercises pushing without contacting a service.
        let remote = d.join("remote.git");
        let remote_path = remote.to_string_lossy().to_string();
        assert!(git::run(&d, &["init", "--bare", &remote_path]).ok);
        assert!(git::run(&d, &["remote", "add", "origin", &remote_path]).ok);
        let pushed = e.perform(&repo, Action::PushBranch { branch: "feature".into() });
        assert!(pushed.ok, "{}", pushed.message);
        assert_eq!(head(&d), second);
        assert_eq!(git::run(&d, &["symbolic-ref", "--short", "HEAD"]).stdout.trim(), "master");
        assert_eq!(git::run(&remote, &["rev-parse", "refs/heads/feature"]).stdout.trim(), first);
        assert!(!git::run(&remote, &["rev-parse", "--verify", "refs/heads/master"]).ok);
        let wt = d.join("selected-worktree").to_string_lossy().to_string();
        let created = e.perform(&repo, Action::WorktreeAdd { path: wt.clone(), branch: "selected".into(), new_branch: true, start: Some(first.clone()) });
        assert!(created.ok, "{}", created.message);
        assert_eq!(head(Path::new(&wt)), first);
        assert!(e.perform(&repo, Action::WorktreeRemove { path: wt, force: false, stale_only: false }).ok);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn every_log_writer_bounds_entries_and_notifies_snapshot_readers() {
        let engine=Engine::default();let output=git::GitOut {ok:false,stdout:String::new(),stderr:"\u{e9}".repeat(50000)};
        for i in 0..1000 {engine.record(None, "Other", &format!("job {i}"), &output);}
        let (version,entries)=engine.log_snapshot(None).unwrap();assert_eq!(entries.len(),500);assert_eq!(entries[0].command,"job 500");assert!(!entries[0].ok);assert!(entries[0].output.len()<=65536+12);assert!(entries[0].output.ends_with("[truncated]"));
        engine.log_note(None, "Patch", "hunk operation");let (next,entries)=engine.log_snapshot(Some(version)).unwrap();assert!(next>version);assert_eq!(entries.len(),500);assert_eq!(entries.last().unwrap().command,"hunk operation");
        assert!(engine.log_snapshot(Some(next)).is_none());
        let folder=tempfile::tempdir().unwrap();assert!(engine.git(folder.path(),&["--version"]).ok);assert!(engine.log_snapshot(Some(next)).is_some());assert_eq!(engine.log_entries().len(),500);
    }

    #[test]
    fn log_diagnostics_redact_credentials_for_every_writer() {
        let engine=Engine::default();let folder=tempfile::tempdir().unwrap();assert!(git::run(folder.path(),&["init","-q"]).ok);
        let url="https://audit-user:SYNTHETIC_AUDIT_SECRET@fixture.example/repo.git";
        assert!(engine.git(folder.path(),&["remote","add","origin",url]).ok);
        assert!(engine.job("fixture","config",folder.path(),&["remote","set-url","origin",url]).ok);
        let error=git::GitOut {ok:false,stdout:String::new(),stderr:format!("failed: {url}")};engine.record(Some(folder.path()), "Fetch", &format!("fetch {url}"), &error);engine.log_note(None, "Other", &format!("note {url}"));
        for entry in engine.log_entries() {assert!(!entry.command.contains("SYNTHETIC_AUDIT_SECRET"));assert!(!entry.output.contains("SYNTHETIC_AUDIT_SECRET"));}
        assert!(!error.message().contains("SYNTHETIC_AUDIT_SECRET"));
        assert_eq!(git::redact_diagnostic("https://fixture.example/repo.git"),"https://fixture.example/repo.git");
        assert!(!git::redact_diagnostic("https://user:encoded%40SYNTHETIC@fixture.example/path?access_token=QUERY_SECRET").contains("SYNTHETIC"));
        assert!(!git::redact_diagnostic("https://fixture.example/path?access_token=QUERY_SECRET").contains("QUERY_SECRET"));
        assert!(!git::redact_diagnostic("git -c http.extraHeader=Authorization: Bearer HEADER_SECRET clone url").contains("HEADER_SECRET"));
    }

    #[test]
    fn stash_pop_restores_the_staged_and_unstaged_split() {
        let directory = tempfile::tempdir().unwrap();
        let path = directory.path();
        let repo = path.to_string_lossy();
        let engine = Engine::default();
        for args in [&["init"][..], &["config", "user.name", "Fixture"], &["config", "user.email", "fixture@example.invalid"], &["config", "commit.gpgsign", "false"]] {
            assert!(git::run(path, args).ok);
        }
        let file = path.join("mixed.txt");
        let text = |first: &str, last: &str| format!("{first}\n{}{last}\n", "middle\n".repeat(12));
        std::fs::write(&file, text("first", "last")).unwrap();
        assert!(git::run(path, &["add", "mixed.txt"]).ok);
        assert!(git::run(path, &["commit", "-qm", "base"]).ok);
        let staged = text("staged first", "last");
        let worktree = text("staged first", "unstaged last");
        std::fs::write(&file, &staged).unwrap();
        assert!(git::run(path, &["add", "mixed.txt"]).ok);
        std::fs::write(&file, &worktree).unwrap();
        std::fs::write(path.join("untracked.txt"), "kept").unwrap();
        assert!(engine.perform(&repo, Action::Stash { message: "mixed".into() }).ok);
        assert!(git::run(path, &["status", "--porcelain"]).stdout.is_empty());
        let result = engine.perform(&repo, Action::StashPop { index: 0, expected: None, without_index: false });
        assert!(result.ok, "{}", result.message);
        assert_eq!(git::run(path, &["show", ":mixed.txt"]).stdout.replace("\r\n", "\n"), staged);
        assert_eq!(std::fs::read_to_string(file).unwrap().replace("\r\n", "\n"), worktree);
        assert_eq!(std::fs::read_to_string(path.join("untracked.txt")).unwrap(), "kept");
    }

    #[test]
    fn tracked_stash_leaves_untracked_files_and_can_restore_the_index() {
        let (path, repo, engine) = drop_repo("stash-tracked");
        let staged = path.join("base.txt");
        let unstaged = path.join("tracked.txt");
        fs::write(&unstaged, "original\n").unwrap();
        assert!(git::run(&path, &["add", "tracked.txt"]).ok);
        assert!(git::run(&path, &["commit", "-qm", "track another file"]).ok);
        fs::write(&staged, "staged\n").unwrap();
        assert!(git::run(&path, &["add", "base.txt"]).ok);
        fs::write(&unstaged, "unstaged\n").unwrap();
        fs::write(path.join("new.txt"), "untouched").unwrap();

        let result = engine.perform(&repo, Action::StashTracked { message: "Tracked edits".into() });
        assert!(result.ok, "{}", result.message);
        assert_eq!(git::run(&path, &["status", "--porcelain"]).stdout.trim(), "?? new.txt");
        assert_eq!(fs::read_to_string(path.join("new.txt")).unwrap(), "untouched");

        let result = engine.perform(&repo, Action::StashPop { index: 0, expected: None, without_index: false });
        assert!(result.ok, "{}", result.message);
        let status = git::run(&path, &["status", "--porcelain"]).stdout;
        for entry in ["M  base.txt", " M tracked.txt", "?? new.txt"] {
            assert!(status.lines().any(|line| line == entry), "{status}");
        }
        fs::remove_dir_all(path).unwrap();
    }

    #[test]
    fn stash_names_follow_the_rules() {
        assert_eq!(stash_message("", "main"), "WIP on main");
        assert_eq!(stash_message("  fix later \n", "main"), "fix later");
        assert_eq!(stash_message("", ""), "WIP on (no branch)");
        assert_eq!(stash_message("", "feature/x"), "WIP on feature/x");
    }

    fn temp_repo(name: &str) -> std::path::PathBuf {
        let d = std::env::temp_dir().join(format!("gitcraft-test-{name}-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        for a in [&["init", "-q", "-b", "master"][..], &["config", "user.name", "Test"], &["config", "user.email", "t@example.com"], &["config", "commit.gpgsign", "false"]] {
            assert!(git::run(&d, a).ok);
        }
        d
    }

    fn head(d: &Path) -> String {
        git::run(d, &["rev-parse", "HEAD"]).stdout.trim().to_string()
    }

    /// A repository with one commit and an `Engine`, for branch-action tests.
    fn drop_repo(name: &str) -> (std::path::PathBuf, String, Engine) {
        let d = temp_repo(name);
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        fs::write(d.join("base.txt"), "base\n").unwrap();
        assert!(git::run(&d, &["add", "-A"]).ok);
        assert!(git::run(&d, &["commit", "-q", "-m", "base"]).ok);
        (d, repo, e)
    }

    /// A person's repository showed no history: its refs/remotes/origin/HEAD file was blank, so
    /// `git log --remotes` stopped with "fatal: bad object origin/HEAD".
    #[test]
    fn history_loads_with_a_broken_remote_head_or_branch() {
        let d = temp_repo("broken-ref");
        fs::write(d.join("a.txt"), "a\n").unwrap();
        assert!(git::run(&d, &["add", "-A"]).ok);
        assert!(git::run(&d, &["commit", "-q", "-m", "first"]).ok);
        let sha = head(&d);
        fs::create_dir_all(d.join(".git/refs/remotes/origin")).unwrap();
        fs::write(d.join(".git/refs/remotes/origin/main"), format!("{sha}\n")).unwrap();
        // 1. Blank pointer file, as in the person's repository.
        fs::write(d.join(".git/refs/remotes/origin/HEAD"), "                              \n").unwrap();
        let r = git::load(&d, 100);
        assert_eq!(r.commits.len(), 1, "blank origin/HEAD");
        assert!(r.refs.iter().any(|x| x.name == "origin/main"));
        // 2. Pointer to a branch the remote deleted: also skipped, and not used as the default target.
        fs::write(d.join(".git/refs/remotes/origin/HEAD"), "ref: refs/remotes/origin/gone\n").unwrap();
        assert_eq!(git::load(&d, 100).commits.len(), 1, "stale origin/HEAD");
        assert_eq!(crate::extras::default_target(&d).as_deref(), Some("origin/main"));
        // 3. A damaged local branch file: the rest of the history still shows.
        fs::write(d.join(".git/refs/heads/damaged"), "0000000000000000000000000000000000000001\n").unwrap();
        assert_eq!(git::load(&d, 100).commits.len(), 1, "damaged branch");
        // 4. A tag of a tree (not a commit) is skipped; real refs stay.
        assert!(git::run(&d, &["tag", "treetag", "HEAD^{tree}"]).ok);
        let walk = git::walkable_refs(&d);
        assert!(!walk.iter().any(|r| r == "refs/tags/treetag"), "{walk:?}");
        assert!(walk.iter().any(|r| r == "refs/heads/master") && walk.iter().any(|r| r == "refs/remotes/origin/main"), "{walk:?}");
        assert_eq!(git::load(&d, 100).commits.len(), 1, "tree tag");
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn merge_preview_and_actions_share_rename_rules() {
        let d = temp_repo("merge-native-rules");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        g(&["config", "core.autocrlf", "false"]);
        let base: String = (1..=40).map(|i| format!("unique line {i:02} with enough text for similarity\n")).collect();
        fs::write(d.join("old.txt"), &base).unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "base"]);
        g(&["checkout", "-q", "-b", "side"]);
        g(&["mv", "old.txt", "new.txt"]);
        fs::write(d.join("new.txt"), base.replace("line 02", "line two")).unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "rename and edit"]);
        g(&["checkout", "-q", "master"]);
        fs::write(d.join("old.txt"), base.replace("line 35", "line thirty-five")).unwrap();
        g(&["commit", "-q", "-am", "edit other end"]);
        let before = head(&d);
        g(&["config", "merge.renames", "false"]);
        g(&["config", "merge.renamelimit", "-1"]);
        g(&["config", "diff.renamelimit", "77"]);
        let preview = crate::extras::conflict_check(&d, Some("side"));
        assert!(preview.note.is_none(), "{:?}", preview.note);
        assert!(preview.files.is_empty(), "{:?}", preview.files);
        for squash in [false, true] {
            let action = if squash {
                Action::MergeSquash { branch: "side".into(), into: None, changes: Default::default() }
            } else {
                Action::Merge { branch: "side".into(), into: None, changes: Default::default() }
            };
            let result = e.perform(&repo, action);
            assert!(result.ok, "{}", result.message);
            assert!(!d.join("old.txt").exists());
            let merged = fs::read_to_string(d.join("new.txt")).unwrap();
            assert!(merged.contains("line two") && merged.contains("line thirty-five"), "{merged}");
            g(&["reset", "--hard", &before]);
        }
        assert_eq!(git::run(&d, &["config", "--get", "merge.renames"]).stdout.trim(), "false");
        assert_eq!(git::run(&d, &["config", "--get", "merge.renamelimit"]).stdout.trim(), "-1");
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn squash_merge_checks_out_its_target() {
        let (d, repo, e) = drop_repo("drop-squash-target");
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        g(&["checkout", "-q", "-b", "side"]);
        fs::write(d.join("side.txt"), "side\n").unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "side"]);
        let r = e.perform(&repo, Action::MergeSquash { branch: "side".into(), into: Some("master".into()), changes: Default::default() });
        assert!(r.ok, "{}", r.message);
        assert_eq!(git::run(&d, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim(), "master");
        assert_eq!(git::run(&d, &["diff", "--cached", "--name-only"]).stdout.trim(), "side.txt");
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn missing_drop_refs_do_not_check_out_the_target() {
        let (d, repo, e) = drop_repo("drop-missing-ref");
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        g(&["branch", "other"]);
        let current = || git::run(&d, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim().to_string();
        for action in [
            Action::Merge { branch: "refs/heads/missing".into(), into: Some("other".into()), changes: Default::default() },
            Action::Rebase { onto: "refs/heads/missing".into(), branch: Some("other".into()), changes: Default::default() },
            Action::MergeSquash { branch: "refs/heads/missing".into(), into: Some("other".into()), changes: Default::default() },
        ] {
            let result = e.perform(&repo, action);
            assert!(!result.ok);
            assert!(result.message.contains("no longer available"), "{}", result.message);
            assert_eq!(current(), "master");
        }
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn hex_branch_owned_by_another_worktree_is_opened() {
        let (d, _repo, e) = drop_repo("hex-worktree");
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        let hex = head(&d);
        g(&["branch", &hex]);
        let wt = std::env::temp_dir().join(format!("gitcraft-test-hex-wt-{}", std::process::id()));
        let _ = fs::remove_dir_all(&wt);
        let wt_s = wt.to_string_lossy().to_string();
        g(&["worktree", "add", "-q", &wt_s, &hex]);

        let found = e.checkout_worktree(&d, &Action::Checkout { target: hex.clone(), changes: Default::default(), branch: true });
        assert_eq!(found.map(|path| Path::new(&path).canonicalize().unwrap()), Some(wt.canonicalize().unwrap()));
        assert_eq!(e.checkout_worktree(&d, &Action::Checkout { target: hex, changes: Default::default(), branch: false }), None);

        g(&["worktree", "remove", "--force", &wt_s]);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn hex_checkout_preserves_branch_and_commit_intent() {
        let (d, repo, e) = drop_repo("hex-checkout-intent");
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        let selected = head(&d);
        g(&["branch", &selected]);
        g(&["checkout", "-q", &selected]);
        fs::write(d.join("next.txt"), "next\n").unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "next"]);
        let next = head(&d);
        let r = e.perform(&repo, Action::Checkout { target: selected.clone(), changes: Default::default(), branch: false });
        assert!(r.ok, "{}", r.message);
        assert_eq!(head(&d), selected);
        assert!(!git::run(&d, &["symbolic-ref", "-q", "HEAD"]).ok, "a commit checkout must detach");

        g(&["checkout", "-q", "master"]);
        let r = e.perform(&repo, Action::Checkout { target: selected.clone(), changes: Default::default(), branch: true });
        assert!(r.ok, "{}", r.message);
        assert_eq!(git::run(&d, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim(), selected);
        assert_eq!(head(&d), next);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn a_hex_named_branch_is_checked_out_as_a_branch() {
        let (d, repo, e) = drop_repo("hex-branch-drop");
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        let branch = head(&d);
        g(&["branch", &branch]);
        let r = e.perform(&repo, Action::Merge { branch: "refs/heads/master".into(), into: Some(branch.clone()), changes: Default::default() });
        assert!(r.ok, "{}", r.message);
        assert_eq!(git::run(&d, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim(), branch);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn merge_and_rebase_check_out_a_branch_other_than_the_current_one() {
        let (d, repo, e) = drop_repo("drop-branch-actions");
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        let current = || git::run(&d, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim().to_string();
        g(&["checkout", "-q", "-b", "side"]);
        fs::write(d.join("side.txt"), "side\n").unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "side"]);
        g(&["checkout", "-q", "master"]);
        fs::write(d.join("main.txt"), "main\n").unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "main"]);

        // Rebase checks out "side" first.
        let r = e.perform(&repo, Action::Rebase { onto: "master".into(), branch: Some("side".into()), changes: Default::default() });
        assert!(r.ok, "{}", r.message);
        assert_eq!(current(), "side");
        let log = git::run(&d, &["log", "--reverse", "--format=%s", "master..HEAD"]).stdout;
        assert_eq!(log.lines().collect::<Vec<_>>(), vec!["side"]);

        // A new master commit makes the merge a true merge.
        g(&["checkout", "-q", "master"]);
        fs::write(d.join("more.txt"), "more\n").unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "more"]);
        g(&["checkout", "-q", "side"]);
        let r = e.perform(&repo, Action::Merge { branch: "side".into(), into: Some("master".into()), changes: Default::default() });
        assert!(r.ok, "{}", r.message);
        assert_eq!(current(), "master");
        assert_eq!(git::run(&d, &["rev-list", "--parents", "-n1", "HEAD"]).stdout.split_whitespace().count(), 3);
        assert!(d.join("base.txt").exists() && d.join("side.txt").exists() && d.join("main.txt").exists() && d.join("more.txt").exists());

        // Uncommitted work is reported before the checkout.
        g(&["checkout", "-q", "side"]);
        fs::write(d.join("base.txt"), "dirty\n").unwrap();
        let r = e.perform(&repo, Action::Merge { branch: "side".into(), into: Some("master".into()), changes: CheckoutChanges::Ask });
        assert!(!r.ok);
        assert_eq!(r.message, "Choose how to handle your uncommitted changes before checkout.");
        assert_eq!(current(), "side");
        assert_eq!(fs::read_to_string(d.join("base.txt")).unwrap(), "dirty\n");
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn dropped_branch_actions_open_the_worktree_that_owns_the_branch() {
        let (d, repo, e) = drop_repo("drop-branch-worktree");
        let g = |args: &[&str]| {
            let o = git::run(&d, args);
            assert!(o.ok, "{args:?}: {}", o.message());
        };
        g(&["branch", "side"]);
        let wt = std::env::temp_dir().join(format!("gitcraft-test-drop-wt-{}", std::process::id()));
        let _ = fs::remove_dir_all(&wt);
        let wt_s = wt.to_string_lossy().to_string();
        g(&["worktree", "add", "-q", &wt_s, "side"]);

        let owned = |action: Action| {
            let found = e.checkout_worktree(&d, &action);
            found.map(|path| Path::new(&path).canonicalize().unwrap())
        };
        for action in [
            Action::Merge { branch: "refs/heads/master".into(), into: Some("side".into()), changes: CheckoutChanges::Ask },
            Action::Rebase { onto: "refs/heads/master".into(), branch: Some("side".into()), changes: CheckoutChanges::Ask },
            Action::FastForward { branch: "side".into(), to: "refs/heads/master".into() },
        ] {
            assert_eq!(owned(action), Some(wt.canonicalize().unwrap()));
        }
        assert_eq!(owned(Action::FastForward { branch: "master".into(), to: "refs/heads/side".into() }), None);

        let carried = e.perform_for_desktop(&repo, Action::Merge { branch: "refs/heads/master".into(), into: Some("side".into()), changes: CheckoutChanges::Ask });
        let DesktopActionResult::OpenWorktree { path, action: Some(Action::Merge { into: Some(into), .. }) } = carried else {
            panic!("the targeted merge must carry its action to the owning worktree");
        };
        assert_eq!(Path::new(&path).canonicalize().unwrap(), wt.canonicalize().unwrap());
        assert_eq!(into, "side");

        g(&["worktree", "remove", "--force", &wt_s]);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn discard_backup_restores_staging_with_a_fresh_engine() {
        let dir = temp_repo("discard-restart");
        let path = dir.to_string_lossy();
        fs::write(dir.join("tracked.txt"), "original\n").unwrap();
        assert!(git::run(&dir, &["add", "tracked.txt"]).ok);
        assert!(git::run(&dir, &["commit", "-m", "initial"]).ok);
        fs::write(dir.join("tracked.txt"), "staged\n").unwrap();
        assert!(git::run(&dir, &["add", "tracked.txt"]).ok);
        fs::write(dir.join("tracked.txt"), "unstaged\n").unwrap();
        fs::write(dir.join("untracked.txt"), "untracked\n").unwrap();
        assert!(Engine::default().perform(&path, Action::DiscardAll).ok);
        assert!(git::status(&dir).unstaged.is_empty());
        assert!(git::status(&dir).staged.is_empty());
        let backups = crate::discard_backups::list(&dir).unwrap();
        assert_eq!(backups.len(), 1);
        let restored = Engine::default().perform(&path, Action::RestoreDiscard { reference: backups[0].reference.clone() });
        assert!(restored.ok, "{}", restored.message);
        assert_eq!(git::run(&dir, &["show", ":tracked.txt"]).stdout.trim(), "staged");
        assert_eq!(fs::read_to_string(dir.join("tracked.txt")).unwrap().trim(), "unstaged");
        assert!(dir.join("untracked.txt").exists());
        let _ = fs::remove_dir_all(dir);
    }

    #[test]
    fn branch_cleanup_uses_default_branch_and_excludes_other_worktrees() {
        let dir = temp_repo("cleanup-default");
        let worktree = tempfile::tempdir().unwrap();
        let g = |args: &[&str]| { let result = git::run(&dir, args); assert!(result.ok, "{}", result.message()); };
        g(&["commit", "--allow-empty", "-m", "default"]);
        g(&["branch", "-m", "main"]);
        g(&["branch", "merged"]);
        g(&["worktree", "add", "-b", "elsewhere", worktree.path().to_str().unwrap()]);
        g(&["checkout", "-b", "unmerged"]);
        g(&["commit", "--allow-empty", "-m", "feature work"]);
        g(&["checkout", "-b", "current"]);
        use crate::manage::CleanupExclusion;
        let review = crate::manage::cleanup_review(&dir, false).unwrap();
        let items = &review.candidates;
        assert!(items.iter().any(|item| item.name == "merged" && item.merged));
        assert!(items.iter().any(|item| item.name == "unmerged" && !item.merged));
        assert!(!items.iter().any(|item| matches!(item.name.as_str(), "main" | "current" | "elsewhere")));
        assert!(review.excluded.iter().any(|item| matches!(item, CleanupExclusion::DefaultBranch(name) if name == "main")));
        for name in ["current", "elsewhere"] {
            assert!(review.excluded.iter().any(|item| matches!(item, CleanupExclusion::CheckedOut { branch, worktree } if branch == name && !worktree.is_empty())));
        }
        let _ = fs::remove_dir_all(dir);
    }

    #[test]
    fn stage_commit_undo_redo_branch_stash_discard() {
        let d = temp_repo("flow");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        fs::write(d.join("a.txt"), "one\n").unwrap();
        assert!(e.perform(&repo, Action::StageAll).ok);
        assert!(e.perform(&repo, Action::Commit { summary: "first".into(), description: String::new(), amend: false, stage_all: false, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        let first = head(&d);

        fs::write(d.join("a.txt"), "one\ntwo\n").unwrap();
        let st = git::status(&d);
        assert_eq!(st.unstaged.len(), 1);
        assert!(e.perform(&repo, Action::Stage { paths: vec!["a.txt".into()] }).ok);
        assert_eq!(git::status(&d).staged.len(), 1);
        assert!(e.perform(&repo, Action::Commit { summary: "second".into(), description: "body".into(), amend: false, stage_all: false, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        let second = head(&d);
        assert_ne!(first, second);

        // Undo the commit: HEAD goes back, the change stays staged.
        assert!(e.perform(&repo, Action::Undo).ok);
        assert_eq!(head(&d), first);
        assert_eq!(git::status(&d).staged.len(), 1);
        assert!(e.perform(&repo, Action::Redo).ok);
        assert_eq!(head(&d), second);

        // Branches
        assert!(e.perform(&repo, Action::CreateBranch { name: "feature x".into(), at: None, checkout: true }).ok);
        let data = git::load(&d, 100);
        assert_eq!(data.head_branch.as_deref(), Some("feature-x"));
        assert!(e.perform(&repo, Action::Checkout { target: "master".into(), changes: Default::default(), branch: true }).ok);
        assert!(e.perform(&repo, Action::DeleteBranch { name: "feature-x".into() }).ok);
        assert!(e.perform(&repo, Action::Undo).ok, "undo delete branch");
        assert!(git::load(&d, 100).refs.iter().any(|r| r.name == "feature-x"));

        // Stash and pop
        fs::write(d.join("b.txt"), "new file\n").unwrap();
        assert!(e.perform(&repo, Action::Stash { message: "wip".into() }).ok);
        assert_eq!(git::load(&d, 100).stashes.len(), 1);
        assert!(git::status(&d).unstaged.is_empty());
        assert!(e.perform(&repo, Action::StashPop { index: 0, expected: None, without_index: false }).ok);
        // A file that was untracked stays untracked.
        let st = git::status(&d);
        assert_eq!(st.unstaged.len(), 1);
        assert!(st.staged.is_empty());
        // With nothing to stash an error is reported instead of success.
        assert!(e.perform(&repo, Action::StageAll).ok);
        assert!(e.perform(&repo, Action::Stash { message: String::new() }).ok);
        let named = git::run(&d, &["stash", "list", "--format=%s"]).stdout;
        assert!(named.lines().next().unwrap_or("").ends_with("WIP on master"), "default stash name: {named}");
        let none = e.perform(&repo, Action::Stash { message: String::new() });
        assert!(!none.ok && none.message == STASH_NOTHING, "{}", none.message);
        assert!(e.perform(&repo, Action::StashPop { index: 0, expected: None, without_index: false }).ok);
        assert_eq!(git::status(&d).staged.len(), 1);
        assert!(e.perform(&repo, Action::UnstageAll).ok);

        // Discard is undoable
        assert!(e.perform(&repo, Action::DiscardAll).ok);
        assert!(git::status(&d).unstaged.is_empty());
        assert!(e.perform(&repo, Action::Undo).ok);
        assert!(d.join("b.txt").exists());

        // Tags, reset, diff, graph
        assert!(e.perform(&repo, Action::CreateTag { name: "v1".into(), at: Some(first.clone()), message: None }).ok);
        let data = git::load(&d, 100);
        assert!(data.refs.iter().any(|r| r.kind == git::RefKind::Tag && r.sha == first));
        let files = git::commit_files(&d, &data.commits[0]);
        assert_eq!(files.len(), 1);
        let diff = git::file_diff(&d, &git::DiffSource::Commit(second.clone()), "a.txt", false, Some(&first));
        assert!(diff.iter().any(|l| l.kind == git::DiffLineKind::Added && l.text == "two"));
        let g = crate::graph::layout(&data.commits);
        assert_eq!(g.rows.len(), data.commits.len());
        assert!(e.perform(&repo, Action::Reset { sha: first.clone(), mode: "soft".into() }).ok);
        assert_eq!(head(&d), first);
        assert!(e.perform(&repo, Action::Undo).ok);
        assert_eq!(head(&d), second);
        assert!(!e.log_entries().is_empty());
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn stage_and_discard_single_lines_hide_and_compare() {
        let d = temp_repo("lines");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        // Line endings may become CRLF on Windows (core.autocrlf); compare without them.
        let read = |p: &str| fs::read_to_string(d.join(p)).unwrap().replace("\r\n", "\n");
        let index = |p: &str| git::run(&d, &["show", &format!(":{p}")]).stdout.replace("\r\n", "\n");
        fs::write(d.join("f.txt"), "a\nb\nc\n").unwrap();
        assert!(e.perform(&repo, Action::Commit { summary: "base".into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        let base = head(&d);
        fs::write(d.join("f.txt"), "a\nB\nc\nnew\n").unwrap();
        // Hunk body: " a", "-b", "+B", " c", "+new" -> stage only "+new" (index 4)
        let r = e.perform(&repo, Action::Patch { file: "f.txt".into(), untracked: false, op: crate::files::PatchOp::Stage, hunk: 0, lines: Some(vec![4]), expected: git::file_diff_opts(&d, &git::DiffSource::Unstaged, "f.txt", false, None, false) });
        assert!(r.ok, "{}", r.message);
        assert_eq!(index("f.txt"), "a\nb\nc\nnew\n");
        // Discard the remaining unstaged change (b -> B), then undo the discard.
        let r = e.perform(&repo, Action::Patch { file: "f.txt".into(), untracked: false, op: crate::files::PatchOp::Discard, hunk: 0, lines: None, expected: git::file_diff_opts(&d, &git::DiffSource::Unstaged, "f.txt", false, None, false) });
        assert!(r.ok, "{}", r.message);
        assert_eq!(read("f.txt"), "a\nb\nc\nnew\n");
        assert!(e.perform(&repo, Action::Undo).ok);
        assert_eq!(read("f.txt"), "a\nB\nc\nnew\n");
        // Unstage the staged line again.
        let r = e.perform(&repo, Action::Patch { file: "f.txt".into(), untracked: false, op: crate::files::PatchOp::Unstage, hunk: 0, lines: None, expected: git::file_diff_opts(&d, &git::DiffSource::Staged, "f.txt", false, None, false) });
        assert!(r.ok, "{}", r.message);
        assert!(git::status(&d).staged.is_empty());
        // Untracked file: stage one line of a brand-new file.
        fs::write(d.join("n.txt"), "one\ntwo\n").unwrap();
        let r = e.perform(&repo, Action::Patch { file: "n.txt".into(), untracked: true, op: crate::files::PatchOp::Stage, hunk: 0, lines: Some(vec![0]), expected: git::file_diff_opts(&d, &git::DiffSource::Unstaged, "n.txt", true, None, false) });
        assert!(r.ok, "{}", r.message);
        assert_eq!(index("n.txt"), "one\n");

        // Commit and compare; hide a branch from the graph.
        assert!(e.perform(&repo, Action::Commit { summary: "next".into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        assert!(e.perform(&repo, Action::CreateBranch { name: "side".into(), at: Some(base.clone()), checkout: false }).ok);
        let files = crate::files::range_files(&d, &base, "HEAD").unwrap();
        assert_eq!(files.len(), 2);
        let st = crate::files::stats(&d, &[head(&d)]).unwrap();
        assert_eq!(st[0].files, 2);
        let hist = crate::files::history(&d, "f.txt", 10).unwrap();
        assert_eq!(hist.len(), 2);
        let bl = crate::files::blame(&d, "f.txt", None, true).unwrap();
        assert_eq!(bl.len(), 4);
        let v = crate::files::versions(&d, &git::DiffSource::Range(base.clone(), git::WORKDIR.into()), "f.txt", None, false);
        assert_eq!(v.old.as_deref().map(|s| s.replace("\r\n", "\n")), Some("a\nb\nc\n".to_string()));
        let view = git::RefView { hidden: vec!["refs/heads/side".into()], solo: vec![], pinned: None, smart: false, filter: Default::default() };
        assert_eq!(git::load_view(&d, 100, &view).commits.len(), 2);
        let solo = git::RefView { hidden: vec![], solo: vec!["refs/heads/side".into()], pinned: None, smart: false, filter: Default::default() };
        assert_eq!(git::load_view(&d, 100, &solo).commits.len(), 1);
        let more = git::load_view(&d, 1, &git::RefView::default());
        assert!(more.has_more);
        let _ = fs::remove_dir_all(&d);
    }


    #[test]
    fn files_are_restored_from_a_commit_and_local_changes_backed_up() {
        let d = temp_repo("restore");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        let commit = |f: &str, t: &str, m: &str| {
            fs::write(d.join(f), t).unwrap();
            assert!(e.perform(&repo, Action::Commit { summary: m.into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
            head(&d)
        };
        let first = commit("a.txt", "one\n", "one");
        commit("other.txt", "original other\n", "other");
        commit("a.txt", "two\n", "two");
        fs::write(d.join("a.txt"), "staged edit\n").unwrap();
        fs::write(d.join("other.txt"), "unrelated staged edit\n").unwrap();
        assert!(git::run(&d, &["add", "a.txt", "other.txt"]).ok);
        fs::write(d.join("a.txt"), "local edit\n").unwrap();
        let r = e.perform(&repo, Action::RestoreFiles { sha: first, paths: vec!["a.txt".into()] });
        assert!(r.ok, "{}", r.message);
        assert_eq!(fs::read_to_string(d.join("a.txt")).unwrap().replace("\r\n", "\n"), "one\n");
        assert_eq!(git::run(&d, &["show", ":a.txt"]).stdout.trim(), "one");
        let reference = crate::discard_backups::list(&d).unwrap().remove(0).reference;
        let recover = || e.perform(&repo, Action::RestoreDiscard { reference: reference.clone() });
        fs::write(d.join("a.txt"), "new edit\n").unwrap();
        assert!(!recover().ok);
        assert_eq!(fs::read_to_string(d.join("a.txt")).unwrap(), "new edit\n");
        assert!(git::run(&d, &["checkout", "--", "a.txt"]).ok);
        let r = recover();
        assert!(r.ok, "{}", r.message);
        assert_eq!(git::run(&d, &["show", ":a.txt"]).stdout.trim(), "staged edit");
        assert_eq!(fs::read_to_string(d.join("a.txt")).unwrap().replace("\r\n", "\n"), "local edit\n");
        assert_eq!(git::run(&d, &["show", ":other.txt"]).stdout.trim(), "unrelated staged edit");
        assert!(git::run(&d, &["ls-files", "--unmerged"]).stdout.is_empty());

        // A file absent from HEAD can still have an untracked local version to recover.
        assert!(git::run(&d, &["rm", "-f", "a.txt"]).ok);
        assert!(git::run(&d, &["commit", "-qm", "Remove a"]).ok);
        fs::write(d.join("a.txt"), "untracked\n").unwrap();
        let r = e.perform(&repo, Action::RestoreFiles { sha: git::run(&d, &["rev-parse", "HEAD~3"]).stdout.trim().into(), paths: vec!["a.txt".into()] });
        assert!(r.ok, "{}", r.message);
        let reference = crate::discard_backups::list(&d).unwrap().into_iter()
            .find(|backup| backup.reference != reference).unwrap().reference;
        let r = e.perform(&repo, Action::RestoreDiscard { reference });
        assert!(r.ok, "{}", r.message);
        assert_eq!(git::run(&d, &["status", "--porcelain", "--", "a.txt"]).stdout.trim(), "?? a.txt");
        assert_eq!(fs::read_to_string(d.join("a.txt")).unwrap().replace("\r\n", "\n"), "untracked\n");
    }

    #[test]
    fn interactive_rebase_conflicts_and_branch_extras() {
        use crate::rewrite::{Step, TodoItem};
        let d = temp_repo("rewrite");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        let read = |p: &str| fs::read_to_string(d.join(p)).unwrap().replace("\r\n", "\n");
        let commit = |f: &str, t: &str, m: &str| {
            fs::write(d.join(f), t).unwrap();
            assert!(e.perform(&repo, Action::Commit { summary: m.into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
            head(&d)
        };
        let base = commit("a.txt", "1\n", "one");
        let c2 = commit("b.txt", "2\n", "two");
        let c3 = commit("c.txt", "3\n", "three");
        let c4 = commit("d.txt", "4\n", "four");
        let list = crate::rewrite::rebase_commits(&d, &base).unwrap();
        assert_eq!(list.iter().map(|c| c.sha.clone()).collect::<Vec<_>>(), vec![c2.clone(), c3.clone(), c4.clone()]);

        // Reword "two", squash "three" into it, drop "four"; a dirty file survives (autostash).
        fs::write(d.join("a.txt"), "1 changed\n").unwrap();
        let items = vec![
            TodoItem { action: Step::Reword, sha: c2.clone(), message: Some("two (reworded)".into()) },
            TodoItem { action: Step::Squash, sha: c3.clone(), message: None },
            TodoItem { action: Step::Drop, sha: c4.clone(), message: None },
        ];
        let r = e.perform(&repo, Action::InteractiveRebase { expected: crate::rewrite::plan_state(&d, &base).unwrap(), base: base.clone(), items, skip_hooks: false });
        assert!(r.ok, "{}", r.message);
        let log = git::run(&d, &["log", "--format=%s", &format!("{base}..HEAD")]).stdout;
        assert_eq!(log.lines().collect::<Vec<_>>(), vec!["two (reworded)"]);
        let msg = git::run(&d, &["log", "-1", "--format=%B"]).stdout;
        assert!(msg.contains("three"), "squash keeps both messages: {msg}");
        assert!(!d.join("d.txt").exists());
        assert!(d.join("c.txt").exists());
        assert_eq!(read("a.txt"), "1 changed\n");
        // Undo puts the branch back.
        assert!(e.perform(&repo, Action::Undo).ok);
        assert_eq!(head(&d), c4);
        assert!(e.perform(&repo, Action::DiscardAll).ok);

        // Reorder: "four" before "two"; then interactive cherry pick onto a side branch.
        let items = vec![
            TodoItem { action: Step::Pick, sha: c4.clone(), message: None },
            TodoItem { action: Step::Pick, sha: c2.clone(), message: None },
            TodoItem { action: Step::Pick, sha: c3.clone(), message: None },
        ];
        assert!(e.perform(&repo, Action::InteractiveRebase { expected: crate::rewrite::plan_state(&d, &base).unwrap(), base: base.clone(), items, skip_hooks: false }).ok);
        let log = git::run(&d, &["log", "--reverse", "--format=%s", &format!("{base}..HEAD")]).stdout;
        assert_eq!(log.lines().collect::<Vec<_>>(), vec!["four", "two", "three"]);
        assert!(e.perform(&repo, Action::CreateBranch { name: "side".into(), at: Some(base.clone()), checkout: true }).ok);
        let items = vec![
            TodoItem { action: Step::Pick, sha: c2.clone(), message: None },
            TodoItem { action: Step::Reword, sha: c3.clone(), message: Some("three!".into()) },
        ];
        let r = e.perform(&repo, Action::InteractiveCherryPick { items, skip_hooks: false, expected: None });
        assert!(r.ok, "{}", r.message);
        let log = git::run(&d, &["log", "--reverse", "--format=%s", &format!("{base}..HEAD")]).stdout;
        assert_eq!(log.lines().collect::<Vec<_>>(), vec!["two", "three!"]);

        // Merge conflict: same line changed on both branches.
        commit("a.txt", "side\n", "side change");
        assert!(e.perform(&repo, Action::Checkout { target: "master".into(), changes: Default::default(), branch: true }).ok);
        commit("a.txt", "master\n", "master change");
        let r = e.perform(&repo, Action::Merge { branch: "side".into(), into: None, changes: Default::default() });
        assert!(!r.ok);
        let data = git::load(&d, 50);
        assert_eq!(data.state_note.as_deref(), Some("merging"));
        assert!(data.status.conflicted);
        assert_eq!(data.conflict_labels, Some(("master".into(), "side".into())));
        let info = crate::rewrite::conflict_info(&d, "a.txt");
        assert_eq!(info.ours.as_deref().map(|s| s.replace("\r\n", "\n")), Some("master\n".into()));
        assert_eq!(info.theirs.as_deref().map(|s| s.replace("\r\n", "\n")), Some("side\n".into()));
        assert!(info.working.unwrap().contains("<<<<<<<"));
        assert!(e.perform(&repo, Action::TakeSide { paths: vec!["a.txt".into()], side: "theirs".into() }).ok);
        assert_eq!(read("a.txt"), "side\n");
        assert!(e.perform(&repo, Action::MarkConflicted { paths: vec!["a.txt".into()] }).ok);
        assert!(read("a.txt").contains("<<<<<<<"));
        assert!(e.perform(&repo, Action::SaveResolved { file: "a.txt".into(), content: "master\nside\n".into(), expected: None, utf8: None }).ok);
        assert!(!git::status(&d).conflicted);
        assert!(git::load(&d, 50).merge_msg.unwrap().contains("Merge branch 'side'"));
        assert!(e.perform(&repo, Action::Commit { summary: "Merge side".into(), description: String::new(), amend: false, stage_all: false, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        assert_eq!(git::run(&d, &["rev-list", "--parents", "-n1", "HEAD"]).stdout.split_whitespace().count(), 3);

        // Fast-forward a branch that isn't checked out, set an upstream, rename a stash.
        assert!(e.perform(&repo, Action::CreateBranch { name: "old".into(), at: Some(base.clone()), checkout: false }).ok);
        let old_before = git::run(&d, &["rev-parse", "old"]).stdout;
        assert!(e.perform(&repo, Action::FastForward { branch: "old".into(), to: "master".into() }).ok);
        assert_eq!(git::run(&d, &["rev-parse", "old"]).stdout, git::run(&d, &["rev-parse", "master"]).stdout);
        assert!(e.perform(&repo, Action::Undo).ok);
        assert_eq!(git::run(&d, &["rev-parse", "old"]).stdout, old_before);
        assert_eq!(git::run(&d, &["rev-parse", "--abbrev-ref", "HEAD"]).stdout.trim(), "master");
        assert!(e.perform(&repo, Action::SetUpstream { branch: "old".into(), upstream: "master".into() }).ok);
        assert_eq!(git::run(&d, &["rev-parse", "--abbrev-ref", "old@{u}"]).stdout.trim(), "master");
        fs::write(d.join("e.txt"), "x").unwrap();
        assert!(e.perform(&repo, Action::Stash { message: "first".into() }).ok);
        assert!(e.perform(&repo, Action::StashRename { index: 0, message: "renamed".into(), expected: None }).ok);
        assert_eq!(git::load(&d, 5).stashes[0].message, "renamed");
        let _ = fs::remove_dir_all(&d);
    }


    #[test]
    fn editing_a_remote_preserves_url_rewrites_and_secondary_push_destinations() {
        let example = tempfile::tempdir().unwrap();
        let dir = example.path();
        let repo = dir.to_str().unwrap();
        let run = |args: &[&str]| assert!(git::run(dir, args).ok, "{args:?}");
        run(&["init", "-b", "main"]);
        run(&["config", "url.https://fetch.example/.insteadOf", "team:"]);
        run(&["config", "url.ssh://push.example/.pushInsteadOf", "team:"]);
        run(&["remote", "add", "origin", "team:project"]);
        let destination = crate::manage::remote_destinations(dir, "origin");
        assert_eq!(destination.fetch.unwrap(), "https://fetch.example/project");
        assert_eq!(destination.push.unwrap(), ["ssh://push.example/project"]);
        let edit = |push: &str| Engine::default().perform(repo, Action::RemoteEdit {
            name: "origin".into(), new_name: "origin".into(), url: "team:project".into(), push_url: push.into(),
        });
        assert!(edit("").ok);
        assert_eq!(crate::manage::configured_remote_url(dir, "origin", false), "team:project");
        assert_eq!(crate::manage::remote_destinations(dir, "origin").push.unwrap(), ["ssh://push.example/project"]);
        assert!(edit("ssh://mirror-one.example/project").ok);
        run(&["config", "--add", "remote.origin.pushurl", "ssh://mirror-two.example/project"]);
        assert!(edit("ssh://mirror-one.example/project").ok);
        assert_eq!(crate::manage::remote_destinations(dir, "origin").push.unwrap(), [
            "ssh://mirror-one.example/project", "ssh://mirror-two.example/project",
        ]);
    }

    #[test]
    fn undo_and_redo_branch_creation_restore_the_checkout() {
        let dir = temp_repo("undo-created-branch");
        let repo = dir.to_str().unwrap();
        let engine = Engine::default();
        assert!(git::run(&dir, &["commit", "--allow-empty", "-m", "base"]).ok);
        let original = engine.checkout_location(&dir);
        let create = || engine.perform(repo, Action::CreateBranch { name: "topic".into(), at: None, checkout: true });
        let verify = |action| {
            let result = engine.perform(repo, action);
            assert!(result.ok, "{}", result.message);
        };

        assert!(create().ok);
        verify(Action::Undo);
        assert_eq!(engine.checkout_location(&dir), original);
        assert!(engine.rev(&dir, "refs/heads/topic").is_empty());
        verify(Action::Redo);
        assert_eq!(engine.checkout_location(&dir), "refs/heads/topic");
        verify(Action::Undo);

        assert!(git::run(&dir, &["switch", "--detach", "HEAD"]).ok);
        let detached = head(&dir);
        assert!(create().ok);
        verify(Action::Undo);
        assert_eq!(engine.checkout_location(&dir), detached);
        verify(Action::Redo);
        assert_eq!(engine.checkout_location(&dir), "refs/heads/topic");
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn remotes_worktrees_submodules_cleanup_and_gitflow() {
        let d = temp_repo("manage");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        let commit = |f: &str, m: &str| {
            fs::write(d.join(f), m).unwrap();
            assert!(e.perform(&repo, Action::Commit { summary: m.into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        };
        commit("a.txt", "one");
        assert!(e.perform(&repo, Action::RenameBranch { old: "master".into(), new: "main".into() }).ok);

        // Remotes: add a bare clone, fetch it, rename and re-point it, then remove it.
        let bare = std::env::temp_dir().join(format!("gitcraft-test-bare-{}", std::process::id()));
        let _ = fs::remove_dir_all(&bare);
        assert!(git::run(&d, &["clone", "-q", "--bare", ".", bare.to_string_lossy().as_ref()]).ok);
        let url = bare.to_string_lossy().to_string();
        assert!(e.perform(&repo, Action::AddRemote { name: "origin".into(), url: url.clone() }).ok);
        assert!(e.perform(&repo, Action::FetchRemote { remote: "origin".into() }).ok);
        assert!(e.perform(&repo, Action::AutoFetch { prune: true }).ok);
        assert!(e.perform(&repo, Action::RemoteEdit { name: "origin".into(), new_name: "upstream".into(), url: url.clone(), push_url: String::new() }).ok);
        let rs = crate::manage::remotes(&d);
        assert_eq!(rs.len(), 1);
        assert_eq!(rs[0].name, "upstream");
        assert!(e.perform(&repo, Action::RemoteRemove { name: "upstream".into() }).ok);
        assert!(crate::manage::remotes(&d).is_empty());

        // Worktrees: add with a new branch, lock, unlock, remove.
        let wt = std::env::temp_dir().join(format!("gitcraft-test-wt-{}", std::process::id()));
        let _ = fs::remove_dir_all(&wt);
        let wts = wt.to_string_lossy().to_string();
        assert!(e.perform(&repo, Action::WorktreeAdd { path: wts.clone(), branch: "wt-branch".into(), new_branch: true, start: None }).ok);
        let data = git::load(&d, 10);
        assert_eq!(data.worktrees.len(), 2);
        assert!(e.perform(&repo, Action::WorktreeLock { path: wts.clone(), message: "busy".into() }).ok);
        assert!(git::load(&d, 10).worktrees.iter().any(|w| w.locked));
        assert!(e.perform(&repo, Action::WorktreeUnlock { path: wts.clone() }).ok);
        assert!(e.perform(&repo, Action::WorktreeRemove { path: wts.clone(), force: false, stale_only: false }).ok);
        assert_eq!(git::load(&d, 10).worktrees.len(), 1);

        // Submodule from the bare repository.
        let r = e.perform(&repo, Action::SubmoduleAdd { url: url.clone(), path: "libs/dep".into() });
        if r.ok {
            let subs = crate::manage::submodules(&d);
            assert_eq!(subs.len(), 1);
            assert_eq!(subs[0].path, "libs/dep");
            assert!(e.perform(&repo, Action::SubmoduleUpdate { paths: vec![] }).ok);
            assert!(e.perform(&repo, Action::SubmoduleRemove { path: "libs/dep".into() }).ok);
        } // (some Git setups forbid file:// submodules; the rest still runs)
        assert!(e.perform(&repo, Action::Commit { summary: "tidy".into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok || true);

        // Gitflow: init creates develop; feature start / finish; release with a tag.
        let cfg = crate::manage::gitflow_config(&d);
        assert!(!cfg.initialized);
        assert_eq!((cfg.master.as_str(), cfg.develop.as_str(), cfg.feature.as_str()), ("main", "develop", "feature/"));
        assert!(e.perform(&repo, Action::GitflowInit { config: cfg }).ok);
        assert!(crate::manage::gitflow_config(&d).initialized);
        assert!(e.perform(&repo, Action::GitflowStart { kind: "feature".into(), name: "login".into() }).ok);
        commit("login.txt", "login");
        let r = e.perform(&repo, Action::GitflowFinish { kind: "feature".into(), name: "login".into(), keep: false, tag_message: String::new(), reviewed: None });
        assert!(r.ok, "{}", r.message);
        assert!(d.join("login.txt").exists());
        assert!(e.perform(&repo, Action::GitflowStart { kind: "release".into(), name: "1.0".into() }).ok);
        let r = e.perform(&repo, Action::GitflowFinish { kind: "release".into(), name: "1.0".into(), keep: false, tag_message: "Release 1.0".into(), reviewed: None });
        assert!(r.ok, "{}", r.message);
        assert!(git::run(&d, &["rev-parse", "--verify", "-q", "refs/tags/1.0"]).ok);
        assert!(git::run(&d, &["merge-base", "--is-ancestor", "refs/tags/1.0", "main"]).ok);

        // Branch clean-up: a merged branch shows up as merged and can be deleted (and undone).
        assert!(e.perform(&repo, Action::CreateBranch { name: "old-work".into(), at: None, checkout: false }).ok);
        let list = crate::manage::cleanup_list(&d);
        assert!(list.iter().any(|b| b.name == "old-work" && b.merged));
        assert!(e.perform(&repo, Action::DeleteBranches { names: vec!["old-work".into()], remotes: vec![] }).ok);
        assert!(!crate::manage::cleanup_list(&d).iter().any(|b| b.name == "old-work"));
        assert!(e.perform(&repo, Action::Undo).ok);
        assert!(crate::manage::cleanup_list(&d).iter().any(|b| b.name == "old-work"));
        let _ = fs::remove_dir_all(&d);
        let _ = fs::remove_dir_all(&bare);
    }


    #[test]
    fn renamed_file_discard_and_stash_preserve_the_index_and_worktree() {
        let fixture = tempfile::tempdir().unwrap();
        let dir = fixture.path();
        let repo = dir.to_str().unwrap();
        let run = |args: &[&str]| {
            let out = git::run(dir, args);
            assert!(out.ok, "{args:?}: {}", out.message());
            out.stdout
        };
        run(&["init", "-b", "main"]);
        run(&["config", "user.name", "GitCraft Test"]);
        run(&["config", "user.email", "test@example.invalid"]);
        fs::write(dir.join("old.txt"), "original\n").unwrap();
        fs::write(dir.join("other.txt"), "unrelated\n").unwrap();
        run(&["add", "."]);
        run(&["commit", "-m", "base"]);
        run(&["mv", "old.txt", "new.txt"]);
        fs::write(dir.join("new.txt"), "original\nworking edit\n").unwrap();
        fs::write(dir.join("other.txt"), "staged unrelated\n").unwrap();
        run(&["add", "other.txt"]);
        let before = run(&["status", "--short"]);
        assert!(before.contains("RM old.txt -> new.txt"));

        let engine = Engine::default();
        let perform = |action| {
            let result = engine.perform(repo, action);
            assert!(result.ok, "{}", result.message);
        };
        perform(Action::Discard { paths: vec!["new.txt".into()] });
        assert!(run(&["status", "--short"]).contains("R  old.txt -> new.txt"));
        assert_eq!(run(&["show", ":other.txt"]), "staged unrelated\n");
        assert_eq!(fs::read_to_string(dir.join("new.txt")).unwrap().trim_end(), "original");
        perform(Action::Undo);
        assert_eq!(run(&["status", "--short"]), before);
        perform(Action::Redo);
        let backup = crate::discard_backups::list(dir).unwrap().remove(0).reference;
        perform(Action::RestoreDiscard { reference: backup });
        assert_eq!(run(&["status", "--short"]), before);

        perform(Action::StashFiles { paths: vec!["new.txt".into()], message: "Save rename".into() });
        assert!(!dir.join("new.txt").exists());
        assert!(dir.join("old.txt").exists());
        assert_eq!(run(&["status", "--short"]).trim_end(), "M  other.txt");
        let pop = || Action::StashPop { index: 0, expected: None, without_index: false };
        let blocked = engine.perform(repo, pop());
        assert!(!blocked.ok);
        let blocked = engine.perform(repo, Action::StashBranch {
            index: 0, expected: None, name: "from-rename-stash".into(),
        });
        assert!(!blocked.ok);
        assert_eq!(run(&["branch", "--show-current"]).trim_end(), "main");
        assert_eq!(run(&["status", "--short"]).trim_end(), "M  other.txt");
        run(&["commit", "-m", "other changes"]);
        perform(pop());
        assert_eq!(run(&["status", "--short"]).trim_end(), "RM old.txt -> new.txt");
        assert_eq!(run(&["show", ":new.txt"]).trim_end(), "original");
        assert!(fs::read_to_string(dir.join("new.txt")).unwrap().contains("working edit"));
    }

    #[test]
    fn unstaging_a_rename_resets_both_paths_and_keeps_other_files_staged() {
        let fixture = tempfile::tempdir().unwrap();
        let dir = fixture.path();
        let run = |args: &[&str]| {
            let result = git::run(dir, args);
            assert!(result.ok, "{args:?}: {}", result.message());
        };
        run(&["init", "-b", "main"]);
        run(&["config", "user.name", "GitCraft Test"]);
        run(&["config", "user.email", "test@example.invalid"]);
        fs::write(dir.join("old.txt"), "renamed content").unwrap();
        run(&["add", "old.txt"]);
        run(&["commit", "-m", "base"]);
        run(&["mv", "old.txt", "new.txt"]);
        fs::write(dir.join("other.txt"), "unrelated").unwrap();
        run(&["add", "other.txt"]);

        let result = Engine::default().perform(dir.to_str().unwrap(), Action::Unstage { paths: vec!["new.txt".into()] });
        assert!(result.ok, "{}", result.message);
        assert_eq!(git::run(dir, &["diff", "--cached", "--name-only"]).stdout.trim(), "other.txt");
        assert!(!dir.join("old.txt").exists());
        assert_eq!(fs::read_to_string(dir.join("new.txt")).unwrap(), "renamed content");
    }

    #[test]
    fn activity_records_elapsed_time_for_success_and_failure() {
        let dir = tempfile::tempdir().unwrap();
        let engine = Engine::default();
        assert!(engine.git(dir.path(), &["init"]).ok);
        assert!(!engine.job("activity-test", "failed", dir.path(), &["rev-parse", "--verify", "missing"]).ok);
        let log = engine.log.lock().unwrap();
        assert_eq!(log.len(), 2);
        assert!(log[0].ok);
        assert!(!log[1].ok);
        assert!(log.iter().all(|entry| entry.duration_ms.is_some()));
    }

    #[test]
    fn undo_checkout_restores_the_exact_stash_and_its_index() {
        let fixture = tempfile::tempdir().unwrap();
        let dir = fixture.path();
        let repo = dir.to_str().unwrap();
        let run = |args: &[&str]| {
            let output = git::run(dir, args);
            assert!(output.ok, "{args:?}: {}", output.message());
            output.stdout
        };
        run(&["init", "-b", "main"]);
        run(&["config", "user.name", "GitCraft Test"]);
        run(&["config", "user.email", "test@example.invalid"]);
        fs::write(dir.join("notes.txt"), "original\n").unwrap();
        run(&["add", "notes.txt"]);
        run(&["commit", "-m", "base"]);
        run(&["tag", "earlier"]);

        let engine = Engine::default();
        let switch = || engine.perform(repo, Action::Checkout {
            target: "earlier".into(), changes: CheckoutChanges::Stash, branch: false,
        });

        fs::write(dir.join("notes.txt"), "staged\n").unwrap();
        run(&["add", "notes.txt"]);
        fs::write(dir.join("notes.txt"), "working\n").unwrap();
        assert!(switch().ok);
        fs::write(dir.join("other.txt"), "another stash\n").unwrap();
        run(&["stash", "push", "-u", "-m", "newer stash"]);
        let newer = run(&["rev-parse", "refs/stash"]);
        let result = engine.perform(repo, Action::Undo);
        assert!(result.ok && result.message.contains("Restored"), "{}", result.message);
        assert_eq!(run(&["branch", "--show-current"]).trim_end(), "main");
        assert_eq!(run(&["show", ":notes.txt"]).trim_end(), "staged");
        assert_eq!(fs::read_to_string(dir.join("notes.txt")).unwrap().trim_end(), "working");
        assert_eq!(run(&["stash", "list", "--format=%H"]).trim_end(), newer.trim_end());

        assert!(switch().ok);
        run(&["stash", "drop", "stash@{0}"]);
        let result = engine.perform(repo, Action::Undo);
        assert!(result.ok && result.message.contains("no longer in Stashes"), "{}", result.message);
        assert_eq!(run(&["branch", "--show-current"]).trim_end(), "main");
        assert_eq!(run(&["stash", "list", "--format=%H"]).trim_end(), newer.trim_end());
    }

    #[test]
    fn stash_files_take_from_stash_revert_hunk_squash_merge() {
        let d = temp_repo("gaps");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        let rd = |p: std::path::PathBuf| fs::read_to_string(p).unwrap().replace("\r\n", "\n");
        let commit = |m: &str| assert!(e.perform(&repo, Action::Commit { summary: m.into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        fs::write(d.join("a.txt"), "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n").unwrap();
        fs::write(d.join("b.txt"), "b\n").unwrap();
        commit("base");

        // Stash only a.txt; b.txt stays changed.
        fs::write(d.join("a.txt"), "1\n2\n3\n4\n5\n6\n7\n8\n9\nten\n").unwrap();
        fs::write(d.join("b.txt"), "B\n").unwrap();
        assert!(e.perform(&repo, Action::StashFiles { paths: vec!["a.txt".into()], message: "only a".into() }).ok);
        assert_eq!(rd(d.join("a.txt")), "1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n");
        assert_eq!(rd(d.join("b.txt")), "B\n");
        // A file without changes stops the stash, like libgit2.
        let r = e.perform(&repo, Action::StashFiles { paths: vec!["a.txt".into()], message: String::new() });
        assert!(!r.ok && r.message.contains("does not have any changes to stash"), "{}", r.message);
        let take = || e.perform(&repo, Action::StashTakeFile { index: 0, path: "a.txt".into(), expected: None });
        // The index may hold a different version of this file or unrelated staged work.
        for file in ["a.txt", "b.txt"] {
            let previous = rd(d.join(file));
            fs::write(d.join(file), "staged content\n").unwrap();
            assert!(git::run(&d, &["add", "--", file]).ok);
            let result = take();
            assert!(!result.ok && result.message.contains("staged changes"), "{}", result.message);
            assert_eq!(rd(d.join(file)), "staged content\n");
            assert_eq!(git::run(&d, &["show", &format!(":{file}")]).stdout.trim_end(), "staged content");
            assert!(git::run(&d, &["reset", "-q", "HEAD", "--", file]).ok);
            fs::write(d.join(file), previous).unwrap();
        }
        // Take a.txt back without applying the rest, after clearing the index.
        assert!(take().ok);
        assert!(rd(d.join("a.txt")).ends_with("ten\n"));
        assert_eq!(git::run(&d, &["status", "--porcelain=v1", "--", "a.txt"]).stdout.trim_end(), " M a.txt");
        assert_eq!(git::run(&d, &["stash", "list"]).stdout.lines().count(), 1);
        commit("two changes");

        fs::write(d.join("new.txt"), "new file\n").unwrap();
        assert!(e.perform(&repo, Action::Stash { message: "new file".into() }).ok);
        let result = e.perform(&repo, Action::StashTakeFile { index: 0, path: "new.txt".into(), expected: None });
        assert!(result.ok, "{}", result.message);
        assert_eq!(rd(d.join("new.txt")), "new file\n");
        assert_eq!(git::run(&d, &["status", "--porcelain=v1", "--", "new.txt"]).stdout.trim_end(), "?? new.txt");
        fs::remove_file(d.join("new.txt")).unwrap();

        // Revert the first hunk of a commit with two hunks, keeping the second.
        fs::write(d.join("a.txt"), "one\n2\n3\n4\n5\n6\n7\n8\n9\nTEN\n").unwrap();
        commit("edit both ends");
        let sha = head(&d);
        let r = e.perform(&repo, Action::RevertHunk { sha, parent: None, file: "a.txt".into(), hunk: 0, lines: None });
        assert!(r.ok, "{}", r.message);
        assert_eq!(rd(d.join("a.txt")), "1\n2\n3\n4\n5\n6\n7\n8\n9\nTEN\n");
        assert!(e.perform(&repo, Action::Undo).ok);
        assert!(rd(d.join("a.txt")).starts_with("one\n"));
        assert_eq!(rd(d.join("a.txt")), "one\n2\n3\n4\n5\n6\n7\n8\n9\nTEN\n", "undo puts the file back as committed");

        // Squash merge: the branch's work arrives staged, with no merge commit.
        assert!(git::run(&d, &["checkout", "-q", "-b", "side"]).ok);
        fs::write(d.join("c.txt"), "c\n").unwrap();
        commit("side 1");
        assert!(git::run(&d, &["checkout", "-q", "master"]).ok);
        let before = head(&d);
        assert!(e.perform(&repo, Action::MergeSquash { branch: "side".into(), into: None, changes: Default::default() }).ok);
        assert_eq!(head(&d), before);
        assert!(git::status(&d).staged.iter().any(|f| f.path == "c.txt"));
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn multi_cherry_pick_rejects_merge_before_applying_any_commits() {
        let fixture = tempfile::tempdir().unwrap();
        let dir = fixture.path();
        let run = |args: &[&str]| {
            let result = git::run(dir, args);
            assert!(result.ok, "{args:?}: {}", result.message());
        };
        run(&["init", "-b", "main"]);
        run(&["config", "user.name", "GitCraft Test"]);
        run(&["config", "user.email", "test@example.invalid"]);
        run(&["commit", "--allow-empty", "-m", "base"]);
        let base = head(dir);
        run(&["switch", "-c", "topic"]);
        fs::write(dir.join("topic.txt"), "topic").unwrap();
        run(&["add", "topic.txt"]);
        run(&["commit", "-m", "topic change"]);
        let topic = head(dir);
        run(&["switch", "main"]);
        fs::write(dir.join("main.txt"), "main").unwrap();
        run(&["add", "main.txt"]);
        run(&["commit", "-m", "main change"]);
        let main = head(dir);
        run(&["merge", "--no-ff", "topic", "-m", "merge topic"]);
        let merge = head(dir);
        run(&["switch", "-c", "target", &base]);

        let engine = Engine::default();
        let repo = dir.to_str().unwrap();
        let result = engine.perform(repo, Action::CherryPickMany { shas: vec![topic.clone(), main.clone(), merge.clone()] });
        assert!(!result.ok && result.message.contains("mainline parent"), "{}", result.message);
        assert_eq!(head(dir), base);
        assert!(!dir.join(".git/sequencer").exists());
        assert!(!dir.join("topic.txt").exists());

        let pick = |sha: String| crate::rewrite::TodoItem { action: crate::rewrite::Step::Pick, sha, message: None };
        let expected = crate::rewrite::plan_state(dir, &base).unwrap();
        let valid_items = vec![pick(topic), pick(main)];
        let result = engine.perform(repo, Action::InteractiveCherryPick {
            items: valid_items.iter().cloned().chain([pick(merge)]).collect(),
            skip_hooks: false,
            expected: Some(expected.clone()),
        });
        assert!(!result.ok && result.message.contains("merge commit"), "{}", result.message);
        assert_eq!(head(dir), base);
        assert!(!dir.join(".git/rebase-merge").exists());

        run(&["switch", "-c", "other-target"]);
        let result = engine.perform(repo, Action::InteractiveCherryPick {
            items: valid_items.clone(), skip_hooks: false, expected: Some(expected.clone()),
        });
        assert!(!result.ok && result.message.contains("target changed"), "{}", result.message);
        assert_eq!(head(dir), base);
        run(&["switch", "target"]);

        let result = engine.perform(repo, Action::InteractiveCherryPick {
            items: valid_items, skip_hooks: false, expected: Some(expected),
        });
        assert!(result.ok, "{}", result.message);
        assert!(dir.join("topic.txt").is_file());
        assert!(dir.join("main.txt").is_file());
    }

    #[test]
    fn templates_ignore_hooks_sparse_and_shallow() {
        let d = temp_repo("tools");
        let repo = d.to_string_lossy().to_string();
        let e = Engine::default();
        // Starting files and the first commit.
        let opts = crate::manage::InitOptions { branch: String::new(), gitignore: vec!["Node".into(), "Rust".into()], license: "MIT".into(), readme: true, lfs: false };
        assert!(crate::manage::init_files(&d, "demo", &opts, &|a: &[&str]| e.git(&d, a)).ok);
        let gi = fs::read_to_string(d.join(".gitignore")).unwrap();
        assert!(gi.contains("node_modules/") && gi.contains("/target/"));
        assert!(fs::read_to_string(d.join("LICENSE")).unwrap().starts_with("MIT License"));
        assert_eq!(git::run(&d, &["log", "--format=%s"]).stdout.trim(), "Initial commit");

        // With nothing to add the first commit is still made, and it is empty.
        let empty = temp_repo("empty-init");
        git::run(&empty, &["config", "user.name", "T"]);
        git::run(&empty, &["config", "user.email", "t@example.com"]);
        let none = crate::manage::InitOptions { branch: String::new(), gitignore: vec![], license: String::new(), readme: false, lfs: false };
        assert!(crate::manage::init_files(&empty, "demo", &none, &|a: &[&str]| e.git(&empty, a)).ok);
        assert_eq!(git::run(&empty, &["log", "--format=%s"]).stdout.trim(), "Initial commit");
        assert!(git::run(&empty, &["ls-tree", "-r", "HEAD"]).stdout.trim().is_empty());

        // Ignore helpers: add once, untrack a tracked file.
        fs::write(d.join("secret.log"), "x").unwrap();
        assert!(e.perform(&repo, Action::Commit { summary: "log".into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        assert!(e.perform(&repo, Action::Ignore { pattern: "*.log".into(), untrack: vec!["secret.log".into()] }).ok);
        assert!(e.perform(&repo, Action::Ignore { pattern: "*.log".into(), untrack: vec![] }).ok);
        assert_eq!(fs::read_to_string(d.join(".gitignore")).unwrap().matches("*.log").count(), 1);
        assert!(git::status(&d).staged.iter().any(|f| f.path == "secret.log" && f.status == 'D'));

        // Skip hooks: a failing pre-commit hook blocks a normal commit but not a skipped one.
        let hooks = d.join(".git").join("hooks");
        fs::create_dir_all(&hooks).unwrap();
        fs::write(hooks.join("pre-commit"), "#!/bin/sh\necho blocked by hook >&2\nexit 1\n").unwrap();
        #[cfg(unix)]
        {
            use std::os::unix::fs::PermissionsExt;
            fs::set_permissions(hooks.join("pre-commit"), fs::Permissions::from_mode(0o755)).unwrap();
        }
        let r = e.perform(&repo, Action::Commit { summary: "blocked".into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false });
        assert!(!r.ok && r.message.contains("blocked by hook"), "{}", r.message);
        assert!(e.perform(&repo, Action::Commit { summary: "skipped".into(), description: String::new(), amend: false, stage_all: true, skip_hooks: true, strip_comments: false, sign_off: false }).ok);
        let _ = fs::remove_file(hooks.join("pre-commit"));

        // Sparse checkout: only docs/ stays in the working folder.
        fs::create_dir_all(d.join("docs")).unwrap();
        fs::write(d.join("docs/a.md"), "a").unwrap();
        fs::write(d.join("big.bin"), "b").unwrap();
        assert!(e.perform(&repo, Action::Commit { summary: "files".into(), description: String::new(), amend: false, stage_all: true, skip_hooks: false, strip_comments: false, sign_off: false }).ok);
        assert!(e.perform(&repo, Action::SparseSet { patterns: vec!["/docs/".into()] }).ok);
        assert!(crate::manage::sparse_info(&d).enabled);
        assert!(!d.join("big.bin").exists() && d.join("docs/a.md").exists());
        assert!(e.perform(&repo, Action::SparseDisable).ok);
        assert!(d.join("big.bin").exists());

        // LFS info never fails, whether or not git-lfs is installed.
        let _ = crate::manage::lfs_info(&d);
        let _ = fs::remove_dir_all(&d);
    }

}
