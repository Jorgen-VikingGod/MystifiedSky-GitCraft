use super::{fixture, git, head, Action, Engine, Path};
use crate::manage::{self, GitflowConfig};

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?}: {}", out.message());
    out.stdout.trim().into()
}

fn init(dir: &Path, cfg: &GitflowConfig) -> git::GitOut {
    manage::gitflow_init(dir, cfg, &|args| git::run(dir, args))
}

fn start(dir: &Path, kind: &str, name: &str) -> git::GitOut {
    manage::gitflow_start(dir, kind, name, &|args| git::run(dir, args))
}

fn ready(dir: &Path) {
    let out = init(dir, &manage::gitflow_config(dir));
    assert!(out.ok, "{}", out.message());
}

fn finish(dir: &Path, kind: &str, name: &str, keep: bool) -> crate::actions::ActionResult {
    let plan = manage::preview_gitflow_finish(dir, kind, name).unwrap();
    Engine::default().perform(
        &dir.to_string_lossy(),
        Action::GitflowFinish { kind: kind.into(), name: name.into(), keep, tag_message: String::new(), reviewed: Some(plan) },
    )
}

#[test]
fn missing_production_branch_leaves_gitflow_uninitialized() {
    let repo = fixture("gitcraft-flow-init-");
    let dir = repo.path();
    let mut config = manage::gitflow_config(dir);
    config.master = "missing".into();
    assert!(!init(dir, &config).ok);
    assert!(!manage::gitflow_config(dir).initialized);
    assert!(!git::run(dir, &["config", "--local", "--get-regexp", "^gitflow"]).ok);
}

#[test]
fn blank_prefix_is_rejected_before_configuration_changes() {
    let repo = fixture("gitcraft-flow-prefix-");
    let dir = repo.path();
    let mut config = manage::gitflow_config(dir);
    config.feature.clear();
    assert!(!init(dir, &config).ok);
    assert!(!manage::gitflow_config(dir).initialized);
    run(dir, &["config", "gitflow.prefix.feature", ""]);
    assert!(!start(dir, "feature", "login").ok);
    assert!(!git::run(dir, &["show-ref", "--verify", "refs/heads/login"]).ok);
}

#[test]
fn feature_start_protects_ignored_files() {
    let repo = fixture("gitcraft-flow-ignore-");
    let dir = repo.path();
    std::fs::write(dir.join(".gitignore"), "/local\n").unwrap();
    run(dir, &["add", ".gitignore"]);
    run(dir, &["commit", "-qm", "ignore"]);
    ready(dir);
    run(dir, &["switch", "-q", "develop"]);
    std::fs::write(dir.join("local"), "branch").unwrap();
    run(dir, &["add", "-f", "local"]);
    run(dir, &["commit", "-qm", "tracked"]);
    run(dir, &["switch", "-q", "main"]);
    std::fs::write(dir.join("local"), "only local").unwrap();
    let result = start(dir, "feature", "test");
    assert_eq!(std::fs::read(dir.join("local")).unwrap(), b"only local");
    assert!(!result.ok);
    assert_eq!(run(dir, &["symbolic-ref", "HEAD"]), "refs/heads/main");
}

#[test]
fn init_and_start_choose_local_branches_over_tags() {
    let repo = fixture("gitcraft-flow-base-");
    let dir = repo.path();
    run(dir, &["tag", "main"]);
    run(dir, &["tag", "develop"]);
    run(dir, &["commit", "--allow-empty", "-qm", "advance main"]);
    ready(dir);
    assert_eq!(run(dir, &["rev-parse", "refs/heads/develop"]), head(dir));
    run(dir, &["switch", "-q", "develop"]);
    run(dir, &["commit", "--allow-empty", "-qm", "advance develop"]);
    let base = head(dir);
    run(dir, &["switch", "-q", "main"]);
    let started = start(dir, "feature", "x");
    assert!(started.ok, "{}", started.message());
    assert_eq!(head(dir), base);
}

#[test]
fn finish_merges_the_reviewed_branch_even_with_a_same_named_tag() {
    let repo = fixture("gitcraft-flow-feature-");
    let dir = repo.path();
    ready(dir);
    run(dir, &["tag", "feature/x"]);
    assert!(start(dir, "feature", "x").ok);
    run(dir, &["commit", "--allow-empty", "-qm", "feature"]);
    let tip = head(dir);
    let result = finish(dir, "feature", "x", true);
    assert!(result.ok, "{}", result.message);
    run(dir, &["merge-base", "--is-ancestor", &tip, "refs/heads/develop"]);
}

#[test]
fn previous_release_is_only_reused_on_the_integrated_production_branch() {
    let repo = fixture("gitcraft-flow-target-");
    let dir = repo.path();
    let before = head(dir);
    run(dir, &["branch", "stable"]);
    ready(dir);
    assert!(start(dir, "release", "1.0").ok);
    run(dir, &["commit", "--allow-empty", "-qm", "release"]);
    let result = finish(dir, "release", "1.0", true);
    assert!(result.ok, "{}", result.message);
    let mut config = manage::gitflow_config(dir);
    config.master = "stable".into();
    assert!(init(dir, &config).ok);
    assert!(manage::preview_gitflow_finish(dir, "release", "1.0").is_err());
    run(dir, &["config", "gitflow.branch.master", "main"]);
    run(dir, &["update-ref", "refs/heads/main", &before]);
    assert!(manage::preview_gitflow_finish(dir, "release", "1.0").is_err());
    assert_eq!(run(dir, &["rev-parse", "refs/heads/stable"]), before);
}

#[test]
fn source_checked_out_elsewhere_blocks_delete_before_merging() {
    let repo = fixture("gitcraft-flow-worktree-");
    let dir = repo.path();
    let before = head(dir);
    ready(dir);
    assert!(start(dir, "release", "1").ok);
    run(dir, &["commit", "--allow-empty", "-qm", "release"]);
    run(dir, &["switch", "-q", "develop"]);
    let plan = manage::preview_gitflow_finish(dir, "release", "1").unwrap();
    let root = tempfile::tempdir().unwrap();
    run(dir, &["worktree", "add", "-q", root.path().join("linked").to_str().unwrap(), "release/1"]);
    let result = Engine::default().perform(
        &dir.to_string_lossy(),
        Action::GitflowFinish { kind: "release".into(), name: "1".into(), keep: false, tag_message: String::new(), reviewed: Some(plan) },
    );
    assert!(!result.ok);
    assert_eq!(run(dir, &["rev-parse", "refs/heads/main"]), before);
    assert_eq!(run(dir, &["rev-parse", "refs/heads/develop"]), before);
    assert!(run(dir, &["tag", "--list"]).is_empty());
    assert!(manage::preview_gitflow_finish(dir, "release", "1").is_err());
    assert!(manage::review_gitflow_finish(dir, "release", "1", true).is_ok());
}

#[test]
fn release_tag_starting_with_dash_stops_before_a_merge() {
    let repo = fixture("gitcraft-flow-tag-");
    let dir = repo.path();
    let before = head(dir);
    ready(dir);
    run(dir, &["switch", "-qc", "release/-beta"]);
    run(dir, &["commit", "--allow-empty", "-qm", "release"]);
    assert!(manage::preview_gitflow_finish(dir, "release", "-beta").is_err());
    let result = Engine::default().perform(
        &dir.to_string_lossy(),
        Action::GitflowFinish { kind: "release".into(), name: "-beta".into(), keep: false, tag_message: String::new(), reviewed: None },
    );
    assert!(!result.ok);
    assert_eq!(run(dir, &["rev-parse", "refs/heads/main"]), before);
}

#[test]
fn failed_gitflow_setting_restores_previous_values() {
    let repo = fixture("gitcraft-flow-restore-");
    let dir = repo.path();
    run(dir, &["config", "gitflow.prefix.feature", "work/"]);
    let mut cfg = manage::gitflow_config(dir);
    cfg.feature = "feature/".into();
    let result = manage::gitflow_init(dir, &cfg, &|args| {
        if args.get(2) == Some(&"gitflow.prefix.release") {
            git::GitOut::failed("write failed")
        } else {
            git::run(dir, args)
        }
    });
    assert!(!result.ok);
    assert_eq!(run(dir, &["config", "--local", "--get-regexp", "^gitflow"]), "gitflow.prefix.feature work/");
}
