use super::{fixture, git, Action, Engine, Path};
use crate::{manage, session};

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?}: {}", out.message());
    out.stdout.trim().into()
}

fn source() -> tempfile::TempDir {
    let repo = fixture("gitcraft-sparse-");
    let dir = repo.path();
    for name in ["src/a", "docs/doc", "README.md", "nested/README.md", "nested/src/b", "nested/c", "-intro", "lib[a]", "liba"] {
        let path = dir.join(name);
        std::fs::create_dir_all(path.parent().unwrap()).unwrap();
        std::fs::write(path, name).unwrap();
    }
    run(dir, &["add", "."]);
    run(dir, &["commit", "-qm", "files"]);
    repo
}

#[test]
fn sparse_update_preserves_cone_mode_and_root_files() {
    let repo = source();
    let dir = repo.path();
    run(dir, &["sparse-checkout", "set", "--cone", "src"]);
    let before = run(dir, &["ls-files", "-t"]);
    let info = manage::sparse_info(dir);
    assert_eq!(info.patterns, ["src"]);
    let result = Engine::default().perform(&dir.to_string_lossy(), Action::SparseSet { patterns: info.patterns });
    assert!(result.ok, "{}", result.message);
    assert_eq!(run(dir, &["ls-files", "-t"]), before);
    assert_eq!(run(dir, &["config", "--bool", "core.sparseCheckoutCone"]), "true");
}

#[test]
fn sparse_noncone_pattern_starting_with_dash_is_data() {
    let repo = source();
    let dir = repo.path();
    run(dir, &["sparse-checkout", "set", "--no-cone", "--", "-intro"]);
    let before = run(dir, &["ls-files", "-t"]);
    let result = Engine::default().perform(&dir.to_string_lossy(), Action::SparseSet { patterns: manage::sparse_info(dir).patterns });
    assert!(result.ok, "{}", result.message);
    assert_eq!(run(dir, &["ls-files", "-t"]), before);
    assert!(dir.join("-intro").exists());
}

#[test]
fn sparse_clone_matches_literal_paths_at_the_repository_root() {
    let repo = source();
    let parent = tempfile::tempdir().unwrap();
    let paths = ["src/", "docs/", "README.md", "lib[a]"];
    let opts = session::CloneOptions {
        sparse: Some(true),
        sparse_paths: Some(paths.iter().map(|p| p.to_string()).collect()),
        ..Default::default()
    };
    let dest = session::clone_repo(&Engine::default(), repo.path().to_str().unwrap(), parent.path().to_str().unwrap(), Some(opts)).unwrap();
    let dir = Path::new(&dest);
    for name in ["nested/src/b", "nested/README.md", "nested/c", "liba", "file.txt"] {
        assert!(!dir.join(name).exists(), "{name}");
    }
    for name in ["src/a", "docs/doc", "README.md", "lib[a]"] {
        assert!(dir.join(name).is_file(), "{name}");
    }
}

#[test]
fn local_clone_honors_depth() {
    let repo = source();
    let parent = tempfile::tempdir().unwrap();
    let opts = session::CloneOptions { depth: Some(1), ..Default::default() };
    let dest = session::clone_repo(&Engine::default(), repo.path().to_str().unwrap(), parent.path().to_str().unwrap(), Some(opts)).unwrap();
    assert_eq!(run(Path::new(&dest), &["rev-parse", "--is-shallow-repository"]), "true");
    assert_eq!(run(Path::new(&dest), &["rev-list", "--count", "HEAD"]), "1");
}

#[test]
fn invalid_branch_is_rejected_before_initialization_and_retry_works() {
    let parent = tempfile::tempdir().unwrap();
    let target = parent.path().join("new");
    let create = |branch: &str| {
        session::init_repo(
            &Engine::default(),
            parent.path().to_str().unwrap(),
            "new",
            Some(manage::InitOptions { branch: branch.into(), ..Default::default() }),
        )
    };
    for branch in ["bad..name", "bad name", "-bad"] {
        assert!(create(branch).is_err());
        assert!(!target.join(".git").exists());
    }
    create("main").unwrap();
    assert_eq!(run(&target, &["symbolic-ref", "HEAD"]), "refs/heads/main");
}
