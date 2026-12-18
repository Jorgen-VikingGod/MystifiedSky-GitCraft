use super::{Action, Engine, Path, fixture, git, head};
use crate::actions::discard_snapshot;

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?} {}", out.message());
    out.stdout
}

fn compose(file: &str) -> Action {
    Action::ComposeCommits {
        commits: vec![crate::ai::ComposedCommit {
            summary: "compose".into(),
            description: String::new(),
            files: vec![file.into()],
        }],
        source: None,
    }
}

#[test]
fn compose_preserves_a_staged_rename_and_rejects_partial_staging() {
    let t = fixture("compose-rename");
    let d = t.path();
    let engine = Engine::default();
    let act = |a| engine.perform(d.to_str().unwrap(), a);
    run(d, &["mv", "file.txt", "new.txt"]);
    let result = act(compose("new.txt"));
    assert!(result.ok, "{}", result.message);
    assert!(!git::run(d, &["cat-file", "-e", "HEAD:file.txt"]).ok);
    assert_eq!(run(d, &["show", "HEAD:new.txt"]), "base\n");
    std::fs::write(d.join("new.txt"), "only staged").unwrap();
    run(d, &["add", "new.txt"]);
    std::fs::write(d.join("new.txt"), "later").unwrap();
    assert!(!act(compose("new.txt")).ok);
    assert_eq!(run(d, &["show", ":new.txt"]), "only staged");
    assert_eq!(std::fs::read_to_string(d.join("new.txt")).unwrap(), "later");
}

#[test]
fn compose_keeps_pending_merges_intact() {
    let t = fixture("compose-merge");
    let d = t.path();
    for branch in ["topic", "main"] {
        if branch == "topic" {
            run(d, &["switch", "-c", branch]);
        } else {
            run(d, &["switch", branch]);
        }
        std::fs::write(d.join("file.txt"), branch).unwrap();
        run(d, &["commit", "-qam", branch]);
    }
    assert!(!git::run(d, &["merge", "topic"]).ok);
    let stages = run(d, &["ls-files", "-u"]);
    assert!(
        !Engine::default()
            .perform(d.to_str().unwrap(), compose("file.txt"))
            .ok
    );
    assert_eq!(run(d, &["ls-files", "-u"]), stages);
    assert!(d.join(".git/MERGE_HEAD").exists());
}

#[test]
fn reviewed_actions_recheck_the_checkout_and_contents_under_lock() {
    let t = fixture("stale-work");
    let d = t.path();
    let e = Engine::default();
    let act = |a| e.perform(d.to_str().unwrap(), a);
    let before = head(d);
    let file = d.join("file.txt");
    std::fs::write(&file, "reviewed").unwrap();
    let files = vec!["file.txt".to_string()];
    let snapshot = discard_snapshot(d, None).unwrap();
    let delete = Action::DeleteReviewedFiles {
        snapshot: discard_snapshot(d, Some(&files)).unwrap(),
        files,
    };
    let reviewed = |action| Action::Reviewed {
        snapshot,
        action: Box::new(action),
    };
    let reset = reviewed(Action::Reset {
        sha: before.clone(),
        mode: "hard".into(),
    });
    let amend = reviewed(Action::Commit {
        summary: "amended".into(),
        description: String::new(),
        amend: true,
        stage_all: true,
        skip_hooks: false,
        strip_comments: false,
        sign_off: false,
    });
    run(d, &["switch", "-c", "same-tip"]);
    for action in [
        amend,
        reset.clone(),
        reviewed(compose("file.txt")),
        delete.clone(),
    ] {
        assert!(!act(action).ok);
        assert_eq!(head(d), before);
    }
    run(d, &["switch", "main"]);
    std::fs::write(&file, "new work").unwrap();
    assert!(!act(reset).ok);
    assert!(!act(delete.clone()).ok);
    assert!(!act(reviewed(compose("file.txt"))).ok);
    assert_eq!(std::fs::read_to_string(&file).unwrap(), "new work");
    std::fs::write(&file, "reviewed").unwrap();
    assert!(act(delete).ok);
    assert!(!file.exists());
}
