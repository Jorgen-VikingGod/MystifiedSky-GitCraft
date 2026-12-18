use super::{fixture, git, head, Action, Engine, Path};
use crate::actions::RemoteBranch;

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{:?}: {}", args, out.message());
    out.stdout.trim().to_owned()
}

fn has(dir: &Path, name: &str) -> bool {
    git::run(dir, &["show-ref", "--verify", "--quiet", &format!("refs/heads/{name}")]).ok
}

fn topic() -> (tempfile::TempDir, tempfile::TempDir) {
    let repo = fixture("gitcraft-reviewed-delete-");
    let bare = tempfile::tempdir().unwrap();
    run(bare.path(), &["init", "--bare", "-qb", "main"]);
    run(repo.path(), &["remote", "add", "origin", bare.path().to_str().unwrap()]);
    run(repo.path(), &["branch", "topic"]);
    run(repo.path(), &["push", "-qu", "origin", "main", "topic"]);
    (repo, bare)
}

fn cleanup(dir: &Path, remote: bool) -> Action {
    let b = crate::manage::cleanup_list(dir).into_iter().find(|b| b.name == "topic").unwrap();
    assert!(b.merged);
    Action::DeleteBranches { remotes: if remote { vec![b.name.clone()] } else { vec![] }, branches: vec![b] }
}

fn worktree(dir: &Path, path: &Path, remote: bool) -> Action {
    run(dir, &["worktree", "add", "-q", path.to_str().unwrap(), "topic"]);
    let (tree, _) = crate::worktrees::review_removal(dir, path.to_str().unwrap()).unwrap();
    let upstream = RemoteBranch::review(dir, "topic").unwrap();
    Action::WorktreeRemoveAndBranch {
        path: tree.path,
        branch: tree.branch,
        expected: tree.head,
        remote_branch: remote.then_some(upstream),
        stale_only: false,
        force: false,
    }
}

#[test]
fn cleanup_and_worktree_removal_preserve_unreviewed_local_commits() {
    for linked in [true, false] {
        let (repo, _bare) = topic();
        let dir = repo.path();
        let root = tempfile::tempdir().unwrap();
        let path = root.path().join("linked");
        let action = if linked { worktree(dir, &path, false) } else { cleanup(dir, false) };
        if !linked {
            run(dir, &["switch", "-q", "topic"]);
        }
        let active = if linked { path.as_path() } else { dir };
        run(active, &["commit", "-qm", "new", "--allow-empty"]);
        let new = head(active);
        if !linked {
            run(dir, &["switch", "-q", "main"]);
        }
        let result = Engine::default().perform(&dir.to_string_lossy(), action);
        assert!(!result.ok, "{}", result.message);
        assert_eq!(run(dir, &["rev-parse", "refs/heads/topic"]), new);
        assert_eq!(path.is_dir(), linked);
    }
}

#[test]
fn cleanup_checks_remote_tip_and_live_default_before_local_deletion() {
    for new_default in [true, false] {
        let (repo, bare) = topic();
        let dir = repo.path();
        run(dir, &["remote", "set-head", "origin", "main"]);
        let action = cleanup(dir, true);
        if new_default {
            run(bare.path(), &["config", "receive.denyDeleteCurrent", "ignore"]);
            run(bare.path(), &["symbolic-ref", "HEAD", "refs/heads/topic"]);
        } else {
            run(dir, &["commit", "-qm", "another commit", "--allow-empty"]);
            run(dir, &["push", "-q", bare.path().to_str().unwrap(), "HEAD:refs/heads/topic"]);
        }
        let before = run(bare.path(), &["rev-parse", "refs/heads/topic"]);
        let result = Engine::default().perform(&dir.to_string_lossy(), action);
        assert!(!result.ok, "{}", result.message);
        assert!(has(dir, "topic"));
        assert_eq!(run(bare.path(), &["rev-parse", "refs/heads/topic"]), before);
    }
}

#[test]
fn cleanup_and_worktree_removal_refuse_multiple_push_urls_before_changing_anything() {
    for linked in [true, false] {
        let (repo, bare) = topic();
        let dir = repo.path();
        let root = tempfile::tempdir().unwrap();
        let other = root.path().join("other");
        let path = root.path().join("linked");
        run(dir, &["clone", "--bare", "-q", bare.path().to_str().unwrap(), other.to_str().unwrap()]);
        for url in [bare.path(), &other] {
            run(dir, &["config", "--add", "remote.origin.pushurl", url.to_str().unwrap()]);
        }
        let action = if linked { worktree(dir, &path, true) } else { cleanup(dir, true) };
        let result = Engine::default().perform(&dir.to_string_lossy(), action);
        assert!(!result.ok, "{}", result.message);
        assert!(has(dir, "topic") && has(bare.path(), "topic") && has(&other, "topic"));
        assert_eq!(path.is_dir(), linked);
    }
}

#[test]
fn worktree_deletion_uses_configured_remote_when_names_overlap() {
    let (repo, bare) = topic();
    let dir = repo.path();
    let root = tempfile::tempdir().unwrap();
    let other = root.path().join("other");
    run(dir, &["clone", "--bare", "-q", bare.path().to_str().unwrap(), other.to_str().unwrap()]);
    run(dir, &["push", "-qu", "origin", "topic:refs/heads/fork/topic"]);
    run(dir, &["config", "remote.origin/fork.url", other.to_str().unwrap()]);
    run(dir, &["config", "remote.origin/fork.fetch", "+refs/heads/*:refs/remotes/origin/fork/*"]);
    let action = worktree(dir, &root.path().join("linked"), true);
    let result = Engine::default().perform(&dir.to_string_lossy(), action);
    assert!(result.ok, "{}", result.message);
    assert!(has(&other, "topic"));
    assert!(!has(bare.path(), "fork/topic"));
}

#[test]
fn remote_delete_resolves_custom_fetch_destination() {
    let (repo, bare) = topic();
    let dir = repo.path();
    run(dir, &["config", "remote.origin.fetch", "+refs/heads/*:refs/remotes/origin/mirror/*"]);
    run(dir, &["commit", "-qm", "other", "--allow-empty"]);
    run(dir, &["push", "-q", "origin", "HEAD:refs/heads/mirror/topic"]);
    run(dir, &["fetch", "-q", "origin"]);
    let action = Action::DeleteRemoteBranch {
        remote_branch: "origin/mirror/topic".into(),
        expected: run(dir, &["rev-parse", "refs/remotes/origin/mirror/topic"]),
    };
    let result = Engine::default().perform(&dir.to_string_lossy(), action);
    assert!(result.ok, "{}", result.message);
    assert!(has(bare.path(), "mirror/topic"));
    assert!(!has(bare.path(), "topic"));
    assert!(!git::run(dir, &["show-ref", "--verify", "--quiet", "refs/remotes/origin/mirror/topic"]).ok);
}

#[test]
fn cleanup_rechecks_merge_status_even_when_the_reviewed_tip_has_not_moved() {
    let (repo, bare) = topic();
    let dir = repo.path();
    run(dir, &["commit", "--allow-empty", "-qm", "new main"]);
    run(dir, &["branch", "-f", "topic", "main"]);
    let action = cleanup(dir, false);
    run(dir, &["reset", "--hard", "-q", "HEAD~1"]);
    let engine = Engine::default();
    assert!(!engine.perform(&dir.to_string_lossy(), action).ok);
    assert!(has(dir, "topic"));

    // Choosing an unmerged branch explicitly is still supported, including undo.
    let action = Action::DeleteBranches { branches: crate::manage::cleanup_list(dir), remotes: vec!["topic".into()] };
    let result = engine.perform(&dir.to_string_lossy(), action);
    assert!(result.ok, "{}", result.message);
    assert!(!has(dir, "topic") && !has(bare.path(), "topic"));
    assert!(engine.perform(&dir.to_string_lossy(), Action::Undo).ok);
    assert!(has(dir, "topic"));
}

#[test]
fn remote_delete_refuses_ambiguous_source_mapping() {
    let (repo, bare) = topic();
    let dir = repo.path();
    run(dir, &["config", "--add", "remote.origin.fetch", "+refs/heads/main:refs/remotes/origin/topic"]);
    let action = Action::DeleteRemoteBranch { remote_branch: "origin/topic".into(), expected: head(dir) };
    let result = Engine::default().perform(&dir.to_string_lossy(), action);
    assert!(!result.ok, "{}", result.message);
    assert!(has(bare.path(), "topic") && has(bare.path(), "main"));
}

#[test]
fn remote_delete_keeps_the_fetch_branch_when_the_explicit_push_url_has_a_rewrite() {
    let (repo, bare) = topic();
    let dir = repo.path();
    let root = tempfile::tempdir().unwrap();
    let fork = root.path().join("fork");
    run(dir, &["clone", "--bare", "-q", bare.path().to_str().unwrap(), fork.to_str().unwrap()]);
    run(dir, &["remote", "set-url", "--push", "origin", fork.to_str().unwrap()]);
    run(dir, &["config", &format!("url.{}.pushInsteadOf", bare.path().display()), fork.to_str().unwrap()]);
    assert_eq!(run(dir, &["remote", "get-url", "--push", "origin"]), fork.to_str().unwrap());
    let tracking = "refs/remotes/origin/topic";
    let expected = run(dir, &["rev-parse", tracking]);
    let action = Action::DeleteRemoteBranch { remote_branch: "origin/topic".into(), expected: expected.clone() };
    let result = Engine::default().perform(&dir.to_string_lossy(), action);
    assert!(result.ok, "{}", result.message);
    assert!(has(bare.path(), "topic"), "deletion was redirected to the fetch server");
    assert!(!has(&fork, "topic"));
    assert_eq!(run(dir, &["rev-parse", tracking]), expected);
}

#[test]
fn cleanup_preserves_fetch_tracking_when_a_different_server_received_the_deletion() {
    let (repo, bare) = topic();
    let dir = repo.path();
    let root = tempfile::tempdir().unwrap();
    let fork = root.path().join("fork");
    run(dir, &["clone", "--bare", "-q", bare.path().to_str().unwrap(), fork.to_str().unwrap()]);
    run(dir, &["remote", "set-url", "--push", "origin", fork.to_str().unwrap()]);
    let result = Engine::default().perform(&dir.to_string_lossy(), cleanup(dir, true));
    assert!(result.ok, "{}", result.message);
    assert!(!has(dir, "topic") && !has(&fork, "topic") && has(bare.path(), "topic"));
    assert_eq!(run(dir, &["rev-parse", "refs/remotes/origin/topic"]), head(dir));
}

#[test]
fn cleanup_rejects_a_second_url_rewrite_before_deleting_local_work() {
    let (repo, bare) = topic();
    let dir = repo.path();
    let root = tempfile::tempdir().unwrap();
    let fork = root.path().join("fork");
    run(dir, &["clone", "--bare", "-q", bare.path().to_str().unwrap(), fork.to_str().unwrap()]);
    run(dir, &["remote", "set-url", "--push", "origin", "publish-here"]);
    run(dir, &["config", &format!("url.{}.insteadOf", fork.display()), "publish-here"]);
    run(dir, &["config", &format!("url.{}.insteadOf", bare.path().display()), fork.to_str().unwrap()]);
    assert_eq!(run(dir, &["remote", "get-url", "--push", "origin"]), fork.to_str().unwrap());
    let result = Engine::default().perform(&dir.to_string_lossy(), cleanup(dir, true));
    assert!(!result.ok);
    assert!(has(dir, "topic") && has(&fork, "topic") && has(bare.path(), "topic"));
}
