use super::{fixture, git, head, Action, Engine, Path};
use crate::manage;

fn run(dir: &Path, args: &[&str]) -> String {
    let out = git::run(dir, args);
    assert!(out.ok, "{args:?}: {}", out.message());
    out.stdout.trim().into()
}

fn pair() -> (tempfile::TempDir, tempfile::TempDir) {
    let repo = fixture("gitcraft-module-path-");
    let dep = fixture("gitcraft-dependency-");
    run(dep.path(), &["commit", "--allow-empty", "-qm", "second"]);
    for path in ["lib[a]", "liba"] {
        run(repo.path(), &["-c", "protocol.file.allow=always", "submodule", "add", "-q", dep.path().to_str().unwrap(), path]);
    }
    run(repo.path(), &["commit", "-qm", "dependencies"]);
    (repo, dep)
}

#[test]
fn removal_affects_only_the_selected_checkout_and_config() {
    let (repo, _dep) = pair();
    let dir = repo.path();
    let sibling = head(&dir.join("liba"));
    let config_path = dir.join(".gitmodules");
    let original = std::fs::read_to_string(&config_path).unwrap();
    std::fs::write(&config_path, format!("{original}\n# work in progress\n")).unwrap();
    let refused = Engine::default().perform(&dir.to_string_lossy(), Action::SubmoduleRemove { path: "lib[a]".into() });
    assert!(!refused.ok && dir.join("lib[a]/file.txt").is_file() && dir.join("liba/file.txt").is_file());
    std::fs::write(&config_path, original).unwrap();
    let result = Engine::default().perform(&dir.to_string_lossy(), Action::SubmoduleRemove { path: "lib[a]".into() });
    assert!(result.ok, "{}", result.message);
    assert!(dir.join("liba/file.txt").is_file());
    assert_eq!(head(&dir.join("liba")), sibling);
    assert!(!dir.join("lib[a]/file.txt").exists());
    assert_eq!(run(dir, &["ls-files", "--", "liba"]), "liba");
    assert!(run(dir, &["--literal-pathspecs", "ls-files", "--", "lib[a]"]).is_empty());
    let config = run(dir, &["show", ":.gitmodules"]);
    assert!(config.contains("liba") && !config.contains("lib[a]"), "{config}");
    assert!(!git::run(dir, &["config", "--local", "--get", "submodule.lib[a].url"]).ok);
    run(dir, &["config", "--local", "--get", "submodule.liba.url"]);
}

#[test]
fn reviewed_url_and_sync_affect_only_the_selected_configuration() {
    let (repo, _dep) = pair();
    let dir = repo.path();
    let other = manage::submodule_details(dir, "liba").unwrap();
    let selected = manage::submodule_details(dir, "lib[a]").unwrap();
    let url = "https://example.invalid/updated.git";
    let result = Engine::default().perform(
        &dir.to_string_lossy(),
        Action::SubmoduleSetUrl { path: "lib[a]".into(), config_token: selected.config_token, url: url.into() },
    );
    assert!(result.ok, "{}", result.message);
    assert_eq!(manage::submodule_details(dir, "lib[a]").unwrap().url, url);
    assert_eq!(manage::submodule_details(dir, "liba").unwrap().url, other.url);
    assert_eq!(run(dir, &["config", "--local", "submodule.lib[a].url"]), url);
    assert_eq!(run(dir, &["config", "--local", "submodule.liba.url"]), other.url);
    assert_eq!(run(&dir.join("lib[a]"), &["remote", "get-url", "origin"]), url);

    let fresh = manage::submodule_details(dir, "lib[a]").unwrap();
    let relative = Engine::default().perform(
        &dir.to_string_lossy(),
        Action::SubmoduleSetUrl { path: "lib[a]".into(), config_token: fresh.config_token, url: "../other".into() },
    );
    assert!(relative.ok, "{}", relative.message);
    assert_eq!(manage::submodule_details(dir, "lib[a]").unwrap().url, "../other");
    assert_eq!(manage::submodule_details(dir, "liba").unwrap().url, other.url);
}

#[test]
fn update_does_not_touch_a_similarly_named_checkout() {
    let (repo, dep) = pair();
    let dir = repo.path();
    for path in ["lib[a]", "liba"] {
        run(&dir.join(path), &["checkout", "-q", "HEAD~1"]);
    }
    let sibling = head(&dir.join("liba"));
    let result = Engine::default().perform(&dir.to_string_lossy(), Action::SubmoduleUpdate { paths: vec!["lib[a]".into()] });
    assert!(result.ok, "{}", result.message);
    assert_eq!(head(&dir.join("lib[a]")), head(dep.path()));
    assert_eq!(head(&dir.join("liba")), sibling);
}

#[test]
fn module_name_containing_path_does_not_count_urls() {
    let repo = fixture("gitcraft-module-name-");
    let dir = repo.path();
    let dep = fixture("gitcraft-dependency-");
    run(dir, &["-c", "protocol.file.allow=always", "submodule", "add", "-q", "--name", "path-lib", dep.path().to_str().unwrap(), "lib"]);
    run(dir, &["commit", "-qm", "module"]);
    let data = git::load_view_checked(dir, 20, &git::RefView::default()).unwrap();
    assert_eq!(data.submodules, ["lib"]);
}
