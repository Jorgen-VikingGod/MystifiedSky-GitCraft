use super::{Action, Engine, Path, fixture, git, head};
use crate::files::{self, PatchOp};
use std::fs;

fn run(dir: &Path, args: &[&str]) -> String {
    let output = git::run(dir, args);
    assert!(output.ok, "{}", output.message());
    output.stdout
}

fn base(dir: &Path, text: &str) {
    fs::write(dir.join("f"), text).unwrap();
    run(dir, &["add", "f"]);
    run(dir, &["commit", "-qm", "original"]);
}

#[test]
fn selected_hunk_uses_the_correct_copy_of_a_repeated_block() {
    let folder = fixture("hunk-repeat-");
    let d = folder.path();
    let blocks = "start\n1\n2\n3\nold\n4\n5\n6\nend\n".repeat(2);
    let first = blocks.replacen("old", "new", 1);
    base(d, &format!("head\n{blocks}"));
    fs::write(d.join("f"), format!("head\n{}{first}", "insert\n".repeat(9))).unwrap();
    let options = git::DiffOptions { context: 1, ..Default::default() };
    let expected = git::file_diff_with(d, &git::DiffSource::Unstaged, "f", false, None, &options);
    files::apply_part_checked(d, "f", false, PatchOp::Stage, 1, None, &expected, &options).unwrap();
    assert_eq!(run(d, &["show", ":f"]), format!("head\n{first}"));
    run(d, &["reset", "-q", "--", "f"]);
    let stash = files::stash_hunk(d, "f", 1, None, &expected, &options);
    assert!(stash.ok, "{}", stash.message());
    assert_eq!(run(d, &["show", "stash:f"]), format!("head\n{first}"));
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), format!("head\n{}{blocks}", "insert\n".repeat(9)));
}

#[test]
fn line_selection_in_a_deleted_file_keeps_the_unselected_lines() {
    let folder = fixture("hunk-deleted-");
    let d = folder.path();
    base(d, "first\nsecond\nthird\n");
    fs::remove_file(d.join("f")).unwrap();
    files::apply_part(d, "f", false, PatchOp::Stage, 0, Some(&[1])).unwrap();
    assert_eq!(run(d, &["show", ":f"]), "first\nthird\n");
    assert!(!d.join("f").exists());
}

#[test]
fn unstaging_text_keeps_the_staged_executable_bit() {
    let folder = fixture("hunk-mode-");
    let d = folder.path();
    base(d, "old\n");
    fs::write(d.join("f"), "new\n").unwrap();
    run(d, &["add", "--chmod=+x", "f"]);
    files::apply_part(d, "f", false, PatchOp::Unstage, 0, None).unwrap();
    assert!(run(d, &["ls-files", "-s", "f"]).starts_with("100755 "));
    assert_eq!(run(d, &["show", ":f"]), "old\n");
}

#[test]
fn untracked_diff_checks_the_final_newline() {
    let folder = fixture("hunk-newline-");
    let d = folder.path();
    let current = || git::file_diff(d, &git::DiffSource::Unstaged, "f", true, None);
    fs::write(d.join("f"), "first\nsecond").unwrap();
    let before = current();
    fs::write(d.join("f"), "first\nsecond\n").unwrap();
    assert_ne!(before, current());
    assert!(files::apply_part_checked(d, "f", true, PatchOp::Stage, 0, Some(&[1]), &before, &Default::default()).is_err());
    assert!(run(d, &["ls-files", "f"]).is_empty());
}

#[test]
fn undo_redo_require_the_same_checkout_and_exact_position() {
    let folder = fixture("hunk-undo-");
    let d = folder.path();
    let repo = d.to_string_lossy();
    let engine = Engine::default();
    let block = "same\n1\n2\n3\nold\n4\n5\n6\ntail\n";
    base(d, block);
    let edited = block.replace("old", "discarded");
    fs::write(d.join("f"), &edited).unwrap();
    let action = Action::Patch {
        file: "f".into(), untracked: false, op: PatchOp::Discard, hunk: 0, lines: None,
        expected: git::file_diff(d, &git::DiffSource::Unstaged, "f", false, None),
        options: Default::default(),
    };
    assert!(engine.perform(&repo, action).ok);
    run(d, &["switch", "-qc", "topic"]);
    assert!(!engine.perform(&repo, Action::Undo).ok);
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), block);
    run(d, &["switch", "-q", "main"]);
    let moved = format!("{}{block}", block.replace("old", "changed"));
    fs::write(d.join("f"), &moved).unwrap();
    assert!(!engine.perform(&repo, Action::Undo).ok);
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), moved);
    fs::write(d.join("f"), block).unwrap();
    assert!(engine.perform(&repo, Action::Undo).ok);
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), edited);
    run(d, &["switch", "-q", "topic"]);
    assert!(!engine.perform(&repo, Action::Redo).ok);
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), edited);
}

#[test]
fn committed_hunk_reverts_and_replays_in_a_crlf_checkout() {
    let folder = fixture("hunk-crlf-");
    let d = folder.path();
    let repo = d.to_string_lossy();
    let engine = Engine::default();
    run(d, &["config", "core.autocrlf", "true"]);
    let initial = "one\r\n\r\nold\r\n\r\nthree\r\n";
    let modified = initial.replace("old", "new");
    base(d, initial);
    base(d, &modified);
    let result = engine.perform(&repo, Action::RevertHunk {
        file: "f".into(), sha: head(d), parent: None, hunk: 0, lines: None, options: Default::default(),
    });
    assert!(result.ok, "{}", result.message);
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), initial);
    assert!(engine.perform(&repo, Action::Undo).ok);
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), modified);
    assert!(engine.perform(&repo, Action::Redo).ok);
    assert_eq!(fs::read_to_string(d.join("f")).unwrap(), initial);
}
