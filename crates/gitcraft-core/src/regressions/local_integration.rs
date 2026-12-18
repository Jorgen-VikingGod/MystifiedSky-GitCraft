use super::{Action, Engine, Path, fixture, git, head};

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?} {}", out.message());
    out.stdout.trim_end().to_owned()
}
fn write(d: &Path, file: &str, text: &str) {
    std::fs::write(d.join(file), text).unwrap();
}
fn merge(squash: bool) -> Action {
    if squash {
        Action::MergeSquash {
            branch: "refs/heads/topic".into(),
            into: None,
            changes: Default::default(),
        }
    } else {
        Action::Merge {
            branch: "refs/heads/topic".into(),
            into: None,
            changes: Default::default(),
        }
    }
}
fn rebase() -> Action {
    Action::Rebase {
        onto: "refs/heads/topic".into(),
        branch: None,
        changes: Default::default(),
    }
}
fn ff() -> Action {
    Action::FastForward {
        branch: "main".into(),
        to: "refs/heads/topic".into(),
    }
}

#[test]
fn protect_ignored_before_integration_restore_and_bisect() {
    let t = fixture("local-ignored");
    let d = t.path();
    let base = head(d);
    run(d, &["switch", "-c", "topic"]);
    write(d, "private", "tracked");
    run(d, &["add", "private"]);
    run(d, &["commit", "-qm", "middle"]);
    run(d, &["switch", "-c", "bad"]);
    run(d, &["rm", "private"]);
    run(d, &["commit", "-qm", "tip"]);
    let bad = head(d);
    run(d, &["switch", "main"]);
    write(d, ".git/info/exclude", "private\n");
    write(d, "private", "secret");
    let e = Engine::default();
    for action in [
        merge(false),
        merge(true),
        rebase(),
        ff(),
        Action::RestoreFiles {
            sha: "topic".into(),
            paths: vec!["private".into()],
        },
        Action::Bisect {
            mode: "start".into(),
            commit: Some(bad),
            good: Some(base.clone()),
        },
    ] {
        let result = e.perform(d.to_str().unwrap(), action.clone());
        assert!(!result.ok, "{action:?} {}", result.message);
        assert_eq!(head(d), base);
        assert_eq!(
            std::fs::read_to_string(d.join("private")).unwrap(),
            "secret"
        );
        assert!(!d.join(".git/BISECT_START").exists());
    }
    std::fs::remove_file(d.join("private")).unwrap();
    assert!(e.perform(d.to_str().unwrap(), ff()).ok);
}

#[test]
fn autostash_conflict_is_not_a_clean_integration() {
    for action in [merge(false), rebase()] {
        let t = fixture("autostash-conflict");
        let d = t.path();
        run(d, &["config", "merge.autoStash", "true"]);
        run(d, &["switch", "-c", "topic"]);
        write(d, "file.txt", "incoming\n");
        run(d, &["commit", "-qam", "update"]);
        run(d, &["switch", "main"]);
        write(d, "file.txt", "local\n");
        let result = Engine::default().perform(d.to_str().unwrap(), action);
        assert!(!result.ok);
        assert!(!run(d, &["ls-files", "-u"]).is_empty());
        assert!(!run(d, &["stash", "list"]).is_empty());
    }
}

#[test]
fn checkout_and_fast_forward_use_the_exact_branch() {
    let t = fixture("branch-identity");
    let d = t.path();
    let e = Engine::default();
    let act = |a| e.perform(d.to_str().unwrap(), a);
    run(d, &["tag", "main"]);
    run(d, &["tag", "topic"]);
    run(d, &["switch", "-c", "topic"]);
    write(d, "file.txt", "new\n");
    run(d, &["commit", "-qam", "advance"]);
    let target = head(d);
    run(d, &["switch", "main"]);
    assert!(act(ff()).ok);
    assert_eq!(head(d), target);
    run(d, &["branch", "refs/heads/topic", "HEAD~"]);
    let result = act(Action::Checkout {
        target: "refs/heads/topic".into(),
        changes: Default::default(),
        branch: true,
    });
    assert!(result.ok, "{}", result.message);
    assert_eq!(
        run(d, &["symbolic-ref", "HEAD"]),
        "refs/heads/refs/heads/topic"
    );
    assert_ne!(head(d), target);
}

#[test]
fn cherry_pick_continue_is_undoable_and_default_target_cannot_be_shadowed() {
    let t = fixture("conflict-refs");
    let d = t.path();
    let e = Engine::default();
    let act = |a| e.perform(d.to_str().unwrap(), a);
    run(d, &["switch", "-c", "topic"]);
    write(d, "file.txt", "topic\n");
    run(d, &["commit", "-qam", "topic"]);
    run(d, &["tag", "main"]);
    run(d, &["switch", "main"]);
    write(d, "file.txt", "main\n");
    run(d, &["commit", "-qam", "main"]);
    run(d, &["switch", "topic"]);
    let before = head(d);
    assert_eq!(
        crate::extras::conflict_check(d, None).files,
        vec!["file.txt"]
    );
    assert!(!git::run(d, &["cherry-pick", "refs/heads/main"]).ok);
    write(d, "file.txt", "resolved\n");
    run(d, &["add", "file.txt"]);
    let result = act(Action::Sequencer {
        operation: "cherry-pick".into(),
        command: "continue".into(),
        expected: None,
    });
    assert!(result.ok, "{}", result.message);
    assert_ne!(head(d), before);
    assert!(act(Action::Undo).ok);
    assert_eq!(head(d), before);
}

#[test]
fn finished_merge_does_not_claim_later_drafts_or_backups() {
    let t = fixture("merge-finished");
    let d = t.path();
    let e = Engine::default();
    let act = |a| e.perform(d.to_str().unwrap(), a);
    run(d, &["branch", "topic"]);
    run(d, &["config", "core.commentChar", ";"]);
    write(
        d,
        ".git/MERGE_MSG",
        "subject\n\n# keep\n; Conflicts:\n; file.txt\n",
    );
    assert_eq!(
        crate::rewrite::merge_message(d).as_deref(),
        Some("subject\n\n# keep")
    );
    std::fs::remove_file(d.join(".git/MERGE_MSG")).unwrap();
    write(d, "file.txt", "mine");
    run(d, &["add", "file.txt"]);
    let result = act(merge(true));
    assert!(gitcraft_l10n::is_message!(
        &result.message,
        "core-git-squash-already-merged"
    ));
    assert_eq!(run(d, &["show", ":file.txt"]), "mine");
    assert!(crate::prefs::orig_cleanup_candidates(d).is_empty());
    write(d, "late.orig", "mine");
    assert!(
        act(Action::Commit {
            summary: "later".into(),
            description: String::new(),
            amend: false,
            stage_all: false,
            skip_hooks: false,
            strip_comments: false,
            sign_off: false
        })
        .ok
    );
    assert!(crate::prefs::delete_orig_files(d).is_empty());
    assert!(d.join("late.orig").exists());
}

#[test]
fn stage_includes_old_path_for_intent_to_add_rename() {
    let t = fixture("stage-rename");
    let d = t.path();
    std::fs::rename(d.join("file.txt"), d.join("next.txt")).unwrap();
    run(d, &["add", "-N", "next.txt"]);
    assert!(
        git::try_status(d)
            .unwrap()
            .unstaged
            .iter()
            .any(|f| f.status == 'R')
    );
    let result = Engine::default().perform(
        d.to_str().unwrap(),
        Action::Stage {
            paths: vec!["next.txt".into()],
        },
    );
    assert!(result.ok, "{}", result.message);
    assert_eq!(run(d, &["ls-files"]), "next.txt");
}
