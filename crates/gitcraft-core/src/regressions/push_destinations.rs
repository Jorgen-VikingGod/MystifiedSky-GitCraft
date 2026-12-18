use super::{fixture, git, head, Action, Engine, Path};

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?}: {}", out.message());
    out.stdout.trim().to_owned()
}

fn add_remote(dir: &Path, name: &str) -> tempfile::TempDir {
    let bare = tempfile::tempdir().unwrap();
    run(bare.path(), &["init", "--bare", "-qb", "main"]);
    run(dir, &["remote", "add", name, bare.path().to_str().unwrap()]);
    bare
}

fn push() -> Action {
    Action::Push { force: false, lease: None, review: None }
}

#[test]
fn push_without_remotes_returns_the_add_remote_prompt() {
    let repo = fixture("gitcraft-no-remote-");
    let dir = repo.path();
    let result = Engine::default().perform(&dir.to_string_lossy(), push());
    assert!(!result.ok && gitcraft_l10n::is_message!(&result.message, "core-git-this-repository-has-no-remote-to"), "{}", result.message);
}

#[test]
fn missing_upstream_cannot_be_replaced_by_a_first_push() {
    let repo = fixture("gitcraft-missing-remote-");
    let dir = repo.path();
    let remote = add_remote(dir, "origin");
    run(dir, &["push", "-qu", "origin", "main:release"]);
    run(dir, &["push", "-q", "origin", "--delete", "release"]);
    let result = Engine::default().perform(&dir.to_string_lossy(), push());
    assert!(!result.ok, "{}", result.message);
    assert!(run(remote.path(), &["for-each-ref", "refs/heads/"]).is_empty());
    assert_eq!(run(dir, &["config", "branch.main.merge"]), "refs/heads/release");
}

#[test]
fn inactive_branch_push_uses_the_selected_push_remote_and_keeps_pull_upstream() {
    for key in ["branch.topic.pushRemote", "remote.pushDefault"] {
        let repo = fixture("gitcraft-push-fork-");
        let dir = repo.path();
        let origin = add_remote(dir, "origin");
        let fork = add_remote(dir, "fork");
        let base = head(dir);
        run(dir, &["switch", "-qc", "topic"]);
        run(dir, &["push", "-qu", "origin", "topic:published"]);
        run(dir, &["config", key, "fork"]);
        run(dir, &["commit", "--allow-empty", "-qm", "new"]);
        let tip = head(dir);
        run(dir, &["switch", "-q", "main"]);
        let result = Engine::default().perform(&dir.to_string_lossy(), Action::PushBranch { branch: "topic".into() });
        assert!(result.ok, "{}", result.message);
        assert_eq!(run(origin.path(), &["rev-parse", "refs/heads/published"]), base);
        assert_eq!(run(fork.path(), &["rev-parse", "refs/heads/topic"]), tip);
        assert_eq!(run(dir, &["config", "branch.topic.remote"]), "origin");
        assert_eq!(run(dir, &["config", "branch.topic.merge"]), "refs/heads/published");
    }
}

#[test]
fn push_tag_does_not_publish_other_annotated_tags() {
    let repo = fixture("gitcraft-follow-tags-");
    let dir = repo.path();
    let origin = add_remote(dir, "origin");
    run(dir, &["push", "-qu", "origin", "main"]);
    run(dir, &["config", "push.followTags", "true"]);
    run(dir, &["tag", "requested"]);
    run(dir, &["tag", "-a", "unrelated", "-m", "other"]);
    let result = Engine::default().perform(&dir.to_string_lossy(), Action::PushTag { name: "requested".into(), remote: "origin".into() });
    assert!(result.ok, "{}", result.message);
    assert_eq!(run(origin.path(), &["tag", "--list"]), "requested");
}

#[test]
fn clearing_a_push_url_preserves_multi_url_remotes() {
    check_edit("");
}

#[test]
fn replacing_a_push_url_preserves_multi_url_remotes() {
    check_edit("replacement");
}

fn check_edit(push_url: &str) {
    let repo = fixture("gitcraft-remote-edit-");
    let dir = repo.path();
    run(dir, &["remote", "add", "origin", "fetch"]);
    for url in ["first", "second"] {
        run(dir, &["remote", "set-url", "--add", "--push", "origin", url]);
    }
    let action =
        Action::RemoteEdit { name: "origin".into(), new_name: "upstream".into(), url: "another".into(), push_url: push_url.into() };
    let result = Engine::default().perform(&dir.to_string_lossy(), action);
    assert!(!result.ok, "{}", result.message);
    assert_eq!(run(dir, &["remote"]), "origin");
    assert_eq!(run(dir, &["remote", "get-url", "origin"]), "fetch");
    assert_eq!(run(dir, &["remote", "get-url", "--push", "--all", "origin"]).lines().collect::<Vec<_>>(), ["first", "second"]);
}

#[test]
fn worktree_existing_branch_never_checks_out_a_tag() {
    let repo = fixture("gitcraft-worktree-tag-");
    let dir = repo.path();
    let root = tempfile::tempdir().unwrap();
    let path = root.path().join("work");
    run(dir, &["tag", "v1"]);
    for branch in ["refs/heads/v1", "v1"] {
        let review = crate::worktrees::review_creation(dir, path.to_str().unwrap(), branch, false);
        let action = Action::WorktreeAdd { path: path.to_str().unwrap().into(), branch: branch.into(), new_branch: false, start: None };
        let result = Engine::default().perform(&dir.to_string_lossy(), action);
        assert!(!result.ok && !path.exists(), "{}", result.message);
        assert!(review.is_err());
    }
    run(dir, &["branch", "v1"]);
    let action =
        Action::WorktreeAdd { path: path.to_str().unwrap().into(), branch: "refs/heads/v1".into(), new_branch: false, start: None };
    let result = Engine::default().perform(&dir.to_string_lossy(), action);
    assert!(result.ok, "{}", result.message);
    assert_eq!(run(&path, &["symbolic-ref", "HEAD"]), "refs/heads/v1");
}

#[test]
fn reviewed_force_push_to_a_separate_destination_keeps_fetch_tracking_and_unrelated_tags() {
    let repo = fixture("gitcraft-push-url-");
    let dir = repo.path();
    let origin = add_remote(dir, "origin");
    let fork = tempfile::tempdir().unwrap();
    run(fork.path(), &["init", "--bare", "-qb", "main"]);
    run(dir, &["push", "-qu", "origin", "main"]);
    let old = head(dir);
    run(dir, &["remote", "set-url", "--push", "origin", fork.path().to_str().unwrap()]);
    // An explicit push URL takes precedence over pushInsteadOf.
    run(dir, &["config", &format!("url.{}.pushInsteadOf", origin.path().display()), fork.path().to_str().unwrap()]);
    run(dir, &["config", "push.followTags", "true"]);
    run(dir, &["commit", "--allow-empty", "-qm", "publish"]);
    run(dir, &["tag", "-a", "unrelated", "-m", "other"]);
    assert_eq!(run(dir, &["rev-parse", "refs/remotes/origin/main"]), old);
    let tracking = || run(dir, &["for-each-ref", "--format=%(refname) %(objectname)", "refs/remotes"]);
    let before = tracking();
    let review = crate::actions::push_review(dir).unwrap();
    let result = Engine::default().perform(&dir.to_string_lossy(), Action::Push { force: true, lease: Some(true), review: Some(review) });
    assert!(result.ok, "{}", result.message);
    assert_eq!(run(fork.path(), &["rev-parse", "refs/heads/main"]), head(dir));
    assert_eq!(run(origin.path(), &["rev-parse", "refs/heads/main"]), old);
    assert_eq!(run(dir, &["rev-parse", "refs/remotes/origin/main"]), old);
    assert!(run(fork.path(), &["tag", "--list"]).is_empty());
    assert_eq!(run(dir, &["remote"]), "origin");
    assert_eq!(tracking(), before);
}
