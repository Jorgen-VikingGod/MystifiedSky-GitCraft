use super::{Path, fixture, git, head};
use git::{RefView, TagTarget};

fn run(dir: &Path, args: &[&str]) {
    let out = git::run(dir, args);
    assert!(out.ok, "{}", out.message());
}

#[test]
fn real_remote_head_branch_survives_but_symbolic_default_stays_hidden() {
    let root = fixture("remote-head-name-");
    let d = root.path();
    let base = head(d);
    run(d, &["commit", "--allow-empty", "-qm", "only on remote"]);
    let remote = head(d);
    let branch = "refs/remotes/origin/team/HEAD";
    run(d, &["update-ref", branch, &remote]);
    run(d, &["symbolic-ref", "refs/remotes/origin/HEAD", branch]);
    run(d, &["reset", "--hard", &base]);
    let data = git::load_view_checked(d, 100, &RefView::default()).unwrap();
    assert!(data.refs.iter().any(|r| r.full == branch));
    assert!(!data.refs.iter().any(|r| r.full == "refs/remotes/origin/HEAD"));
    assert!(data.index_of.contains_key(&remote));
    let view = RefView { hidden: vec![branch.into()], ..Default::default() };
    assert!(!git::load_view_checked(d, 100, &view).unwrap().index_of.contains_key(&remote));
}

#[test]
fn smart_and_solo_resolve_the_refs_after_a_missing_upstream() {
    let root = fixture("missing-upstream-");
    let d = root.path();
    let base = head(d);
    run(d, &["commit", "--allow-empty", "-qm", "remote tip"]);
    let tip = head(d);
    run(d, &["remote", "add", "origin", "."]);
    run(d, &["update-ref", "refs/remotes/origin/main", &tip]);
    run(d, &["symbolic-ref", "refs/remotes/origin/HEAD", "refs/remotes/origin/main"]);
    run(d, &["reset", "--hard", &base]);
    run(d, &["switch", "-qc", "topic"]);
    run(d, &["config", "branch.topic.remote", "origin"]);
    run(d, &["config", "branch.topic.merge", "refs/heads/topic"]);
    run(d, &["commit", "--allow-empty", "-qm", "local tip"]);
    let local = head(d);
    let smart = RefView { smart: true, ..Default::default() };
    let data = git::load_view_checked(d, 100, &smart).unwrap();
    assert!(data.index_of.contains_key(&tip) && data.index_of.contains_key(&local));
    let solo = RefView { solo: vec!["refs/heads/gone".into(), "refs/remotes/origin/main".into()], ..Default::default() };
    let data = git::load_view_checked(d, 100, &solo).unwrap();
    assert!(data.index_of.contains_key(&tip));
    assert!(!data.index_of.contains_key(&local));
}

#[test]
fn tag_objects_are_distinct_from_their_recursively_peeled_targets() {
    let root = fixture("tag-targets-");
    let d = root.path();
    run(d, &["tag", "document", "HEAD:file.txt"]);
    run(d, &["tag", "-a", "snapshot", "-m", "tree", "HEAD^{tree}"]);
    run(d, &["tag", "-a", "release", "-m", "initial", "HEAD"]);
    run(d, &["tag", "-a", "outer", "-m", "nested", "release"]);
    let data = git::load_view_checked(d, 100, &RefView::default()).unwrap();
    for (name, kind) in [("document", TagTarget::Blob), ("snapshot", TagTarget::Tree), ("outer", TagTarget::Commit)] {
        let reference = data.refs.iter().find(|r| r.name == name).unwrap();
        assert_eq!(data.tags[&reference.full].target, kind);
        assert_eq!(data.points_to_commit(reference), kind == TagTarget::Commit);
        if name == "outer" { assert_eq!(reference.sha, head(d)); }
    }
    run(d, &["tag", "-fa", "release", "-m", "updated", "HEAD"]);
    let updated = git::load_view_checked(d, 100, &RefView::default()).unwrap();
    assert_ne!(updated.tags["refs/tags/release"].object_id, data.tags["refs/tags/release"].object_id);
}
