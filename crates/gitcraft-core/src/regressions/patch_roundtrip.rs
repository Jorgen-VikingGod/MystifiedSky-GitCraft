use super::{Path, fixture, git, head};
use crate::extras::{apply_reviewed_patch, make_file_patch, make_patch, patch_paths, preview_patch_file};
use std::fs;

fn run(d: &Path, args: &[&str]) -> String {
    let out = git::run(d, args);
    assert!(out.ok, "{}", out.message());
    out.stdout
}

#[test]
fn file_and_working_exports_use_standard_prefixes_and_separate_revisions() {
    let folder = fixture("patch-prefix-");
    let d = folder.path();
    run(d, &["config", "diff.noprefix", "true"]);
    fs::write(d.join("HEAD"), "before\n").unwrap();
    run(d, &["add", "--", "HEAD"]);
    run(d, &["commit", "-qm", "file named HEAD"]);
    fs::write(d.join("HEAD"), "after\n").unwrap();
    for patch in [make_file_patch(d, "HEAD", false, false).unwrap(), make_patch(d, &[]).unwrap()] {
        assert_eq!(patch_paths(d, &patch).unwrap(), ["HEAD"]);
        assert!(String::from_utf8(patch).unwrap().contains("diff --git a/HEAD b/HEAD"));
    }
    run(d, &["config", "core.autocrlf", "true"]);
    fs::write(d.join("note.txt"), "one\ntwo\n").unwrap();
    let new_file = make_file_patch(d, "note.txt", false, true).unwrap();
    assert_eq!(patch_paths(d, &new_file).unwrap(), ["note.txt"]);
    assert!(String::from_utf8(new_file).unwrap().contains("+one\n+two\n"));
    assert!(make_file_patch(d, "missing", false, true).is_err());
}

#[test]
fn reviewed_mailbox_preserves_crlf_subject_and_empty_commit() {
    let folder = fixture("patch-series-");
    let d = folder.path();
    let base = head(d);
    run(d, &["config", "format.useAutoBase", "true"]);
    run(d, &["config", "diff.noprefix", "true"]);
    fs::write(d.join("crlf"), b"a\r\nb\r\n").unwrap();
    run(d, &["add", "crlf"]);
    run(d, &["commit", "-qm", "[UI] title"]);
    let nonempty = head(d);
    run(d, &["commit", "--allow-empty", "-qm", "empty"]);
    let tree = run(d, &["rev-parse", "HEAD^{tree}"]);
    let path = d.join("series.patch");
    fs::write(&path, make_patch(d, &[nonempty, head(d)]).unwrap()).unwrap();
    run(d, &["switch", "-qc", "import", &base]);
    let preview = preview_patch_file(d, &path).unwrap();
    assert!(preview.mailbox && preview.omitted_messages.is_empty());
    let out = apply_reviewed_patch(d, &path, preview.digest, &|args| git::run(d, args));
    assert!(out.ok, "{}", out.message());
    assert_eq!(run(d, &["rev-parse", "HEAD^{tree}"]), tree);
    assert_eq!(fs::read(d.join("crlf")).unwrap(), b"a\r\nb\r\n");
    assert_eq!(run(d, &["log", "-2", "--format=%B"]), "empty\n\n[UI] title\n\n");
    assert!(!d.join(".git/rebase-apply").exists());
}

#[test]
fn preview_shows_body_text_after_a_message_separator_beyond_the_excerpt() {
    let folder = fixture("patch-dashes-");
    let d = folder.path();
    let mut commits = Vec::new();
    for note in ["important", "also important"] {
        fs::write(d.join("file.txt"), note).unwrap();
        run(d, &["commit", "-qam", "body", "-m", &format!("{}\n---\n{note}", "hello\n".repeat(4300))]);
        commits.push(head(d));
    }
    let path = d.join("notes.patch");
    fs::write(&path, make_patch(d, &commits).unwrap()).unwrap();
    let preview = preview_patch_file(d, &path).unwrap();
    assert!(preview.excerpt_truncated);
    assert_eq!(preview.omitted_messages, ["---\nimportant", "---\nalso important"]);
}
