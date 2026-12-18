use super::{Action, Engine, Path, fixture, git, head};
use crate::{extras, rewrite};
use std::fs;

fn run(d: &Path, args: &[&str]) -> String {
    let out = git::run(d, args);
    assert!(out.ok, "{}", out.message());
    out.stdout
}

fn change(d: &Path, text: &str) {
    fs::write(d.join("file.txt"), format!("{text}\n")).unwrap();
    run(d, &["commit", "-qam", text]);
}

#[test]
fn editor_side_checks_the_displayed_stages_and_working_text() {
    let folder = fixture("conflict-choice-");
    let d = folder.path();
    for branch in ["red", "blue"] {
        run(d, &["switch", "-qc", branch, "main"]);
        change(d, branch);
    }
    run(d, &["switch", "-q", "main"]);
    change(d, "current");
    assert!(!git::run(d, &["merge", "red"]).ok);
    let engine = Engine::default();
    let choose = |info: &rewrite::ConflictInfo| engine.perform(&d.to_string_lossy(), Action::TakeReviewedSide {
        file: "file.txt".into(), side: "theirs".into(),
        stages: info.stages.clone(), expected: info.working_token.clone(),
    });
    let red = rewrite::conflict_info(d, "file.txt");
    run(d, &["merge", "--abort"]);
    assert!(!git::run(d, &["merge", "blue"]).ok);
    let blue = rewrite::conflict_info(d, "file.txt");
    let path = d.join("file.txt");
    // Isolate the stage check by putting the old markers back.
    fs::write(&path, red.working.as_ref().unwrap()).unwrap();
    assert!(!choose(&red).ok);
    fs::write(&path, "external resolution\n").unwrap();
    assert!(!choose(&blue).ok);
    assert_eq!(fs::read_to_string(&path).unwrap(), "external resolution\n");
    assert_eq!(run(d, &["ls-files", "-u", "-z"]), blue.stages);
    assert!(choose(&rewrite::conflict_info(d, "file.txt")).ok);
    assert_eq!(run(d, &["show", ":file.txt"]), "blue\n");
}

#[test]
fn submodule_choice_updates_only_the_gitlink() {
    let folder = fixture("conflict-submodule-");
    let d = folder.path();
    let base = head(d);
    change(d, "current");
    let current = head(d);
    run(d, &["switch", "-qc", "side", &base]);
    change(d, "incoming");
    let incoming = head(d);
    run(d, &["init", "-q", "lib"]);
    fs::write(d.join("lib/notes"), "local edits").unwrap();
    for (side, oid) in [("ours", &current), ("theirs", &incoming)] {
        let stages = format!("0 {base}\tlib\n160000 {base} 1\tlib\n160000 {current} 2\tlib\n160000 {incoming} 3\tlib\n");
        let update = crate::read_jobs::run_mutation(git::git_command(d, &["update-index", "--index-info"]), Some(stages.into_bytes()));
        assert!(update.ok, "{}", update.message());
        let choice = Action::TakeSide { paths: vec!["lib".into()], side: side.into() };
        let result = Engine::default().perform(&d.to_string_lossy(), choice);
        assert!(result.ok, "{}", result.message);
        assert_eq!(run(d, &["ls-files", "-s", "lib"]), format!("160000 {oid} 0\tlib\n"));
        assert_eq!(fs::read_to_string(d.join("lib/notes")).unwrap(), "local edits");
    }
}

#[test]
fn mailed_patch_conflict_names_the_current_branch_and_subject() {
    let folder = fixture("conflict-mailbox-");
    let d = folder.path();
    run(d, &["switch", "-qc", "side"]);
    change(d, "incoming subject");
    let patch = d.join("change.patch");
    fs::write(&patch, extras::make_patch(d, &[head(d)]).unwrap()).unwrap();
    run(d, &["switch", "-q", "main"]);
    change(d, "current");
    assert!(!git::run(d, &["am", "-3", "change.patch"]).ok);
    assert_eq!(rewrite::conflict_labels(d), ("main".into(), "incoming subject".into()));
}
