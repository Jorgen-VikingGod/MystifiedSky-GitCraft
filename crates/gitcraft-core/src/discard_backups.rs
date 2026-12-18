//! Keep recent file discards reachable independently of the in-memory Undo stack.
use crate::git;
use serde::Serialize;
use std::{path::Path, time::{SystemTime, UNIX_EPOCH}};

const PREFIX: &str = "refs/gitcraft/discards/";
const MAX_BACKUPS: usize = 50;
const RETENTION_SECONDS: u64 = 30 * 24 * 3600;
const FILE_RESTORE_SUBJECT: &str = "Auto stash before restore files";

#[derive(Serialize)]
pub struct DiscardBackup {
    pub reference: String,
    pub time: u64,
    pub subject: String,
}

fn identity(reference: &str) -> Option<(u64, &str)> {
    let (time, sha) = reference.strip_prefix(PREFIX)?.split_once('-')?;
    if !matches!(sha.len(), 40 | 64) || !sha.bytes().all(|byte| byte.is_ascii_hexdigit()) { return None; }
    Some((time.parse().ok()?, sha))
}

pub fn list(dir: &Path) -> Result<Vec<DiscardBackup>, String> {
    let result = git::run(dir, &["for-each-ref", "--sort=-refname", "--format=%(refname)%00%(subject)", PREFIX]);
    if !result.ok { return Err(result.message()); }
    Ok(result.stdout.lines().filter_map(|line| {
        let (reference, subject) = line.split_once('\0')?;
        Some(DiscardBackup { time: identity(reference)?.0, reference: reference.into(), subject: subject.into() })
    }).collect())
}

pub fn save(dir: &Path, oid: &str) -> git::GitOut {
    let time = SystemTime::now().duration_since(UNIX_EPOCH).unwrap_or_default().as_secs();
    let reference = format!("{PREFIX}{time:012}-{oid}");
    if identity(&reference).is_none() { return git::GitOut::failed(tr!("core-system-could-not-identify-the-discarded-changes")); }
    let result = git::run(dir, &["update-ref", &reference, oid]);
    if result.ok {
        for (index, entry) in list(dir).unwrap_or_default().into_iter().enumerate() {
            if index >= MAX_BACKUPS || time.saturating_sub(entry.time) > RETENTION_SECONDS {
                if let Some((_, expected)) = identity(&entry.reference) {
                    let _ = git::run(dir, &["update-ref", "-d", &entry.reference, expected]);
                }
            }
        }
    }
    result
}

/// Keep the stash and the checkout source together. A normal stash applies against HEAD,
/// but this backup needs to be recovered over the staged historical checkout.
pub fn save_before_file_restore(dir: &Path, stash: &str, source: &str, paths: &[&str]) -> git::GitOut {
    let files = match serde_json::to_string(paths) {
        Ok(files) => files,
        Err(error) => return git::GitOut::failed(&error.to_string()),
    };
    let tree = format!("{stash}^{{tree}}");
    let commit = git::run(dir, &["commit-tree", "--no-gpg-sign", &tree, "-p", stash, "-p", source, "-m", FILE_RESTORE_SUBJECT, "-m", &files]);
    if !commit.ok { return commit; }
    save(dir, commit.stdout.trim())
}

/// A path-limited stash can still contain the entire index in both
/// parents. Rebuild the two tracked trees against its base so applying
/// this backup never restores another path's staging state.
pub(crate) fn selected_snapshot(dir: &Path, stash: &str, paths: &[String]) -> Result<String,String> {
    let checked = |out: git::GitOut| if out.ok { Ok(out.stdout.trim().to_owned()) } else { Err(out.message()) };
    let parents = checked(git::run(dir,&["show","-s","--encoding=UTF-8","--format=%P",stash]))?;
    let mut parents = parents.split_whitespace();
    let base = parents.next().ok_or(tr!("core-system-this-discard-backup-is-no-longer"))?;
    let staged = parents.next().ok_or(tr!("core-system-this-discard-backup-is-no-longer"))?;
    let untracked = parents.next();
    let temp = tempfile::tempdir().map_err(|e| e.to_string())?;
    let index = temp.path().join("index");
    let env = [("GIT_INDEX_FILE",index.to_str().ok_or(tr!("core-system-the-temporary-index-path-is-not"))?)];
    let tree = |source: &str| -> Result<String, String> {
        checked(git::run_env(dir,&["read-tree",base],&env))?;
        let mut args = vec!["--literal-pathspecs","reset","-q",source,"--"];
        args.extend(paths.iter().map(String::as_str));
        checked(git::run_env(dir,&args,&env))?;
        checked(git::run_env(dir,&["write-tree"],&env))
    };
    let index_tree = tree(staged)?;
    let work_tree = tree(stash)?;
    let saved = checked(git::run(dir,&["commit-tree","--no-gpg-sign",&index_tree,"-p",base,"-m","Index before selected discard"]))?;
    let mut args = vec!["commit-tree","--no-gpg-sign",&work_tree,"-p",base,"-p",&saved];
    if let Some(oid) = untracked { args.extend(["-p",oid]); }
    args.extend(["-m","Auto stash before discard"]);
    checked(git::run(dir,&args))
}

pub fn restore(dir: &Path, reference: &str) -> git::GitOut {
    let Some((_, oid)) = identity(reference) else {
        return git::GitOut::failed(tr!("core-system-choose-a-gitcraft-discard-backup"));
    };
    let current = git::run(dir, &["show-ref", "--verify", "--hash", reference]);
    if !current.ok || current.stdout.trim() != oid {
        return git::GitOut::failed(tr!("core-system-this-discard-backup-is-no-longer"));
    }
    let metadata = git::run(dir, &["show", "-s", "--encoding=UTF-8", "--format=%s%n%b", oid]);
    if !metadata.ok { return metadata; }
    if let Some((FILE_RESTORE_SUBJECT, files)) = metadata.stdout.split_once('\n') {
        return restore_files(dir, oid, files);
    }
    apply(dir, oid)
}

/// Check every untracked destination before Git can merge any tracked edit.
/// Both the undo stack and backups restored after restart use this path.
pub(crate) fn apply(dir: &Path, oid: &str) -> git::GitOut {
    let root = git::repo_root(dir).unwrap_or_else(|| dir.to_path_buf());
    let dir = root.as_path();
    let selected = match without_duplicate_files(dir, oid) {
        Ok(selected) => selected,
        Err(error) => return git::GitOut::failed(&error),
    };
    if let Err(error) = crate::actions::Engine::check_restore_paths(dir, &selected, None) {
        return error;
    }
    git::run(dir, &["stash", "apply", "--index", "-q", &selected])
}

// For a staged deletion with a same-name untracked replacement, Git
// can put the replacement in both the working tree and third parent.
// Keep its working copy and staged deletion, omitting only the redundant
// untracked blob from a temporary stash. Never alter the saved backup.
fn without_duplicate_files(dir: &Path, oid: &str) -> Result<String, String> {
    let checked = |out: git::GitOut| if out.ok { Ok(out.stdout.trim().to_owned()) } else { Err(out.message()) };
    let parents = checked(git::run(dir, &["show", "-s", "--encoding=UTF-8", "--format=%P", oid]))?;
    let parents: Vec<_> = parents.split_whitespace().collect();
    let [base, index, extra] = parents.as_slice() else { return Ok(oid.into()); };
    let unreadable = || tr!("core-system-this-discard-backup-is-no-longer").to_string();
    let additions = crate::files::run_bytes(dir, &["diff-tree", "-r", "--no-commit-id", "--no-renames", "--diff-filter=A",
        "--name-only", "-z", index, oid]).ok_or_else(unreadable)?;
    if additions.is_empty() { return Ok(oid.into()); }
    let untracked = crate::files::run_bytes(dir, &["ls-tree", "-rz", "--name-only", extra]).ok_or_else(unreadable)?;
    let paths: std::collections::HashSet<_> = untracked.split(|&b| b == 0).collect();
    let overlap = additions.split(|&b| b == 0).filter(|path| !path.is_empty() && paths.contains(path))
        .map(|path| std::str::from_utf8(path).map_err(|_| unreadable())).collect::<Result<Vec<_>, _>>()?;
    if overlap.is_empty() { return Ok(oid.into()); }
    let mut compare = vec!["--literal-pathspecs", "diff", "--quiet", "--no-ext-diff", oid, extra, "--"];
    compare.extend_from_slice(&overlap);
    if !git::run(dir, &compare).ok {
        return Err(tr!("core-system-this-discard-backup-is-no-longer").into());
    }
    let temp = tempfile::tempdir().map_err(|e| e.to_string())?;
    let file = temp.path().join("index");
    let env = [("GIT_INDEX_FILE", file.to_str().ok_or(tr!("core-system-the-temporary-index-path-is-not"))?)];
    checked(git::run_env(dir, &["read-tree", extra], &env))?;
    let mut remove = vec!["--literal-pathspecs", "update-index", "--force-remove", "--"];
    remove.extend_from_slice(&overlap);
    checked(git::run_env(dir, &remove, &env))?;
    let tree = checked(git::run_env(dir, &["write-tree"], &env))?;
    let rest = checked(git::run(dir, &["commit-tree", "--no-gpg-sign", &tree, "-m", "Auto stash before discard"]))?;
    checked(git::run(dir, &["commit-tree", "--no-gpg-sign", &format!("{oid}^{{tree}}"),
        "-p", base, "-p", index, "-p", &rest, "-m", "Auto stash before discard"]))
}

fn restore_files(dir: &Path, reference: &str, files: &str) -> git::GitOut {
    let Ok(paths) = serde_json::from_str::<Vec<String>>(files) else {
        return git::GitOut::failed(tr!("core-system-could-not-read-the-files-in"));
    };
    if paths.is_empty() {
        return git::GitOut::failed(tr!("core-system-there-are-no-files-in-this"));
    }
    let run = |args: &[&str]| {
        let args: Vec<_> = std::iter::once("--literal-pathspecs").chain(args.iter().copied())
            .chain(std::iter::once("--")).chain(paths.iter().map(String::as_str)).collect();
        git::run(dir, &args)
    };
    let source = format!("{reference}^2");
    let stash = format!("{reference}^1");
    let base = format!("{stash}^1");
    let index = format!("{stash}^2");
    let untracked = format!("{stash}^3");
    let index_matches = |tree: &str| run(&["diff", "--cached", "--quiet", "--no-ext-diff", tree]).ok;
    let baseline = if index_matches(&source) { Some(&source) } else if index_matches(&base) { Some(&base) } else { None };
    let Some(baseline) = baseline.filter(|_| run(&["diff", "--quiet", "--no-ext-diff"]).ok) else {
        return git::GitOut::failed(tr!("core-system-the-files-have-changed-since-the"));
    };
    // Untracked files must not be in the recovered index. Read their paths before changing it.
    // A selected rename has only the base and index parents.
    let parents = git::run(dir, &["show", "-s", "--encoding=UTF-8", "--format=%P", &stash]);
    if !parents.ok { return parents; }
    let others = if parents.stdout.split_whitespace().nth(2).is_some() {
        let output = run(&["ls-tree", "-r", "-z", "--name-only", &untracked]);
        if !output.ok { return output; }
        output.stdout
    } else { String::new() };
    let untracked_paths: Vec<_> = others.split_terminator('\0').collect();
    // If the historical checkout has already been undone, a new untracked file could be
    // where the backup needs to write. Refuse before updating any of the files.
    let tracked = run(&["ls-files", "-z"]);
    if !tracked.ok { return tracked; }
    let tracked: std::collections::HashSet<_> = tracked.stdout.split('\0').collect();
    if paths.iter().any(|path| !tracked.contains(path.as_str()) && dir.join(path).symlink_metadata().is_ok()) {
        return git::GitOut::failed(tr!("core-system-an-untracked-file-would-be-overwritten"));
    }
    let recover = || {
        // Restore data first while the checkout's index entries still identify deleted paths.
        let work = run(&["restore", "--worktree", "--source", &stash]);
        if !work.ok { return work; }
        if !untracked_paths.is_empty() {
            let mut args = vec!["--literal-pathspecs", "restore", "--worktree", "--source", &untracked, "--"];
            args.extend(untracked_paths);
            let work = git::run(dir, &args);
            if !work.ok { return work; }
        }
        run(&["restore", "--staged", "--source", &index])
    };
    let result = recover();
    if !result.ok {
        // A failed index write leaves the index intact. Put the working files back too so
        // the operation can be retried from the same checkout.
        let rollback = run(&["restore", "--worktree", "--source", baseline]);
        if !rollback.ok {
            return git::GitOut::failed(&tr!("core-system-could-not-reset-the-working-files", message = result.message(), detail = rollback.message()));
        }
    }
    result
}
