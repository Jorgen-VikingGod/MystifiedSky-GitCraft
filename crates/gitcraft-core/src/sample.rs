//! Builds a small sample repository so GitCraft can be tried (and pictured) without a project.

use crate::git::{run, run_env};
use std::fs;
use std::path::{Path, PathBuf};

/// A small repository stopped in a merge conflict (used to picture and try the merge tool).
pub fn ensure_conflict_sample() -> Result<PathBuf, String> {
    let repo = crate::paths::prepare_data_dir().map_err(|error| error.to_string())?.join("sample-conflict");
    if repo.join(".git").join("MERGE_HEAD").exists() {
        return Ok(repo);
    }
    let _ = fs::remove_dir_all(&repo);
    fs::create_dir_all(&repo).map_err(|e| e.to_string())?;
    setup_guided_repo(&repo)?;
    create_conflict(&repo)?;
    Ok(repo)
}

fn sample_git(repo: &Path, args: &[&str]) -> Result<(), String> {
    let result = run(repo, args);
    if result.ok { Ok(()) } else { Err(result.message()) }
}

fn setup_guided_repo(repo: &Path) -> Result<(), String> {
    sample_git(repo, &["init", "-q", "-b", "main"])?;
    for (key, value) in [
        ("user.name", "Sam Rivera"),
        ("user.email", "sam@example.invalid"),
        ("commit.gpgsign", "false"),
        ("core.hooksPath", ".git/demo-no-hooks"),
        ("rerere.enabled", "false"),
    ] {
        sample_git(repo, &["config", "--local", key, value])?;
    }
    Ok(())
}

fn create_conflict(repo: &Path) -> Result<(), String> {
    let write = |text: &str| fs::write(repo.join("settings.txt"), text).map_err(|e| e.to_string());
    write("name = sample\ncolour = blue\nsize = 10\nlanguage = en\n")?;
    sample_git(repo, &["add", "--", "settings.txt"])?;
    sample_git(repo, &["commit", "-qm", "Add settings"])?;
    sample_git(repo, &["checkout", "-qb", "feature/theme"])?;
    write("name = sample\ncolour = green\nsize = 12\nlanguage = en\n")?;
    sample_git(repo, &["commit", "-qam", "Use a green theme"])?;
    sample_git(repo, &["checkout", "-q", "main"])?;
    write("name = sample\ncolour = red\nsize = 10\nlanguage = fr\n")?;
    sample_git(repo, &["commit", "-qam", "Switch to red and French"])?;
    let merge = run(repo, &["merge", "feature/theme"]);
    if merge.ok || !repo.join(".git/MERGE_HEAD").is_file() {
        return Err(tr!("core-system-could-not-prepare-a-merge-conflict", error = merge.message()));
    }
    Ok(())
}

#[derive(Clone, Copy)]
pub enum GuidedWorkflow {
    Conflict,
    Stash,
    Review,
}

pub fn create_guided_sample(workflow: GuidedWorkflow) -> Result<PathBuf, String> {
    create_guided_sample_in(&std::env::temp_dir(), workflow)
}

fn create_guided_sample_in(parent: &Path, workflow: GuidedWorkflow) -> Result<PathBuf, String> {
    let root = tempfile::Builder::new().prefix("gitcraft-demo-").tempdir_in(parent).map_err(|error| error.to_string())?;
    let name = match workflow {
        GuidedWorkflow::Conflict => "Merge conflict demo",
        GuidedWorkflow::Stash => "Stash recovery demo",
        GuidedWorkflow::Review => "Commit review demo",
    };
    let repo = root.path().join(name);
    fs::create_dir(&repo).map_err(|error| error.to_string())?;
    setup_guided_repo(&repo)?;
    match workflow {
        GuidedWorkflow::Conflict => create_conflict(&repo)?,
        GuidedWorkflow::Stash => {
            let write = |text: &str| fs::write(repo.join("notes.txt"), text).map_err(|error| error.to_string());
            write("Review status: pending\n")?;
            sample_git(&repo, &["add", "--", "notes.txt"])?;
            sample_git(&repo, &["commit", "-qm", "Add release notes"])?;
            write("Review status: needs examples\n")?;
            sample_git(&repo, &["stash", "push", "-m", "Draft release note edits", "--", "notes.txt"])?;
            write("Review status: ready\n")?;
            sample_git(&repo, &["commit", "-qam", "Mark release notes ready"])?;
        }
        GuidedWorkflow::Review => {
            let guide = repo.join("guide.md");
            let write_guide = |text: &str| fs::write(&guide, text).map_err(|error| error.to_string());
            write_guide("# Release guide\n\nBuild the project.\n")?;
            fs::write(repo.join("checklist.md"), "# Checklist\n\nReview the changes before publishing.\n").map_err(|error| error.to_string())?;
            sample_git(&repo, &["add", "--", "guide.md", "checklist.md"])?;
            sample_git(&repo, &["commit", "-qm", "Add a release guide and checklist"])?;
            write_guide("# Release guide\n\nBuild the project and run the checks before publishing.\n")?;
            sample_git(&repo, &["commit", "-qam", "Document the release checks"])?;
        }
    }
    Ok(root.keep().join(name))
}

/// Returns the path of the sample repository, creating it the first time.
pub fn ensure_sample() -> Result<PathBuf, String> {
    let root = crate::paths::prepare_data_dir().map_err(|error| error.to_string())?;
    let repo = root.join("sample-project");
    if repo.join(".git").exists() {
        return Ok(repo);
    }
    // Git receives these paths as text. Refuse before creating anything, because a partial
    // clone would be mistaken for a finished sample on the next launch.
    if root.to_str().is_none() { return Err(tr!("core-system-sample-path-not-utf8", path = root.display())); }
    let _ = fs::remove_dir_all(&repo);
    let origin = root.join("sample-origin.git");
    let _ = fs::remove_dir_all(&origin);
    fs::create_dir_all(&repo).map_err(|e| e.to_string())?;

    let ok = |o: crate::git::GitOut| if o.ok { Ok(()) } else { Err(o.message()) };
    ok(run(&repo, &["init", "-q", "-b", "master"]))?;
    ok(run(&repo, &["config", "user.name", "Sam Rivera"]))?;
    ok(run(&repo, &["config", "user.email", "sam@example.com"]))?;
    ok(run(&repo, &["config", "commit.gpgsign", "false"]))?;

    let t = std::cell::Cell::new(1_760_000_000i64); // fixed dates so the sample always looks the same
    let people = [("Sam Rivera", "sam@example.com"), ("Alex Chen", "alex@example.com"), ("Jo Park", "jo@example.com")];
    let n = std::cell::Cell::new(0usize);
    let commit = |repo: &Path, file: &str, text: &str, msg: &str| -> Result<(), String> {
        let p = repo.join(file);
        if let Some(d) = p.parent() {
            fs::create_dir_all(d).map_err(|e| e.to_string())?;
        }
        let mut cur = fs::read_to_string(&p).unwrap_or_default();
        cur.push_str(text);
        cur.push('\n');
        fs::write(&p, cur).map_err(|e| e.to_string())?;
        ok(run(repo, &["add", "-A"]))?;
        t.set(t.get() + 3_600 * 5);
        n.set(n.get() + 1);
        let (name, mail) = people[n.get() % people.len()];
        let date = format!("{} +0000", t.get());
        ok(run_env(
            repo,
            &["commit", "-q", "-m", msg],
            &[
                ("GIT_AUTHOR_DATE", &date),
                ("GIT_COMMITTER_DATE", &date),
                ("GIT_AUTHOR_NAME", name),
                ("GIT_AUTHOR_EMAIL", mail),
                ("GIT_COMMITTER_NAME", name),
                ("GIT_COMMITTER_EMAIL", mail),
            ],
        ))
    };

    commit(&repo, "README.md", "# Sample Project\n\nA small project to try GitCraft with.", "chore: initial commit")?;
    commit(&repo, "src/main.rs", "fn main() {\n    println!(\"hello\");\n}", "feat(core): add entry point")?;
    commit(&repo, "src/config.rs", "pub struct Config { pub name: String }", "feat(config): add config loader")?;
    commit(&repo, "src/config.rs", "impl Config { pub fn new() -> Self { Config { name: String::new() } } }", "fix(config): default name is empty")?;
    commit(&repo, "docs/guide.md", "# Guide\n\nHow to use the sample.", "docs: add user guide")?;
    ok(run(&repo, &["tag", "v0.1.0"]))?;
    ok(run(&repo, &["checkout", "-q", "-b", "feature/storage"]))?;
    commit(&repo, "src/storage.rs", "pub fn save() {}", "feat(storage): add save function")?;
    commit(&repo, "src/storage.rs", "pub fn load() {}", "feat(storage): add load function")?;
    ok(run(&repo, &["checkout", "-q", "master"]))?;
    commit(&repo, "src/ui.rs", "pub fn draw() {}", "feat(ui): draw main screen")?;
    commit(&repo, "src/ui.rs", "pub fn resize() {}", "fix(ui): handle window resize")?;
    t.set(t.get() + 3_600);
    let date = format!("{} +0000", t.get());
    ok(run_env(
        &repo,
        &["merge", "-q", "--no-ff", "feature/storage", "-m", "Merge branch 'feature/storage'"],
        &[("GIT_AUTHOR_DATE", &date), ("GIT_COMMITTER_DATE", &date)],
    ))?;
    commit(&repo, "src/sql.rs", "pub fn query() {}", "fix(sql): escape table names")?;
    commit(&repo, "build.sh", "echo build", "build(deps): update build script")?;
    commit(&repo, "src/search.rs", "pub fn search() {}", "feat(search): add quick search")?;
    commit(&repo, "src/api.rs", "pub fn get() {}", "feat(api): add get endpoint")?;
    commit(&repo, "src/api.rs", "pub fn post() {}", "feat(api): add post endpoint")?;
    commit(&repo, "src/cache.rs", "pub fn clear() {}", "feat(cache): clear cache on start")?;
    ok(run(&repo, &["tag", "v0.2.0"]))?;
    ok(run(&repo, &["checkout", "-q", "-b", "develop"]))?;
    commit(&repo, "src/theme.rs", "pub fn dark() {}", "feat(theme): add dark theme")?;
    ok(run(&repo, &["checkout", "-q", "master"]))?;
    commit(&repo, "src/log.rs", "pub fn info() {}", "feat(log): add info logging")?;
    commit(&repo, "src/config.rs", "// reload support", "fix(config): reload on change")?;
    commit(&repo, "src/main.rs", "// parse args", "feat(cli): parse command line")?;
    commit(&repo, "src/api.rs", "// timeout 30s", "fix(api): add request timeout")?;
    commit(&repo, "CHANGELOG.md", "## 0.3.0", "build(release): prepare 0.3.0")?;

    // A remote so pull and push have somewhere to go.
    ok(run(&root, &["clone", "-q", "--bare", repo.to_string_lossy().as_ref(), origin.to_string_lossy().as_ref()]))?;
    ok(run(&repo, &["remote", "add", "origin", origin.to_string_lossy().as_ref()]))?;
    ok(run(&repo, &["fetch", "-q", "origin"]))?;
    ok(run(&repo, &["branch", "-q", "--set-upstream-to=origin/master", "master"]))?;

    // Two uncommitted changes so the work-in-progress row shows.
    fs::write(repo.join("src/sql.rs"), "pub fn query() {}\npub fn escape() {}\n").map_err(|e| e.to_string())?;
    fs::write(repo.join("src/notes.txt"), "Ideas for the next release\n").map_err(|e| e.to_string())?;
    Ok(repo)
}

#[cfg(test)]
mod guided_tests {
    use super::*;

    #[test]
    fn guided_samples_start_in_isolated_repositories_with_repeatable_state() {
        let scratch = tempfile::tempdir().unwrap();
        let conflict = create_guided_sample_in(scratch.path(), GuidedWorkflow::Conflict).unwrap();
        assert!(conflict.join(".git/MERGE_HEAD").is_file());
        assert_eq!(run(&conflict, &["diff", "--name-only", "--diff-filter=U"]).stdout.trim(), "settings.txt");
        let stash = create_guided_sample_in(scratch.path(), GuidedWorkflow::Stash).unwrap();
        let saved = run(&stash, &["rev-parse", "refs/stash"]).stdout;
        assert!(!saved.trim().is_empty());
        assert!(!run(&stash, &["stash", "pop"]).ok);
        assert_eq!(run(&stash, &["rev-parse", "refs/stash"]).stdout, saved);
        assert_eq!(run(&stash, &["diff", "--name-only", "--diff-filter=U"]).stdout.trim(), "notes.txt");
        let review = create_guided_sample_in(scratch.path(), GuidedWorkflow::Review).unwrap();
        assert_eq!(run(&review, &["diff-tree", "--no-commit-id", "--name-only", "-r", "HEAD"]).stdout.trim(), "guide.md");
        assert!(run(&review, &["show", "HEAD:checklist.md"]).ok);
        let fresh = create_guided_sample_in(scratch.path(), GuidedWorkflow::Conflict).unwrap();
        assert_ne!(fresh, conflict);
        for repo in [conflict, stash, review, fresh] {
            assert!(repo.starts_with(scratch.path()));
            assert!(run(&repo, &["remote"]).stdout.trim().is_empty());
        }
    }
}
