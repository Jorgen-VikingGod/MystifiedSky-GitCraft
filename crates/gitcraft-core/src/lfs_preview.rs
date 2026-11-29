//! Git LFS object metadata and explicit recovery of a single reviewed file.

use crate::{files, git};
use std::io::Read;
use std::path::{Path, PathBuf};

const POINTER_LIMIT: usize = 1024;

#[derive(Clone, Debug, PartialEq, Eq)]
pub(crate) struct Pointer {
    pub oid: String,
    pub size: u64,
}

pub(crate) fn parse(bytes: &[u8]) -> Option<Pointer> {
    if bytes.is_empty() || bytes.len() >= POINTER_LIMIT {
        return None;
    }
    let mut lines = std::str::from_utf8(bytes).ok()?.lines();
    match lines.next()? {
        "version https://git-lfs.github.com/spec/v1" | "version https://hawser.github.com/spec/v1" => {}
        _ => return None,
    }
    let oid_line = lines.find(|line| !line.starts_with("ext-"))?;
    let oid = oid_line.strip_prefix("oid sha256:")?;
    if !valid_oid(oid) {
        return None;
    }
    let size = lines.next()?.strip_prefix("size ")?.parse().ok()?;
    lines.next().is_none().then(|| Pointer { oid: oid.to_ascii_lowercase(), size })
}

fn valid_oid(oid: &str) -> bool {
    oid.len() == 64 && oid.bytes().all(|byte| byte.is_ascii_hexdigit())
}

fn working_file(dir: &Path, path: &str) -> Option<PathBuf> {
    let root = dir.canonicalize().ok()?;
    let file = files::repo_file(&root, path).ok()?;
    let actual = file.canonicalize().ok()?;
    (file == actual && actual.is_file()).then_some(actual)
}

fn pointer_bytes(dir: &Path, revision: &str, file: &str) -> Option<Vec<u8>> {
    if revision == git::WORKDIR {
        let mut input = std::fs::File::open(working_file(dir, file)?).ok()?.take(POINTER_LIMIT as u64);
        let mut bytes = Vec::with_capacity(POINTER_LIMIT);
        input.read_to_end(&mut bytes).ok()?;
        return Some(bytes);
    }
    files::repo_file(dir, file).ok()?;
    let spec = format!("{revision}:{file}");
    let spec = if revision == ":" { &spec[1..] } else { &spec };
    let result = crate::read_jobs::run_bytes(git::git_command(dir, &["cat-file", "blob", "--", spec]), POINTER_LIMIT, None);
    result.ok.then_some(result.stdout)
}

pub(crate) fn working_pointer(dir: &Path, file: &str) -> Option<Pointer> {
    parse(&pointer_bytes(dir, git::WORKDIR, file)?)
}

fn media_dir(dir: &Path) -> Option<PathBuf> {
    let env = git::run_limited(dir, &["lfs", "env"], 128 * 1024);
    env.ok.then_some(())?;
    env.stdout.lines()
        .find_map(|line| line.strip_prefix("LocalMediaDir="))
        .map(PathBuf::from)
        .filter(|path| path.is_absolute())
}

pub(crate) fn cached(dir: &Path, pointer: &Pointer) -> Option<bool> {
    let store = media_dir(dir)?;
    let oid = &pointer.oid;
    Some(std::fs::metadata(store.join(&oid[..2]).join(&oid[2..4]).join(oid))
        .is_ok_and(|metadata| metadata.is_file() && metadata.len() == pointer.size))
}

pub(crate) fn fetch(dir: &Path, revision: &str, file: &str, oid: &str) -> Result<(), String> {
    let bytes = pointer_bytes(dir, revision, file)
        .ok_or("Could not read the selected Git LFS pointer. Refresh the file and try again.")?;
    let pointer = parse(&bytes).filter(|pointer| pointer.oid == oid)
        .ok_or("The LFS pointer changed. Refresh the file and review the new object ID.")?;
    if cached(dir, &pointer) == Some(true) {
        return Ok(());
    }
    let mut command = git::git_command(dir, &["-c", "lfs.fetchinclude=", "-c", "lfs.fetchexclude=", "lfs", "smudge", "--", file]);
    command.env_remove("GIT_LFS_SKIP_SMUDGE");
    let output = crate::read_jobs::run_discarding_stdout(command, bytes, std::time::Duration::from_secs(300));
    if !output.ok {
        return Err(output.message());
    }
    if cached(dir, &pointer) == Some(true) {
        Ok(())
    } else {
        Err("Git LFS kept the pointer because it could not cache the object. Check the LFS endpoint and download settings.".into())
    }
}

fn anchored_pattern(file: &str) -> String {
    let mut pattern = String::from("/");
    let path = file.trim_end_matches(' ');
    for ch in path.chars() {
        if matches!(ch, '*' | '?' | '[' | ']' | '\\') {
            pattern.push('\\');
        }
        pattern.push(ch);
    }
    // A bare space at the end would be ignored by the Git LFS pattern parser.
    for _ in path.len()..file.len() {
        pattern.push_str("[ ]");
    }
    pattern
}

pub(crate) fn checkout(dir: &Path, file: &str, oid: &str) -> Result<(), String> {
    let pointer = working_pointer(dir, file).filter(|pointer| pointer.oid == oid)
        .ok_or("The working copy no longer has this pointer. Existing file content was kept.")?;
    let pointer_at = |revision| pointer_bytes(dir, revision, file).and_then(|bytes| parse(&bytes));
    if pointer_at(":").as_ref() != Some(&pointer) || pointer_at("HEAD").as_ref() != Some(&pointer) {
        return Err("The pointer differs from the current commit or staged version. Review the file before restoring it.".into());
    }
    if cached(dir, &pointer) != Some(true) {
        return Err("Download the Git LFS object before replacing its working copy pointer.".into());
    }
    let output = git::run(dir, &["lfs", "checkout", "--", &anchored_pattern(file)]);
    if !output.ok {
        return Err(output.message());
    }
    if working_file(dir, file).is_none() || working_pointer(dir, file).is_some() {
        return Err("Git LFS left the pointer in place. Check the repository's Git LFS tracking rules and try again.".into());
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn pointer_preview_requires_an_exact_object_id_and_valid_size() {
        let oid = "d".repeat(64);
        let text = format!("version https://git-lfs.github.com/spec/v1\noid sha256:{oid}\nsize 8192\n");
        assert_eq!(parse(text.as_bytes()), Some(Pointer { oid, size: 8192 }));
        assert!(parse(text.replace("8192", "-1").as_bytes()).is_none());
        assert!(parse(text.replace("sha256:", "sha1:").as_bytes()).is_none());
        assert!(parse(format!("{text}extra text\n").as_bytes()).is_none());
    }

    #[test]
    fn checkout_restores_only_the_reviewed_pointer_with_brackets_and_spaces() {
        let fixture = tempfile::tempdir().unwrap();
        let dir = fixture.path();
        if !crate::manage::git_lfs_available(dir) {
            return;
        }
        for args in [
            &["init", "-qb", "main"][..],
            &["config", "user.name", "LFS Fixture"],
            &["config", "user.email", "lfs@example.invalid"],
            &["config", "commit.gpgsign", "false"],
            &["lfs", "install", "--local"],
            &["lfs", "track", "*.lfs"],
        ] {
            let result = git::run(dir, args);
            assert!(result.ok, "{}", result.message());
        }
        let target = "assets/model [one].lfs";
        let neighbor = "assets/model o.lfs";
        std::fs::create_dir(dir.join("assets")).unwrap();
        std::fs::write(dir.join(target), b"first\0model").unwrap();
        std::fs::write(dir.join(neighbor), b"second\0model").unwrap();
        assert!(git::run(dir, &["add", "--all"]).ok);
        assert!(git::run(dir, &["commit", "-qm", "Track the two files"]).ok);
        let target_bytes = pointer_bytes(dir, "HEAD", target).expect("first pointer");
        let neighbor_bytes = pointer_bytes(dir, "HEAD", neighbor).expect("second pointer");
        let pointer = parse(&target_bytes).unwrap();
        assert_eq!(cached(dir, &pointer), Some(true));
        std::fs::write(dir.join(target), &target_bytes).unwrap();
        std::fs::write(dir.join(neighbor), &neighbor_bytes).unwrap();

        assert!(checkout(dir, target, &"0".repeat(64)).is_err());
        assert_eq!(std::fs::read(dir.join(target)).unwrap(), target_bytes);
        checkout(dir, target, &pointer.oid).unwrap();
        assert_eq!(std::fs::read(dir.join(target)).unwrap(), b"first\0model");
        assert_eq!(std::fs::read(dir.join(neighbor)).unwrap(), neighbor_bytes);
        assert!(git::run(dir, &["diff", "--cached", "--quiet"]).ok);
    }
}
