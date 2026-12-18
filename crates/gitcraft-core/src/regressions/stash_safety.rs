use super::{fixture, head};
use crate::actions::{Action, Engine};
use crate::git;
use std::{fs, path::Path};

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?} {}", out.message());
    out.stdout.trim_end().to_owned()
}

fn clone(dir: &Path) -> tempfile::TempDir {
    let local = tempfile::tempdir().unwrap();
    let url = url::Url::from_file_path(dir).unwrap();
    run(local.path(), &["clone", "-c", "core.autocrlf=false", url.as_str(), "."]);
    run(local.path(), &["config", "user.name", "Test"]);
    run(local.path(), &["config", "user.email", "test@example.com"]);
    local
}

fn index_only(dir: &Path) {
    fs::write(dir.join("file.txt"), "only in index\n").unwrap();
    run(dir, &["add", "file.txt"]);
    fs::write(dir.join("file.txt"), "base\n").unwrap();
}

#[test]
fn pull_preserves_index_only_content_for_automatic_and_confirmed_stashes() {
    for automatic in [true, false] {
        let remote = fixture("pull-staged");
        let local = clone(remote.path());
        let dir = local.path();
        run(remote.path(), &["commit", "--allow-empty", "-m", "incoming"]);
        index_only(dir);
        let action = if automatic {
            Action::Pull { mode: "rebase".into(), autostash: Some(true) }
        } else {
            Action::StashAndPull { mode: "rebase".into(), initialize_submodules: false, review: None }
        };
        let result = Engine::default().perform(dir.to_str().unwrap(), action);
        assert!(result.ok, "{}", result.message);
        assert_eq!(head(dir), head(remote.path()));
        assert_eq!(run(dir, &["show", ":file.txt"]), "only in index");
        assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "base\n");
    }
}

#[test]
fn pop_keeps_index_only_content_on_index_refusal() {
    let folder = fixture("pop-staged");
    let dir = folder.path();
    index_only(dir);
    run(dir, &["stash", "push"]);
    fs::write(dir.join("file.txt"), "other\n").unwrap();
    run(dir, &["commit", "-am", "other"]);
    let result = Engine::default().perform(dir.to_str().unwrap(), Action::StashPop {
        index: 0, expected: None, without_index: false,
    });
    assert!(result.message.contains("stash"), "{}", result.message);
    assert_eq!(run(dir, &["show", "stash@{0}^2:file.txt"]), "only in index");
    assert_eq!(run(dir, &["show", ":file.txt"]), "other");
}

#[test]
fn stash_cleanup_preserves_an_ignored_directory_replacing_a_file() {
    let folder = fixture("ignored-dir");
    let dir = folder.path();
    fs::write(dir.join(".git/info/exclude"), "file.txt/\n").unwrap();
    fs::remove_file(dir.join("file.txt")).unwrap();
    fs::create_dir(dir.join("file.txt")).unwrap();
    fs::write(dir.join("file.txt/private"), "local").unwrap();
    for action in [
        Action::Stash { message: String::new() },
        Action::StashTracked { message: String::new() },
        Action::StashKeepIndex { message: String::new() },
        Action::DiscardAll,
    ] {
        let result = Engine::default().perform(dir.to_str().unwrap(), action);
        assert!(!result.ok && result.message.contains("file.txt"), "{}", result.message);
        assert_eq!(fs::read_to_string(dir.join("file.txt/private")).unwrap(), "local");
        assert!(run(dir, &["stash", "list"]).is_empty());
    }
}

#[test]
fn ordinary_pull_protects_ignored_files_in_every_mode() {
    let remote = fixture("pull-ignored");
    let local = clone(remote.path());
    let dir = local.path();
    fs::write(dir.join(".git/info/exclude"), "private\n").unwrap();
    fs::write(dir.join("private"), "local").unwrap();
    fs::write(remote.path().join("private"), "remote").unwrap();
    run(remote.path(), &["add", "private"]);
    run(remote.path(), &["commit", "-m", "incoming"]);
    let original = head(dir);
    for mode in ["ff", "ffonly", "rebase"] {
        let action = Action::Pull { mode: mode.into(), autostash: None };
        let result = Engine::default().perform(dir.to_str().unwrap(), action);
        assert!(!result.ok && result.message.contains("private"), "{}", result.message);
        assert_eq!(head(dir), original);
        assert_eq!(fs::read_to_string(dir.join("private")).unwrap(), "local");
    }
}

#[test]
fn stash_and_pull_uses_the_literal_local_branch_name() {
    let remote = fixture("pull-literal");
    let local = clone(remote.path());
    let dir = local.path();
    run(remote.path(), &["branch", "other"]);
    run(remote.path(), &["commit", "--allow-empty", "-m", "main change"]);
    let expected = head(remote.path());
    run(remote.path(), &["switch", "other"]);
    run(remote.path(), &["commit", "--allow-empty", "-m", "other change"]);
    run(dir, &["fetch"]);
    run(dir, &["branch", "--track", "topic", "origin/other"]);
    run(dir, &["switch", "-c", "refs/heads/topic"]);
    run(dir, &["config", "branch.refs/heads/topic.remote", "origin"]);
    run(dir, &["config", "branch.refs/heads/topic.merge", "refs/heads/main"]);
    fs::write(dir.join("file.txt"), "local").unwrap();
    let result = Engine::default().perform(dir.to_str().unwrap(), Action::StashAndPull {
        mode: "rebase".into(), initialize_submodules: false, review: None,
    });
    assert!(result.ok, "{}", result.message);
    assert_eq!(head(dir), expected);
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "local");
}

#[test]
fn stash_and_pull_requires_the_checkout_that_blocked_the_pull() {
    use crate::actions::DesktopActionResult;
    let remote = fixture("pull-checkout");
    let local = clone(remote.path());
    let dir = local.path();
    run(dir, &["branch", "--track", "other", "origin/main"]);
    run(remote.path(), &["commit", "--allow-empty", "-m", "incoming"]);
    fs::write(dir.join("file.txt"), "edit").unwrap();
    let engine = Engine::default();
    let path = dir.to_str().unwrap();
    let action = Action::Pull { mode: "rebase".into(), autostash: Some(false) };
    let DesktopActionResult::PullReview { review, .. } = engine.perform_for_desktop(path, action) else {
        panic!("expected pull review");
    };
    run(dir, &["switch", "other"]);
    let original = head(dir);
    let result = engine.perform(path, Action::StashAndPull {
        mode: "rebase".into(), initialize_submodules: false, review: Some(review),
    });
    assert!(!result.ok);
    assert_eq!(head(dir), original);
    assert!(run(dir, &["stash", "list"]).is_empty());
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "edit");
}

fn perform(engine: &Engine, dir: &Path, action: Action) {
    let result = engine.perform(dir.to_str().unwrap(), action);
    assert!(result.ok, "{}", result.message);
}

fn restore_backup(dir: &Path) -> Action {
    Action::RestoreDiscard { reference: crate::discard_backups::list(dir).unwrap().remove(0).reference }
}

#[test]
fn discard_backup_preflights_untracked_collisions_before_applying_anything() {
    let folder = fixture("discard-overlap");
    let dir = folder.path();
    let engine = Engine::default();
    fs::write(dir.join("file.txt"), "tracked edit").unwrap();
    fs::write(dir.join("new"), "stashed").unwrap();
    perform(&engine, dir, Action::DiscardAll);
    fs::write(dir.join("new"), "collision").unwrap();
    for action in [Action::Undo, restore_backup(dir)] {
        let result = engine.perform(dir.to_str().unwrap(), action);
        assert!(!result.ok && result.message.contains("new"), "{}", result.message);
        assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "base\n");
        assert_eq!(fs::read_to_string(dir.join("new")).unwrap(), "collision");
    }
    fs::remove_file(dir.join("new")).unwrap();
    perform(&engine, dir, Action::Undo);
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "tracked edit");
}

#[test]
fn discard_backup_restores_staged_deletion_with_a_same_name_replacement() {
    let folder = fixture("discard-replace");
    let dir = folder.path();
    let engine = Engine::default();
    run(dir, &["rm", "--cached", "file.txt"]);
    fs::write(dir.join("file.txt"), "replacement").unwrap();
    fs::write(dir.join("extra"), "untracked").unwrap();
    let before = run(dir, &["status", "--porcelain"]);
    perform(&engine, dir, Action::DiscardAll);
    perform(&engine, dir, Action::Undo);
    assert_eq!(run(dir, &["status", "--porcelain"]), before);
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "replacement");
    assert!(engine.undo_info(dir.to_str().unwrap()).redo.is_some());
    perform(&engine, dir, Action::Redo);
    assert!(run(dir, &["status", "--porcelain"]).is_empty());
    perform(&engine, dir, restore_backup(dir));
    assert_eq!(run(dir, &["status", "--porcelain"]), before);
}

#[test]
fn discard_backup_recovers_edited_rename_after_historical_restore() {
    let folder = fixture("discard-rename");
    let dir = folder.path();
    let engine = Engine::default();
    let sha = head(dir);
    run(dir, &["mv", "file.txt", "old"]);
    run(dir, &["commit", "-m", "rename"]);
    run(dir, &["mv", "old", "file.txt"]);
    fs::write(dir.join("file.txt"), "working edit").unwrap();
    perform(&engine, dir, Action::RestoreFiles { sha, paths: vec!["file.txt".into()] });
    perform(&engine, dir, restore_backup(dir));
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "working edit");
    assert_eq!(run(dir, &["status", "--short"]), "RM old -> file.txt");
}

#[test]
fn discard_review_accepts_a_staged_deletion_with_a_missing_parent() {
    let folder = fixture("discard-deleted");
    let dir = folder.path();
    fs::create_dir(dir.join("dir")).unwrap();
    run(dir, &["mv", "file.txt", "dir/file.txt"]);
    run(dir, &["commit", "-m", "in directory"]);
    run(dir, &["rm", "dir/file.txt"]);
    assert!(!dir.join("dir").exists());
    let snapshot = crate::actions::discard_snapshot(dir, None).unwrap();
    perform(&Engine::default(), dir, Action::DiscardReviewed {
        head: head(dir), branch: "refs/heads/main".into(), status: git::status(dir), snapshot,
    });
    assert!(dir.join("dir/file.txt").exists());
}

#[test]
fn discard_all_stops_before_partial_cleanup_of_changed_submodule() {
    let folder = fixture("discard-submodule");
    let dir = folder.path();
    let child = fixture("discard-child");
    run(child.path(), &["commit", "--allow-empty", "-m", "second"]);
    run(dir, &["-c", "protocol.file.allow=always", "submodule", "add", child.path().to_str().unwrap(), "lib"]);
    run(dir, &["commit", "-m", "include lib"]);
    run(&dir.join("lib"), &["switch", "--detach", "HEAD~1"]);
    fs::write(dir.join("file.txt"), "edit").unwrap();
    let result = Engine::default().perform(dir.to_str().unwrap(), Action::DiscardAll);
    assert!(!result.ok && result.message.contains("lib"), "{}", result.message);
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "edit");
    assert!(run(dir, &["stash", "list"]).is_empty());
}

#[test]
fn stash_branch_allows_clean_tracked_file_removed_by_checkout() {
    let folder = fixture("stash-branch");
    let dir = folder.path();
    fs::write(dir.join("new"), "untracked").unwrap();
    run(dir, &["stash", "push", "-u"]);
    run(dir, &["switch", "-c", "other"]);
    fs::write(dir.join("new"), "tracked").unwrap();
    run(dir, &["add", "new"]);
    run(dir, &["commit", "-m", "other"]);
    perform(&Engine::default(), dir, Action::StashBranch { index: 0, expected: None, name: "recover".into() });
    assert_eq!(fs::read_to_string(dir.join("new")).unwrap(), "untracked");
    assert_eq!(run(dir, &["status", "--short"]), "?? new");
    assert_eq!(run(dir, &["show", "other:new"]), "tracked");
}

#[test]
fn selected_stash_has_no_other_index_entries() {
    let folder = fixture("one-selected");
    let dir = folder.path();
    let engine = Engine::default();
    fs::write(dir.join("second"), "staged").unwrap();
    run(dir, &["add", "second"]);
    fs::write(dir.join("file.txt"), "edit").unwrap();
    perform(&engine, dir, Action::StashFiles { paths: vec!["file.txt".into()], message: "one".into() });
    assert_eq!(run(dir, &["diff", "--name-only", "stash^1", "stash"]), "file.txt");
    assert!(run(dir, &["diff", "--name-only", "stash^1", "stash^2"]).is_empty());
    assert_eq!(run(dir, &["show", ":second"]), "staged");
    run(dir, &["restore", "--staged", "second"]);
    perform(&engine, dir, Action::StashApply { index: 0, expected: None, without_index: false });
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "edit");
    assert_eq!(fs::read_to_string(dir.join("second")).unwrap(), "staged");
}

#[test]
fn selected_stash_keeps_the_selected_staging_split_and_untracked_files() {
    let folder = fixture("selected-split");
    let dir = folder.path();
    let engine = Engine::default();
    fs::write(dir.join("file.txt"), "staged").unwrap();
    run(dir, &["add", "file.txt"]);
    fs::write(dir.join("file.txt"), "working").unwrap();
    fs::write(dir.join("note"), "untracked").unwrap();
    let paths = vec!["file.txt".into(), "note".into()];
    perform(&engine, dir, Action::StashFiles { paths, message: String::new() });
    assert!(run(dir, &["status", "--porcelain"]).is_empty());
    assert_eq!(run(dir, &["show", "stash^2:file.txt"]), "staged");
    assert_eq!(run(dir, &["show", "stash:file.txt"]), "working");
    assert_eq!(run(dir, &["show", "stash^3:note"]), "untracked");
}

#[test]
fn selected_rename_is_independent_of_diff_prefix_preferences() {
    let folder = fixture("rename-prefix");
    let dir = folder.path();
    let engine = Engine::default();
    run(dir, &["mv", "file.txt", "two"]);
    run(dir, &["config", "diff.noprefix", "true"]);
    fs::write(dir.join("two"), "edit").unwrap();
    perform(&engine, dir, Action::Discard { paths: vec!["two".into()] });
    assert_eq!(run(dir, &["status", "--short"]), "R  file.txt -> two");
    fs::write(dir.join("two"), "edit").unwrap();
    perform(&engine, dir, Action::StashFiles { paths: vec!["two".into()], message: String::new() });
    assert!(run(dir, &["status", "--short"]).is_empty());
    assert_eq!(run(dir, &["show", "stash:two"]), "edit");
}

#[test]
fn selected_rename_with_intent_to_add_gets_actionable_guidance() {
    let folder = fixture("rename-intent");
    let dir = folder.path();
    let engine = Engine::default();
    fs::rename(dir.join("file.txt"), dir.join("two")).unwrap();
    run(dir, &["add", "-N", "two"]);
    for action in [
        Action::Discard { paths: vec!["two".into()] },
        Action::StashFiles { paths: vec!["two".into()], message: String::new() },
    ] {
        let result = engine.perform(dir.to_str().unwrap(), action);
        assert!(!result.ok && result.message.contains("intent-to-add"), "{}", result.message);
        assert_eq!(run(dir, &["status", "--short"]), " R file.txt -> two");
        assert!(run(dir, &["stash", "list"]).is_empty());
    }
}

#[test]
fn selected_stash_delete_respects_the_row_when_object_ids_repeat() {
    let folder = fixture("duplicate-stash");
    let dir = folder.path();
    fs::write(dir.join("file.txt"), "first").unwrap();
    run(dir, &["stash", "push", "-m", "first"]);
    let sha = run(dir, &["rev-parse", "refs/stash"]);
    fs::write(dir.join("file.txt"), "second").unwrap();
    run(dir, &["stash", "push", "-m", "second"]);
    run(dir, &["stash", "store", "-m", "copied", &sha]);
    perform(&Engine::default(), dir, Action::StashDrop { index: 2, expected: Some(sha) });
    let rows = run(dir, &["stash", "list", "--format=%gs"]);
    assert!(rows.starts_with("copied") && rows.ends_with("second"), "{rows}");
}

#[test]
fn selected_stash_menu_can_apply_a_deletion_or_index_only_edit() {
    for deletion in [true, false] {
        let folder = fixture("stash-take");
        let dir = folder.path();
        if deletion {
            run(dir, &["rm", "file.txt"]);
        } else {
            index_only(dir);
        }
        run(dir, &["stash", "push"]);
        let sha = run(dir, &["rev-parse", "refs/stash"]);
        let (files, _) = crate::session::commit_files_and_signature(dir.to_str().unwrap(), &sha);
        assert_eq!(files.len(), 1);
        if !deletion {
            assert_eq!(files[0].storage.as_deref(), Some(run(dir, &["rev-parse", "stash^2"]).as_str()));
        }
        perform(&Engine::default(), dir, Action::StashTakeFile {
            index: 0, path: "file.txt".into(), expected: Some(sha.clone()),
        });
        assert_eq!(run(dir, &["rev-parse", "refs/stash"]), sha);
        assert_eq!(run(dir, &["show", ":file.txt"]), "base");
        if deletion {
            assert!(!dir.join("file.txt").exists());
        } else {
            assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "only in index\n");
        }
    }
}

#[test]
fn selected_stash_untracked_blame_uses_the_stored_revision() {
    let folder = fixture("stash-blame");
    let dir = folder.path();
    fs::write(dir.join("note"), "one line\n").unwrap();
    run(dir, &["stash", "push", "-u"]);
    let sha = run(dir, &["rev-parse", "refs/stash"]);
    let (files, _) = crate::session::commit_files_and_signature(dir.to_str().unwrap(), &sha);
    let stored = files[0].storage.as_deref().unwrap();
    assert_eq!(crate::files::blame(dir, "note", Some(stored), false).unwrap().len(), 1);
}

#[test]
fn selected_checkout_redo_restashes_only_the_restored_edits() {
    use crate::actions::CheckoutChanges;
    let folder = fixture("stash-redo");
    let dir = folder.path();
    let engine = Engine::default();
    run(dir, &["branch", "other"]);
    fs::write(dir.join("file.txt"), "staged").unwrap();
    run(dir, &["add", "file.txt"]);
    fs::write(dir.join("file.txt"), "working").unwrap();
    perform(&engine, dir, Action::Checkout { target: "other".into(), branch: true, changes: CheckoutChanges::Stash });
    perform(&engine, dir, Action::Undo);
    assert_eq!(run(dir, &["branch", "--show-current"]), "main");
    perform(&engine, dir, Action::Redo);
    assert_eq!(run(dir, &["branch", "--show-current"]), "other");
    assert!(run(dir, &["status", "--short"]).is_empty());
    assert_eq!(run(dir, &["show", "stash^2:file.txt"]), "staged");
    perform(&engine, dir, Action::Undo);
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "working");
    fs::write(dir.join("file.txt"), "intervening edit").unwrap();
    assert!(!engine.perform(dir.to_str().unwrap(), Action::Redo).ok);
    assert_eq!(run(dir, &["branch", "--show-current"]), "main");
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "intervening edit");
}

#[test]
fn three_parent_merge_without_a_stash_does_not_show_the_third_tree() {
    let folder = fixture("unrelated-merge");
    let dir = folder.path();
    run(dir, &["switch", "-c", "side"]);
    run(dir, &["commit", "--allow-empty", "-m", "side"]);
    run(dir, &["switch", "--orphan", "other"]);
    fs::write(dir.join("third"), "unrelated").unwrap();
    run(dir, &["add", "third"]);
    run(dir, &["commit", "-m", "root"]);
    run(dir, &["switch", "main"]);
    run(dir, &["merge", "--allow-unrelated-histories", "--no-ff", "-s", "ours", "-m", "record", "side", "other"]);
    let sha = head(dir);
    let (files, _) = crate::session::commit_files_and_signature(dir.to_str().unwrap(), &sha);
    assert!(files.is_empty());
}

#[test]
fn staged_pull_and_discard_recovery_ignore_terminal_log_encoding() {
    let remote = fixture("pull-encoding");
    let local = clone(remote.path());
    let dir = local.path();
    let repo = dir.to_str().unwrap();
    let engine = Engine::default();
    run(remote.path(), &["commit", "--allow-empty", "-m", "incoming"]);
    run(dir, &["config", "i18n.logOutputEncoding", "UTF-16"]);
    index_only(dir);
    for action in [
        Action::Pull { mode: "rebase".into(), autostash: Some(true) },
        Action::DiscardAll,
        Action::Undo,
    ] {
        let result = engine.perform(repo, action);
        assert!(result.ok, "{}", result.message);
    }
    assert_eq!(head(dir), head(remote.path()));
    assert_eq!(run(dir, &["show", ":file.txt"]), "only in index");
    assert_eq!(fs::read_to_string(dir.join("file.txt")).unwrap(), "base\n");
}
#[test]
fn discard_all_cleans_untracked_files_and_selected_discard_stays_literal() {
    let t = fixture("discard-untracked-scope");
    let dir = t.path();
    let engine = Engine::default();
    let act = |action| engine.perform(dir.to_str().unwrap(), action);
    let selected = dir.join("work[1].txt");
    let other = dir.join("work1.txt");
    fs::write(&selected, "chosen").unwrap();
    fs::write(&other, "other").unwrap();
    assert!(act(Action::Discard { paths: vec!["work[1].txt".into()] }).ok);
    assert!(!selected.exists());
    assert_eq!(fs::read_to_string(&other).unwrap(), "other");
    assert!(act(Action::Undo).ok);
    assert_eq!(fs::read_to_string(&selected).unwrap(), "chosen");
    assert!(act(Action::DiscardAll).ok);
    assert!(!selected.exists() && !other.exists());
    assert!(act(Action::Undo).ok);
    assert_eq!(fs::read_to_string(&other).unwrap(), "other");
    assert_eq!(fs::read_to_string(&selected).unwrap(), "chosen");
}
