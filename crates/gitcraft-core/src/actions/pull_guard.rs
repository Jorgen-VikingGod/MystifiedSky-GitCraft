use super::{repo_ignores_case, valid_undo_oid};
use crate::{files, git};
use std::collections::BTreeMap;
use std::path::{Path, PathBuf};

fn cannot_check() -> git::GitOut {
    git::GitOut::failed(tr!("core-git-pull-could-not-check-fetched-paths"))
}

pub(super) fn protect_stash_cleanup(dir: &Path, head: &str) -> Result<(), git::GitOut> {
    // Creating a stash restores tracked paths from HEAD. A deleted file can
    // already have been replaced by an ignored directory in the working tree.
    let restored = files::run_bytes(dir, &["diff", "--no-ext-diff", "--no-renames", "--diff-filter=DT",
        "--ignore-submodules=dirty", "--name-only", "-z", head, "--"]).ok_or_else(cannot_check)?;
    if restored.is_empty() { return Ok(()); }
    IgnoredPaths::read(dir)?.check(dir, &restored)?;
    // ls-files --directory can omit an ignored directory whose exact
    // name is still tracked as a file. Check only those replacements
    // without collapsing directories, avoiding a scan of all ignored files.
    for path in records(&restored) {
        if !occupied(dir, path)? { continue; }
        let path = std::str::from_utf8(path).map_err(|_| cannot_check())?;
        let ignored = files::run_bytes(dir, &["--literal-pathspecs", "ls-files", "--others", "--ignored",
            "--exclude-standard", "-z", "--", path]).ok_or_else(cannot_check)?;
        let collision = records(&ignored).next();
        if let Some(file) = collision {
            return Err(collision_error(file));
        }
    }
    Ok(())
}

pub(super) fn protect_integration(
    dir: &Path,
    before: &str,
    heads: &[String],
    replay_from: Option<&str>,
    fast_forward: bool,
    disable_directory_renames: bool,
) -> Result<(), git::GitOut> {
    let ignored = IgnoredPaths::read(dir)?;
    if ignored.paths.is_empty() {
        return Ok(());
    }
    let incoming = &heads[0];
    if let Some(from) = replay_from {
        ignored.check_tree(dir, before, incoming)?;
        let range = format!("{from}..{before}");
        let replay = files::run_bytes(dir, &["log", "--format=", "--name-only", "--no-renames", "--diff-filter=AMT", "-m", "-z", &range])
            .ok_or_else(cannot_check)?;
        ignored.check(dir, &replay)?;
        // Directory renames can relocate additions during a replay, including
        // additions removed again by a later commit. Stop if such a relocation
        // could affect an ignored directory that we cannot model in advance.
        let directories = git::run(dir, &["config", "--bool", "--get", "merge.directoryRenames"]);
        if !disable_directory_renames && directories.stdout.trim() != "false" {
            let base = git::run(dir, &["merge-base", before, incoming]);
            if !base.ok { return Err(cannot_check()); }
            let incoming_changes = files::run_bytes(dir, &["diff-tree", "--no-commit-id", "-r", "-M", "-l0", "--diff-filter=R",
                "--name-status", "-z", base.stdout.trim(), incoming]).ok_or_else(cannot_check)?;
            let local_changes = files::run_bytes(dir, &["log", "--format=", "-m", "-M", "-l0", "--diff-filter=R", "--name-status", "-z", &range])
                .ok_or_else(cannot_check)?;
            ignored.check_relocations(dir, &incoming_changes, || Ok(replay))?;
            ignored.check_relocations(dir, &local_changes, || {
                files::run_bytes(dir, &["diff-tree", "--no-commit-id", "-r", "--no-renames", "--diff-filter=AMT",
                    "--name-only", "-z", base.stdout.trim(), incoming]).ok_or_else(cannot_check)
            })?;
        }
    } else if !fast_forward && heads.len() == 1 {
        // Only the merged tree is checked out. For example, an upstream
        // file left unchanged by Git does not undo a local deletion.
        let args = crate::extras::merge_tree_args(dir, &["--no-messages", before, incoming]);
        let preview = git::run(dir, &args.iter().map(String::as_str).collect::<Vec<_>>());
        let tree = preview.stdout.lines().next().filter(|oid| valid_undo_oid(oid)).ok_or_else(cannot_check)?;
        ignored.check_tree(dir, before, tree)?;
    } else {
        for head in heads {
            ignored.check_tree(dir, before, head)?;
        }
    }
    Ok(())
}

pub(super) struct IgnoredPaths {
    // Git collapses ignored directories. Keep their trailing slash to
    // distinguish them from individual files with the same prefix.
    paths: BTreeMap<Vec<u8>, Vec<u8>>,
    fold_case: bool,
}

impl IgnoredPaths {
    pub(super) fn read(dir: &Path) -> Result<Self, git::GitOut> {
        let output = files::run_bytes(dir, &["ls-files", "--others", "--ignored", "--exclude-standard", "--directory",
            "--no-empty-directory", "-z"]).ok_or_else(cannot_check)?;
        let fold_case = repo_ignores_case(dir);
        let paths = records(&output).map(|path| (normalized(path.strip_suffix(b"/").unwrap_or(path), fold_case), path.to_vec())).collect();
        Ok(Self { paths, fold_case })
    }

    pub(super) fn is_empty(&self) -> bool {
        self.paths.is_empty()
    }

    pub(super) fn check_tree(&self, dir: &Path, before: &str, after: &str) -> Result<(), git::GitOut> {
        let paths = files::run_bytes(dir, &["diff-tree", "--no-commit-id", "-r", "--no-renames", "--diff-filter=AMT",
            "--name-only", "-z", before, after]).ok_or_else(cannot_check)?;
        self.check(dir, &paths)
    }

    pub(super) fn check(&self, dir: &Path, candidates: &[u8]) -> Result<(), git::GitOut> {
        for candidate in records(candidates) {
            let path = normalized(candidate, self.fold_case);
            let collision = self.paths.get(&path).or_else(|| self.beneath(&path));
            if let Some(file) = collision {
                return Err(collision_error(file));
            }
            for end in path.iter().enumerate().filter_map(|(i, byte)| (*byte == b'/').then_some(i)) {
                if let Some(file) = self.paths.get(&path[..end]) {
                    // An addition inside a wholly ignored directory is safe
                    // when the destination and any blocking parents are absent.
                    if !file.ends_with(b"/") || occupied(dir, candidate)? {
                        return Err(collision_error(file));
                    }
                    break;
                }
            }
        }
        Ok(())
    }

    fn beneath(&self, path: &[u8]) -> Option<&Vec<u8>> {
        let mut prefix = path.to_vec();
        prefix.push(b'/');
        self.paths.range(prefix.clone()..).next()
            .filter(|(name, _)| name.starts_with(&prefix)).map(|(_, name)| name)
    }

    fn check_relocations(&self, dir: &Path, changes: &[u8], opposite_paths: impl FnOnce() -> Result<Vec<u8>, git::GitOut>) -> Result<(), git::GitOut> {
        let mut fields = records(changes);
        let mut root_destinations = Vec::new();
        while let Some(status) = fields.next() {
            let Some(old) = fields.next() else { return Err(cannot_check()); };
            let Some(new) = fields.next() else { return Err(cannot_check()); };
            if !status.trim_ascii().starts_with(b"R") { return Err(cannot_check()); }
            let source = parent(old);
            let destination = parent(new);
            // A file moved out of the root does not move a source directory.
            if source.is_empty() || source == destination { continue; }
            if destination.is_empty() {
                root_destinations.push(source);
                continue;
            }
            for path in [old, new] {
                let root = path.split(|byte| *byte == b'/').next().unwrap_or_default();
                let root = normalized(root, self.fold_case);
                let affected = self.paths.get(&root).or_else(|| self.beneath(&root));
                if let Some(ignored) = affected {
                    return Err(git::GitOut::failed(&tr!("core-git-pull-could-not-check-rebase-directory-rename",
                        file = String::from_utf8_lossy(ignored))));
                }
            }
        }
        if !root_destinations.is_empty() {
            // When a directory moves into the root, only paths contributed by
            // the opposite side under the old directory can follow it.
            let paths = opposite_paths()?;
            for source in root_destinations {
                for path in records(&paths) {
                    if let Some(relative) = path.strip_prefix(source).and_then(|suffix| suffix.strip_prefix(b"/")) {
                        self.check(dir, relative)?;
                    }
                }
            }
        }
        Ok(())
    }
}

fn records(output: &[u8]) -> impl Iterator<Item = &[u8]> {
    output.split(|byte| *byte == 0).filter(|path| !path.is_empty())
}

fn normalized(path: &[u8], fold_case: bool) -> Vec<u8> {
    if !fold_case { return path.to_vec(); }
    match std::str::from_utf8(path) {
        Ok(path) => path.to_lowercase().into_bytes(),
        Err(_) => path.to_ascii_lowercase(),
    }
}

fn parent(path: &[u8]) -> &[u8] {
    path.iter().rposition(|byte| *byte == b'/').map_or(b"", |end| &path[..end])
}

fn collision_error(path: &[u8]) -> git::GitOut {
    git::GitOut::failed(&tr!("core-git-ignored-path-collision", file = String::from_utf8_lossy(path)))
}

fn occupied(dir: &Path, path: &[u8]) -> Result<bool, git::GitOut> {
    #[cfg(unix)]
    let path = Path::new(std::ffi::OsStr::from_bytes(path));
    #[cfg(unix)]
    use std::os::unix::ffi::OsStrExt;
    #[cfg(not(unix))]
    let path = Path::new(std::str::from_utf8(path).map_err(|_| cannot_check())?);
    let mut current = PathBuf::from(dir);
    let mut components = path.components().peekable();
    while let Some(std::path::Component::Normal(part)) = components.next() {
        current.push(part);
        match current.symlink_metadata() {
            Ok(meta) if meta.is_dir() && components.peek().is_some() => {}
            Ok(meta) if meta.is_dir() => return Ok(current.read_dir().map_err(|_| cannot_check())?.next().is_some()),
            Ok(_) => return Ok(true),
            Err(error) if error.kind() == std::io::ErrorKind::NotFound => return Ok(false),
            Err(_) => return Err(cannot_check()),
        }
    }
    Err(cannot_check())
}
/// Bisect can check out any intermediate revision, including a file
/// that has disappeared again by the bad tip.
pub(super) fn protect_bisect(dir: &Path, start: Option<(&str, &str)>, reset: Option<&str>) -> Result<(), git::GitOut> {
    let root = git::repo_root(dir).ok_or_else(cannot_check)?;
    let dir = root.as_path();
    let ignored = IgnoredPaths::read(dir)?;
    if ignored.is_empty() { return Ok(()); }
    if let Some(target) = reset {
        let branch = format!("refs/heads/{target}");
        let reference = if git::run(dir, &["show-ref", "--verify", "--quiet", &branch]).ok { branch.as_str() } else { target };
        return ignored.check_tree(dir, "HEAD", reference);
    }
    let mut refs = Vec::new();
    let (bad, good) = if let Some((bad, good)) = start {
        (bad, vec![good])
    } else {
        let list = git::run(dir, &["for-each-ref", "--format=%(objectname)", "refs/bisect/good-*"]);
        if !list.ok { return Err(list); }
        refs.extend(list.stdout.lines().map(str::to_owned));
        ("refs/bisect/bad", refs.iter().map(String::as_str).collect())
    };
    ignored.check_tree(dir, "HEAD", bad)?;
    let mut args = vec!["log", "--root", "--format=", "--no-renames", "--name-only", "-m", "-z", bad, "--not"];
    args.extend(good);
    args.push("--");
    let changes = files::run_bytes(dir, &args).ok_or_else(cannot_check)?;
    ignored.check(dir, &changes)
}
