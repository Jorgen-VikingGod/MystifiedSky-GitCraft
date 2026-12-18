//! Review linked worktrees and remove individual stale registrations safely.

use crate::git;
use std::fs;
use std::io::{self, ErrorKind};
use std::path::{Component, Path, PathBuf};

pub enum RemovalState {
    Locked,
    MissingFolder,
    MissingLink,
    Connected(git::WorkStatus),
}

/// Inspect the selected linked worktree before presenting removal choices.
pub fn review_removal(repo: &Path, path: &str) -> Result<(git::Worktree, RemovalState), String> {
    let target = repo.join(path);
    let worktree = git::try_worktrees(repo)?.into_iter().skip(1)
        .find(|worktree| same_path(Path::new(&worktree.path), &target))
        .ok_or(tr!("core-system-this-linked-worktree-is-no-longer"))?;
    let root = Path::new(&worktree.path);
    let state = if worktree.locked {
        RemovalState::Locked
    } else if worktree.prunable {
        if missing(root).map_err(|err| err.to_string())? { RemovalState::MissingFolder } else { RemovalState::MissingLink }
    } else {
        force_removal_path(repo, &worktree.path)?;
        RemovalState::Connected(git::try_status(root)?)
    };
    Ok((worktree, state))
}

pub enum CreationCheck {
    Ready(String),
    Existing { path: String, message: String, openable: bool },
}

/// An existing-branch worktree must attach to a local head. Passing an unchecked
/// name to Git can instead resolve a tag or a revision and silently detach HEAD.
pub(crate) fn existing_branch<'a>(repo: &Path, branch: &'a str) -> Result<&'a str, String> {
    let name = branch.strip_prefix("refs/heads/").unwrap_or(branch);
    if name.starts_with('-') || !git::run(repo, &["show-ref", "--verify", "--quiet", &format!("refs/heads/{name}")]).ok {
        return Err(tr!("core-git-local-branch-no-longer-exists", branch = name));
    }
    Ok(name)
}

/// Check the destination and branch before asking Git to create the worktree.
pub fn review_creation(repo: &Path, path: &str, branch: &str, new_branch: bool) -> Result<CreationCheck, String> {
    if path.is_empty() || branch.is_empty() || branch.starts_with('-') {
        return Err(tr!("core-system-choose-a-worktree-folder-and-enter").into());
    }
    let target = std::path::absolute(repo.join(path)).map_err(|err| err.to_string())?;
    let local_branch = branch.strip_prefix("refs/heads/").unwrap_or(branch);
    for worktree in git::try_worktrees(repo)? {
        let same_folder = same_path(Path::new(&worktree.path), &target);
        if same_folder || (!new_branch && worktree.has_branch(local_branch)) {
            let openable = !worktree.prunable && Path::new(&worktree.path).is_dir();
            let message = if same_folder {
                tr!("core-system-the-folder-already-has-a-worktree", path = worktree.path)
            } else {
                tr!("core-system-is-already-checked-out-at", branch = branch, path = worktree.path)
            };
            return Ok(CreationCheck::Existing { path: worktree.path, message, openable });
        }
    }
    match fs::read_dir(&target) {
        Ok(mut entries) => {
            if entries.next().is_some() {
                return Err(tr!("core-system-the-folder-already-contains-files-choose", path = target.display()));
            }
        }
        Err(err) if err.kind() == ErrorKind::NotFound => {}
        Err(err) => return Err(tr!("core-system-could-not-use", path = target.display(), error = err)),
    }
    if new_branch {
        let name = git::run(repo, &["check-ref-format", "--branch", branch]);
        if !name.ok || name.stdout.trim() != branch {
            return Err(tr!("core-system-enter-a-valid-name-for-the").into());
        }
        if git::run(repo, &["show-ref", "--verify", "--quiet", &format!("refs/heads/{branch}")]).ok {
            return Err(tr!("core-system-the-branch-already-exists-choose-the", branch = branch));
        }
    } else {
        existing_branch(repo, branch)?;
    }
    Ok(CreationCheck::Ready(target.to_string_lossy().into_owned()))
}

fn lexical_path(path: &Path) -> PathBuf {
    let mut normalized = PathBuf::new();
    for part in path.components() {
        match part {
            Component::ParentDir => { normalized.pop(); }
            Component::CurDir => {}
            _ => normalized.push(part.as_os_str()),
        }
    }
    normalized
}

pub(crate) fn same_path(a: &Path, b: &Path) -> bool {
    // Git can expand an existing folder's Windows short name when it lists worktrees.
    if let (Ok(a), Ok(b)) = (a.canonicalize(), b.canonicalize()) {
        return a == b;
    }
    let (a, b) = (lexical_path(a), lexical_path(b));
    if cfg!(windows) {
        a.as_os_str().eq_ignore_ascii_case(b.as_os_str())
    } else {
        a == b
    }
}

fn missing(path: &Path) -> io::Result<bool> {
    match path.symlink_metadata() {
        Ok(_) => Ok(false),
        Err(error) if error.kind() == ErrorKind::NotFound => Ok(true),
        Err(error) => Err(error),
    }
}

fn registered_link(entry: &Path) -> io::Result<PathBuf> {
    let target = fs::read_to_string(entry.join("gitdir"))?;
    // Newer Git versions can store the link relative to its administrative directory.
    Ok(entry.join(target.trim_end_matches(['\r', '\n'])))
}

/// Recheck both sides of the Git link before allowing recursive removal.
pub(crate) fn force_removal_path(dir: &Path, path: &str) -> Result<String, String> {
    let changed = || tr!("core-system-the-worktree-is-locked-disconnected-or").to_string();
    let target = dir.join(path);
    let worktree = git::try_worktrees(dir)?.into_iter().skip(1).find(|worktree| {
        same_path(Path::new(&worktree.path), &target)
    }).ok_or_else(changed)?;
    let root = Path::new(&worktree.path);
    let link = root.join(".git");
    if worktree.locked || worktree.prunable || !root.is_absolute()
        || !link.symlink_metadata().is_ok_and(|meta| meta.is_file())
    {
        return Err(changed());
    }
    let git_path = |dir: &Path, args: &[&str]| {
        let output = git::run(dir, args);
        output.ok.then(|| fs::canonicalize(output.stdout.trim_end_matches(['\r', '\n'])).ok()).flatten()
    };
    let common = git_path(dir, &["rev-parse", "--path-format=absolute", "--git-common-dir"]).ok_or_else(changed)?;
    let admin = git_path(root, &["rev-parse", "--absolute-git-dir"]).ok_or_else(changed)?;
    if admin.parent() != Some(common.join("worktrees").as_path())
        || !registered_link(&admin).is_ok_and(|registered| same_path(&registered, &link))
    {
        return Err(changed());
    }
    Ok(worktree.path)
}

/// Git's prune command removes all eligible entries. Detach only the selected entry,
/// identified by its pointer back to the worktree, and leave its working folder alone.
pub(crate) fn forget_stale(dir: &Path, worktree: &git::Worktree) -> Result<(), String> {
    let common = git::run(dir, &["rev-parse", "--path-format=absolute", "--git-common-dir"]);
    if !common.ok {
        return Err(common.message());
    }
    forget_entry(Path::new(common.stdout.trim()), worktree).map_err(|error| {
        tr!("core-system-could-not-remove-the-stale-worktree", error = error)
    })
}

fn forget_entry(common: &Path, worktree: &git::Worktree) -> io::Result<()> {
    let storage = common.join("worktrees");
    let canonical_common = common.canonicalize()?;
    let canonical_storage = storage.canonicalize()?;
    if canonical_storage != canonical_common.join("worktrees") {
        return Err(io::Error::other(tr!("core-system-the-worktree-registry-is-outside-the")));
    }
    let link = Path::new(&worktree.path).join(".git");
    if !worktree.prunable || worktree.locked || !link.is_absolute() || !missing(&link)? {
        return Err(io::Error::other(tr!("core-system-the-worktree-is-locked-or-its")));
    }

    let mut matched = None;
    for entry in fs::read_dir(&storage)? {
        let entry = entry?;
        if !entry.file_type()?.is_dir() {
            continue;
        }
        let path = entry.path();
        let target = match registered_link(&path) {
            Ok(target) => target,
            Err(error) if error.kind() == ErrorKind::NotFound => continue,
            Err(error) => return Err(error),
        };
        if !same_path(&target, &link) {
            continue;
        }
        let canonical = path.canonicalize()?;
        if matched.is_some() || canonical != canonical_storage.join(entry.file_name()) {
            return Err(io::Error::other(tr!("core-system-the-worktree-registration-is-ambiguous-or")));
        }
        matched = Some(path);
    }
    let path = matched.ok_or_else(|| io::Error::other(tr!("core-system-gits-registration-for-this-folder-could")))?;
    let quarantine = tempfile::Builder::new().prefix("gitcraft-removed-worktree-").tempdir_in(&canonical_common)?;
    if !missing(&link)? || !missing(&path.join("locked"))? || !missing(&path.join("index.lock"))?
        || !same_path(&registered_link(&path)?, &link)
    {
        return Err(io::Error::other(tr!("core-system-the-worktree-was-reconnected-or-locked")));
    }
    // Moving the verified entry out of the registry removes it atomically. The temporary
    // directory only owns Git administrative files, even if the old folder contains edits.
    fs::rename(path, quarantine.path().join("registration"))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn preflight_distinguishes_live_and_stale_worktrees() {
        let fixture = tempfile::tempdir().unwrap();
        let path = fixture.path();
        let main = path.join("main");
        let linked = path.join("linked checkout");
        let linked_name = linked.to_str().unwrap();
        fs::create_dir(&main).unwrap();
        let run = |args: &[&str]| {
            let output = git::run(&main, args);
            assert!(output.ok, "{}", output.message());
        };
        run(&["init", "-b", "main"]);
        run(&["-c", "user.name=Test", "-c", "user.email=test@example.invalid", "-c", "commit.gpgsign=false", "commit", "--allow-empty", "-m", "base"]);
        assert!(matches!(review_creation(&main, linked_name, "topic", true), Ok(CreationCheck::Ready(_))));
        run(&["worktree", "add", "-b", "topic", linked_name]);
        // Review the registered path, which may use a different Windows spelling.
        let trees = git::try_worktrees(&main).unwrap();
        let linked_name = &trees[1].path;
        let other = path.join("other").to_string_lossy().into_owned();
        let duplicate = review_creation(&main, &other, "topic", false).unwrap();
        assert!(matches!(duplicate, CreationCheck::Existing { path, openable: true, .. } if same_path(Path::new(&path), &linked)));
        assert!(review_creation(&main, &other, "topic", true).is_err());
        assert!(review_creation(&main, &other, "missing", false).is_err());
        assert!(!git::run(&main, &["worktree", "add", "--", &other, "missing"]).ok);
        assert!(matches!(review_removal(&main, linked_name).unwrap().1, RemovalState::Connected(status) if status == git::WorkStatus::default()));
        fs::write(linked.join("draft.txt"), "keep").unwrap();
        assert!(matches!(review_removal(&main, linked_name).unwrap().1, RemovalState::Connected(status) if status.unstaged.iter().any(|file| file.status == '?')));
        run(&["worktree", "lock", linked_name]);
        assert!(matches!(review_removal(&main, linked_name).unwrap().1, RemovalState::Locked));
        run(&["worktree", "unlock", linked_name]);
        fs::remove_file(linked.join(".git")).unwrap();
        assert!(matches!(review_removal(&main, linked_name).unwrap().1, RemovalState::MissingLink));
        assert!(matches!(review_creation(&main, linked_name, "topic", false), Ok(CreationCheck::Existing { openable: false, .. })));
        fs::rename(&linked, path.join("backup")).unwrap();
        assert!(matches!(review_removal(&main, linked_name).unwrap().1, RemovalState::MissingFolder));
        assert!(path.join("backup").join("draft.txt").is_file());
    }
}
