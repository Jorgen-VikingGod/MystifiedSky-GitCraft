use super::{fixture, head, git, Action, Engine, Path};

fn run(dir: &Path, args: &[&str]) -> String {
    let result = git::run(dir, args);
    assert!(result.ok, "{args:?} {}", result.message());
    result.stdout.trim_end().to_owned()
}

#[test]
fn bulk_actions_preserve_conflict_stages_and_pending_resolution() {
    let t = fixture("guard-merge");
    let dir = t.path();
    let e = Engine::default();
    let act = |a| e.perform(dir.to_str().unwrap(), a);
    let file = dir.join("file.txt");
    for branch in ["topic", "main"] {
        if branch == "topic" {
            run(dir, &["switch", "-c", branch]);
        } else {
            run(dir, &["switch", branch]);
        }
        std::fs::write(&file, branch).unwrap();
        run(dir, &["commit", "-qam", branch]);
    }
    assert!(!git::run(dir, &["merge", "topic"]).ok);
    let stages = run(dir, &["ls-files", "-u"]);
    let merge = run(dir, &["rev-parse", "--verify", "MERGE_HEAD"]);
    std::fs::write(dir.join("extra"), "work").unwrap();
    for a in [Action::UnstageAll, Action::StageAll] {
        assert!(!act(a).ok);
        assert_eq!(run(dir, &["ls-files", "-u"]), stages);
        assert_eq!(run(dir, &["rev-parse", "--verify", "MERGE_HEAD"]), merge);
    }
    std::fs::write(&file, "resolved").unwrap();
    run(dir, &["add", "file.txt"]);
    std::fs::write(&file, "later").unwrap();
    for a in [Action::DiscardAll, Action::StashFiles { paths: vec!["file.txt".into()], message: String::new() }] {
        assert!(!act(a).ok);
        assert_eq!(run(dir, &["show", ":file.txt"]), "resolved");
        assert_eq!(std::fs::read_to_string(&file).unwrap(), "later");
        assert_eq!(run(dir, &["rev-parse", "--verify", "MERGE_HEAD"]), merge);
    }
}

#[test]
fn undo_preserves_an_index_only_edit_and_can_retry() {
    for mode in ["mixed", "ff", "rebase"] {
        let t = fixture("guard-index");
        let dir = t.path();
        let e = Engine::default();
        let act = |a| e.perform(dir.to_str().unwrap(), a);
        let first = head(dir);
        run(dir, &["switch", "-c", "topic"]);
        std::fs::write(dir.join("another"), "new").unwrap();
        run(dir, &["add", "another"]);
        run(dir, &["commit", "-qm", "next"]);
        if mode != "mixed" { run(dir, &["switch", "main"]); }
        let a = match mode {
            "mixed" => Action::Reset { mode: "mixed".into(), sha: first },
            "ff" => Action::FastForward { branch: "main".into(), to: "topic".into() },
            _ => Action::Rebase { onto: "topic".into(), branch: None, changes: Default::default() },
        };
        assert!(act(a).ok);
        let after = head(dir);
        std::fs::write(dir.join("file.txt"), "index only").unwrap();
        run(dir, &["add", "file.txt"]);
        std::fs::write(dir.join("file.txt"), "base\n").unwrap();
        assert!(!act(Action::Undo).ok, "{mode}");
        assert_eq!(run(dir, &["show", ":file.txt"]), "index only");
        assert_eq!(head(dir), after);
        run(dir, &["restore", "--staged", "file.txt"]);
        assert!(act(Action::Undo).ok);
        assert_ne!(head(dir), after);
    }
}

#[test]
fn replaying_a_hard_reset_protects_ignored_files() {
    let t = fixture("guard-ignored");
    let dir = t.path();
    let e = Engine::default();
    let first = head(dir);
    std::fs::write(dir.join("local"), "tracked").unwrap();
    run(dir, &["add", "local"]);
    run(dir, &["commit", "-qm", "next"]);
    let act = |a| e.perform(dir.to_str().unwrap(), a);
    assert!(act(Action::Reset { mode: "hard".into(), sha: first }).ok);
    std::fs::write(dir.join(".git/info/exclude"), "local\n").unwrap();
    std::fs::write(dir.join("local"), "private").unwrap();
    assert!(!act(Action::Undo).ok);
    assert_eq!(std::fs::read_to_string(dir.join("local")).unwrap(), "private");
    std::fs::remove_file(dir.join("local")).unwrap();
    assert!(act(Action::Undo).ok);
}
#[test]
fn branch_history_keeps_implicit_settings_and_refuses_to_erase_new_tracking() {
    let t = fixture("guard-branch");
    let dir = t.path();
    let e = Engine::default();
    let act = |a| e.perform(dir.to_str().unwrap(), a);
    run(dir, &["branch", "old"]);
    let file = dir.join(".git/config");
    let config = std::fs::read_to_string(&file).unwrap();
    std::fs::write(file, format!("{config}\n[branch \"old\"]\n\trebase\n")).unwrap();
    assert!(act(Action::DeleteBranch { name: "old".into() }).ok);
    assert!(act(Action::Undo).ok);
    assert_eq!(run(dir, &["config", "--bool", "branch.old.rebase"]), "true");
    assert!(act(Action::CreateBranch { name: "new".into(), at: None, checkout: false }).ok);
    run(dir, &["branch", "--set-upstream-to=main", "new"]);
    assert!(!act(Action::Undo).ok);
    assert_eq!(run(dir, &["rev-parse", "new@{upstream}"]), head(dir));
}

#[test]
fn rebase_limits_changes_to_current_branch_and_keeps_redo_when_unchanged() {
    let t = fixture("guard-rebase");
    let dir = t.path();
    let e = Engine::default();
    let act = |a| e.perform(dir.to_str().unwrap(), a);
    run(dir, &["config", "rebase.updateRefs", "true"]);
    run(dir, &["branch", "topic"]);
    std::fs::write(dir.join("other"), "main").unwrap();
    run(dir, &["add", "other"]);
    run(dir, &["commit", "-qm", "other"]);
    run(dir, &["switch", "topic"]);
    std::fs::write(dir.join("file.txt"), "topic").unwrap();
    run(dir, &["commit", "-qam", "topic"]);
    let lower = head(dir);
    run(dir, &["branch", "lower"]);
    run(dir, &["commit", "--allow-empty", "-qm", "tip"]);
    let tip = head(dir);
    let rebase = |onto: &str| act(Action::Rebase { onto: onto.into(), branch: None, changes: Default::default() });
    assert!(rebase("main").ok);
    assert_eq!(run(dir, &["rev-parse", "lower"]), lower);
    assert!(act(Action::Undo).ok);
    assert_eq!(head(dir), tip);
    assert!(rebase("lower").ok);
    assert!(act(Action::Redo).ok);
    assert_ne!(head(dir), tip);
}
