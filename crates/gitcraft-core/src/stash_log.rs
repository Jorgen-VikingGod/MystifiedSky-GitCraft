use crate::git;
use std::fs::{self, File};
use std::io::Write;
use std::path::{Path, PathBuf};

struct StashRefLock {
    path: PathBuf,
    file: Option<File>,
}

impl Drop for StashRefLock {
    fn drop(&mut self) {
        drop(self.file.take());
        let _ = fs::remove_file(&self.path);
    }
}

pub(crate) fn rename_stash(dir: &Path, index: usize, selected: Option<&str>, message: &str) -> Result<(), String> {
    let message = message.split_whitespace().collect::<Vec<_>>().join(" ");
    if message.contains('\0') {
        return Err(tr!("core-system-the-stash-message-contains-an-invalid").into());
    }
    let message = if message.is_empty() { "Created via git stash store" } else { &message };

    let git_path = |name: &str| {
        let out = git::run(dir, &["rev-parse", "--path-format=absolute", "--git-path", name]);
        if !out.ok { return Err(out.message()); }
        let path = PathBuf::from(out.stdout.trim_end_matches(['\r', '\n']));
        if !path.is_absolute() { return Err(tr!("core-system-git-could-not-resolve-the-stash").into()); }
        Ok(path)
    };
    let reflog = git_path("logs/refs/stash")?;
    if !reflog.symlink_metadata().is_ok_and(|meta| meta.is_file()) {
        return Err(tr!("core-system-this-repository-does-not-have-a").into());
    }
    // Files-backend Git writers lock refs/stash before updating its reflog.
    let lock_path = git_path("refs/stash")?.with_extension("lock");
    let file = File::options().write(true).create_new(true).open(&lock_path)
        .map_err(|error| tr!("core-system-could-not-lock-the-stash-list", error = error))?;
    let _lock = StashRefLock { path: lock_path, file: Some(file) };
    let expected = git::run(dir, &["rev-parse", "--verify", &format!("stash@{{{index}}}")]);
    if !expected.ok { return Err(tr!("core-system-that-stash-no-longer-exists").into()); }
    if selected.is_some_and(|oid| expected.stdout.trim() != oid) {
        return Err(tr!("core-system-the-selected-stash-moved-refresh-and").into());
    }
    let data = fs::read(&reflog).map_err(|error| error.to_string())?;
    let Some(before) = data.strip_suffix(b"\n") else {
        return Err(tr!("core-system-the-stash-log-is-incomplete").into());
    };
    let Some(record) = before.rsplit(|byte| *byte == b'\n').nth(index) else {
        return Err(tr!("core-system-that-stash-no-longer-exists").into());
    };
    let start = record.as_ptr() as usize - data.as_ptr() as usize;
    let Some(tab) = record.iter().position(|byte| *byte == b'\t') else {
        return Err(tr!("core-system-the-stash-log-entry-has-no").into());
    };
    let recorded_oid = record[..tab].split(|byte| *byte == b' ').nth(1);
    if recorded_oid != Some(expected.stdout.trim().as_bytes()) {
        return Err(tr!("core-system-the-stash-order-changed-refresh-and").into());
    }
    // Only inspect the prefix. A legacy subject may not be UTF-8, and the
    // original branch bytes must survive even if they are not UTF-8 either.
    let old = &record[tab + 1..];
    let prefix_len = old.windows(2).position(|pair| pair == b": ").map_or(0, |end| {
        let prefix = String::from_utf8_lossy(&old[..end + 2]);
        if git::Stash::origin_and_message(&prefix).0.is_some() { end + 2 } else { 0 }
    });
    let mut output = tempfile::NamedTempFile::new_in(reflog.parent().expect("resolved file has a parent"))
        .map_err(|error| error.to_string())?;
    output.as_file().set_permissions(fs::metadata(&reflog).map_err(|error| error.to_string())?.permissions())
        .map_err(|error| error.to_string())?;
    output.write_all(&data[..start + tab + 1 + prefix_len]).and_then(|_| output.write_all(message.as_bytes()))
        .and_then(|_| output.write_all(&data[start + record.len()..]))
        .and_then(|_| output.as_file().sync_all())
        .map_err(|error| error.to_string())?;
    output.persist(&reflog).map_err(|error| error.to_string())?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::actions::{Action, Engine};

    #[test]
    fn editing_the_oldest_stash_keeps_each_ref_and_position() {
        let fixture = tempfile::tempdir().unwrap();
        let dir = fixture.path();
        let run = |args: &[&str]| {
            let out = git::run(dir, args);
            assert!(out.ok, "{args:?}: {}", out.message());
            out.stdout
        };
        run(&["init", "-b", "main"]);
        run(&["config", "user.name", "GitCraft Test"]);
        run(&["config", "user.email", "test@example.invalid"]);
        fs::write(dir.join("file.txt"), "base").unwrap();
        run(&["add", "file.txt"]);
        run(&["commit", "-m", "base"]);
        for i in 1..=3 {
            fs::write(dir.join("file.txt"), format!("stash data {i}")).unwrap();
            run(&["stash", "push", "-m", &format!("entry {i}")]);
        }
        let path = dir.join(".git/logs/refs/stash");
        let mut bytes = fs::read(&path).unwrap();
        let offset = bytes.windows(7).position(|part| part == b"entry 1").unwrap();
        bytes[offset] = 0xe9;
        fs::write(path, bytes).unwrap();
        let before = run(&["stash", "list", "--format=%H"]);
        let old = before.lines().last().unwrap().to_owned();
        let result = Engine::default().perform(dir.to_str().unwrap(), Action::StashRename {
            index: 2, expected: Some(old), message: "renamed oldest".into(),
        });
        assert!(result.ok, "{}", result.message);
        assert_eq!(run(&["stash", "list", "--format=%H"]), before);
        let names = run(&["stash", "list", "--format=%gs"]);
        assert_eq!(names.lines().collect::<Vec<_>>(), ["On main: entry 3", "On main: entry 2", "On main: renamed oldest"]);
        assert_eq!(run(&["show", "stash@{2}:file.txt"]), "stash data 1");
    }
}
