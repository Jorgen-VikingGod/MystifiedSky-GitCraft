//! Workspace records: named groups of repositories, cloned locally or still known by remote.

use serde_json::{Map, Value};
use std::io::Read;
use std::path::Path;

#[derive(Clone, Debug, Default, PartialEq)]
pub struct WorkspaceRepo {
    /// The local folder, empty until the repository is cloned or located.
    pub path: String,
    /// The `origin` remote (or the first remote), used to clone and to recognise the repository.
    pub remote: String,
    pub name: String,
}

impl WorkspaceRepo {
    pub fn is_local(&self) -> bool {
        // This runs while drawing rows. Check for a worktree marker here
        // and let the worker verify its root and remote before changing it.
        if self.path.is_empty() { return false; }
        let marker = Path::new(&self.path).join(".git");
        marker.is_file() || marker.join("HEAD").is_file()
    }
}

/// A workspace's repositories. Records saved before remotes were stored hold plain paths.
pub fn repos(workspace: &Value) -> Vec<WorkspaceRepo> {
    workspace["repos"].as_array().map(|rows| rows.iter().filter_map(repo_row).collect()).unwrap_or_default()
}

/// Only the local folders, in the order the workspace lists them.
pub fn paths(workspace: &Value) -> Vec<String> {
    repos(workspace).into_iter().filter(|repo| !repo.path.is_empty()).map(|repo| repo.path).collect()
}

fn repo_row(value: &Value) -> Option<WorkspaceRepo> {
    if let Some(path) = value.as_str() {
        return (!path.is_empty()).then(|| WorkspaceRepo {
            name: folder_name(path),
            path: path.to_owned(),
            ..Default::default()
        });
    }
    let path = value["path"].as_str().filter(|path| !path.is_empty()).unwrap_or_default().to_owned();
    let remote = value["remote"].as_str().filter(|remote| !remote.is_empty()).unwrap_or_default().to_owned();
    if path.is_empty() && remote.is_empty() {
        return None;
    }
    let name = match value["name"].as_str().filter(|name| !name.is_empty()) {
        Some(name) => name.to_owned(),
        None if !remote.is_empty() => name_from_remote(&remote),
        None => folder_name(&path),
    };
    Some(WorkspaceRepo { path, remote, name })
}

/// Read a repository's remote and folder name. Runs Git, so keep it off the draw path.
pub fn entry(path: &str) -> WorkspaceRepo {
    let dir = Path::new(path);
    WorkspaceRepo {
        path: path.to_owned(),
        remote: remote_of(dir),
        name: folder_name(path),
    }
}

fn folder_name(path: &str) -> String {
    Path::new(path).file_name().map(|name| name.to_string_lossy().into_owned()).unwrap_or_default()
}

/// The folder name a remote suggests when cloning it.
pub fn name_from_remote(remote: &str) -> String {
    crate::session::clone_folder_base(remote.trim())
}

/// Compare remotes without a trailing slash or a `.git` suffix. Hosts
/// and GitHub project paths are case-insensitive.
/// HTTPS, SSH and scp-style addresses for the same host and repository count as equal.
pub fn same_remote(left: &str, right: &str) -> bool {
    match (remote_identity(left), remote_identity(right)) {
        (Some((host, left)), Some((other, right))) => host == other
            && (left == right || host == "github.com" && left.eq_ignore_ascii_case(&right)),
        (None, None) if cfg!(windows) => left.trim().eq_ignore_ascii_case(right.trim()),
        (None, None) => left.trim() == right.trim(),
        _ => false,
    }
}

/// A host and repository path shared by the HTTPS and SSH forms of one remote.
fn remote_identity(value: &str) -> Option<(String, String)> {
    fn path(value: &str) -> String {
        let value = value.trim_matches('/');
        value.strip_suffix(".git").unwrap_or(value).trim_end_matches('/').to_owned()
    }
    let value = value.trim();
    if !value.contains("://") {
        let (user_host, repository) = value.split_once(':')?;
        if user_host.contains(['/', '\\']) || user_host.is_empty()
            || (cfg!(windows) && user_host.len() == 1 && user_host.as_bytes()[0].is_ascii_alphabetic())
            || repository.starts_with('/') || repository.is_empty()
        {
            return None;
        }
        let host = user_host.rsplit_once('@').map_or(user_host, |(_, host)| host);
        return (!host.is_empty()).then(|| (host.to_ascii_lowercase(), path(repository)));
    }
    let url = url::Url::parse(value).ok()?;
    let host = url.host_str()?.to_ascii_lowercase();
    // Default ports stay implicit, so HTTPS and SSH clones still match. A custom port is part
    // of the endpoint and keeps unrelated servers apart.
    let port = match (url.scheme(), url.port()) {
        ("ssh", Some(22)) => None,
        (_, Some(port)) => Some(port),
        _ => None,
    };
    let endpoint = match port {
        Some(port) => format!("{host}:{port}"),
        None => host,
    };
    Some((endpoint, path(url.path())))
}

/// Verify that the workspace's folder is still a checkout of the expected repository.
pub fn checkout_matches(path: &str, remote: &str) -> bool {
    let folder = Path::new(path);
    is_checkout_root(folder) && (remote.is_empty() || same_remote(remote, &remote_of(folder)))
}

pub(crate) fn is_checkout_root(folder: &Path) -> bool {
    let Ok(folder) = folder.canonicalize() else { return false };
    let root = crate::git::repo_root(&folder).and_then(|root| root.canonicalize().ok());
    root.as_ref() == Some(&folder)
}

fn remote_of(dir: &Path) -> String {
    let origin = crate::git::run(dir, &["remote", "get-url", "origin"]);
    if origin.ok && !origin.stdout.trim().is_empty() {
        return origin.stdout.trim().to_owned();
    }
    let names = crate::git::run(dir, &["remote"]);
    if !names.ok {
        return String::new();
    }
    let Some(name) = names.stdout.lines().map(str::trim).find(|name| !name.is_empty()) else {
        return String::new();
    };
    let url = crate::git::run(dir, &["remote", "get-url", name]);
    if url.ok { url.stdout.trim().to_owned() } else { String::new() }
}

/// Store an entry without empty optional fields, so old and new records stay compact.
fn repo_value(repo: &WorkspaceRepo) -> Value {
    let mut out = Map::new();
    if !repo.path.is_empty() {
        out.insert("path".into(), repo.path.clone().into());
    }
    if !repo.remote.is_empty() {
        out.insert("remote".into(), repo.remote.clone().into());
    }
    if !repo.name.is_empty() {
        out.insert("name".into(), repo.name.clone().into());
    }
    Value::Object(out)
}

pub fn record(id: &str, name: &str, repos: &[WorkspaceRepo]) -> Value {
    serde_json::json!({
        "id": id,
        "name": name,
        "repos": repos.iter().map(repo_value).collect::<Vec<_>>(),
    })
}

/// A workspace file another GitCraft can import. Local paths travel with the remotes so the
/// same machine keeps its clones, while another machine can clone or locate each repository.
const FILE_LIMIT: usize = 1024 * 1024;

pub fn export_text(workspace: &Value) -> Result<String, String> {
    let name = workspace["name"].as_str().unwrap_or(tr!("core-system-workspace"));
    let mut entries = repos(workspace);
    for repo in &mut entries {
        let Ok(mut url) = url::Url::parse(&repo.remote) else { continue };
        if matches!(url.scheme(), "http" | "https")
            && (!url.username().is_empty() || url.password().is_some() || url.query().is_some() || url.fragment().is_some())
        {
            let _ = url.set_password(None);
            let _ = url.set_username("");
            url.set_query(None);
            url.set_fragment(None);
            repo.remote = url.to_string();
        }
    }
    let repos: Vec<Value> = entries.iter().map(repo_value).collect();
    let text = serde_json::to_string_pretty(&serde_json::json!({
        "format": "gitcraft-workspace",
        "version": 1,
        "name": name,
        "repos": repos,
    })).map_err(|error| tr!("core-system-could-not-write-the-workspace", error = error))?;
    if text.len() > FILE_LIMIT {
        return Err(tr!("core-system-the-workspace-file-is-larger-than").into());
    }
    Ok(text)
}

pub fn read_file(file: &Path) -> Result<(String, Vec<WorkspaceRepo>), String> {
    let mut bytes = Vec::new();
    std::fs::File::open(file).and_then(|source| source.take(FILE_LIMIT as u64 + 1).read_to_end(&mut bytes))
        .map_err(|error| tr!("core-system-could-not-read-the-workspace", error = error))?;
    if bytes.len() > FILE_LIMIT {
        return Err(tr!("core-system-the-workspace-file-is-larger-than").into());
    }
    let value: Value = serde_json::from_slice(&bytes).map_err(|error| tr!("core-system-could-not-read-the-workspace", error = error))?;
    if !value["repos"].is_array()
        || value.get("format").is_some_and(|format| format.as_str() != Some("gitcraft-workspace"))
    {
        return Err(tr!("core-system-this-is-not-a-gitcraft-workspace").into());
    }
    let repos = repos(&value);
    let name = value["name"].as_str().map(str::trim).filter(|name| !name.is_empty()).map(str::to_owned)
        .or_else(|| file.file_stem().map(|stem| stem.to_string_lossy().into_owned()))
        .unwrap_or_else(|| tr!("core-system-imported-workspace").into());
    Ok((name, repos))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn missing_checkout_does_not_match_the_enclosing_repository() {
        let parent = tempfile::tempdir().unwrap();
        let dir = parent.path();
        assert!(crate::git::run(dir, &["init", "-b", "main"]).ok);
        let child = dir.join("formerly-cloned");
        std::fs::create_dir(&child).unwrap();
        let summary = crate::extras::repo_summary(&child);
        assert!(!summary.exists && summary.unavailable.is_some());
        assert!(!checkout_matches(child.to_str().unwrap(), ""));
        let engine = crate::actions::Engine::default();
        assert!(engine.sync_checkout(child.to_str().unwrap(), "", Some(("ffonly".into(), None)), false).is_none());
        assert!(engine.sync_checkout(child.to_str().unwrap(), "", None, false).is_none());
    }

    #[test]
    fn missing_checkout_with_empty_directory_still_offers_recovery() {
        let folder = tempfile::tempdir().unwrap();
        let row = WorkspaceRepo { path: folder.path().to_string_lossy().into_owned(), ..Default::default() };
        assert!(!row.is_local());
    }

    #[test]
    fn dashboard_pull_updates_initialized_submodules_only_when_enabled() {
        let run = |dir: &Path, args: &[&str]| {
            let result = crate::git::run(dir, args);
            assert!(result.ok, "{args:?} {}", result.message());
            result.stdout.trim().to_owned()
        };
        let child = tempfile::tempdir().unwrap();
        let parent = tempfile::tempdir().unwrap();
        for dir in [child.path(), parent.path()] {
            run(dir, &["init", "-b", "main"]);
            run(dir, &["config", "user.name", "Test"]);
            run(dir, &["config", "user.email", "test@example.org"]);
            run(dir, &["commit", "--allow-empty", "-m", "first"]);
        }
        let first = run(child.path(), &["rev-parse", "HEAD"]);
        run(child.path(), &["commit", "--allow-empty", "-m", "second"]);
        let second = run(child.path(), &["rev-parse", "HEAD"]);
        let root = parent.path();
        let module = root.join("lib");
        run(root, &["-c", "protocol.file.allow=always", "submodule", "add", child.path().to_str().unwrap(), "lib"]);
        run(&module, &["switch", "--detach", &first]);
        run(root, &["add", "lib"]);
        run(root, &["commit", "-m", "add lib"]);
        run(root, &["switch", "-c", "upstream"]);
        run(root, &["update-index", "--cacheinfo", &format!("160000,{second},lib")]);
        run(root, &["commit", "-m", "advance lib"]);
        run(root, &["switch", "main"]);
        run(root, &["branch", "--set-upstream-to=upstream"]);
        let engine = crate::actions::Engine::default();
        for (update, expected) in [(false, first), (true, second)] {
            let result = engine.sync_checkout(root.to_str().unwrap(), "", Some(("ffonly".into(), None)), update).unwrap();
            assert!(result.ok, "{}", result.message);
            assert_eq!(run(&module, &["rev-parse", "HEAD"]), expected);
        }
        assert!(run(root, &["status", "--short"]).is_empty());
    }

    #[test]
    fn github_remote_paths_ignore_case_without_folding_other_hosts() {
        assert!(same_remote("https://github.com/ExampleOwner/ExampleProject.git", "git@github.com:exampleowner/exampleproject.git"));
        assert!(!same_remote("https://example.test/ExampleOwner/ExampleProject.git", "git@example.test:exampleowner/exampleproject.git"));
    }

    #[test]
    fn legacy_paths_and_saved_records_read_alike() {
        let legacy = serde_json::json!({"id": "a", "name": "A", "repos": ["/first", "/second"]});
        assert_eq!(paths(&legacy), ["/first", "/second"]);
        assert_eq!(repos(&legacy)[0].name, "first");
        let saved = record("b", "B", &repos(&legacy)[..1]);
        assert_eq!(paths(&saved), ["/first"]);
        assert_eq!(repos(&saved)[0].remote, "");
    }

    #[test]
    fn workspace_exports_strip_http_credentials_and_reject_non_workspace_json() {
        let backup = serde_json::json!({"repos": [{"remote": "https://token:secret@example.test/team/api.git?access_token=secret#secret"}]});
        let text = export_text(&backup).unwrap();
        assert_eq!(repos(&serde_json::from_str(&text).unwrap())[0].remote, "https://example.test/team/api.git");
        let fixture = tempfile::tempdir().unwrap();
        let file = fixture.path().join("workspace.json");
        std::fs::write(&file, r#"{"name":"editor","folders":[]}"#).unwrap();
        assert!(read_file(&file).is_err());
        std::fs::write(&file, r#"{"repos":[]}"#).unwrap();
        assert!(read_file(&file).unwrap().1.is_empty());
        assert!(export_text(&serde_json::json!({"name": "x".repeat(FILE_LIMIT), "repos": []})).is_err());
    }

    #[test]
    fn workspace_remotes_distinguish_local_paths_and_accept_scp_hosts() {
        assert!(same_remote("git.example:team/api.git", "ssh://git.example/team/api.git"));
        assert!(!same_remote("./project:folder", "ssh://project/folder"));
        assert_eq!(same_remote("/srv/git/API.git", "/srv/git/api.git"), cfg!(windows));
    }

    #[test]
    fn entry_reads_the_origin_remote() {
        let fixture = tempfile::tempdir().unwrap();
        let dir = fixture.path().join("project");
        std::fs::create_dir(&dir).unwrap();
        assert!(crate::git::run(&dir, &["init", "-b", "main"]).ok);
        assert!(crate::git::run(&dir, &["remote", "add", "origin", "https://example.test/team/project.git"]).ok);
        let repo = entry(dir.to_str().unwrap());
        assert_eq!(repo.remote, "https://example.test/team/project.git");
        assert_eq!(repo.name, "project");
        assert!(repo.is_local());
        assert!(checkout_matches(&repo.path, "git@example.test:team/project.git"));
        assert!(!checkout_matches(&repo.path, "git@example.test:team/other.git"));
    }

    #[test]
    fn a_remote_only_workspace_exports_and_imports_without_local_paths() {
        let workspace = record("a", "Alpha", &[
            WorkspaceRepo { path: String::new(), remote: "git@example.test:team/api.git".into(), name: "api".into() },
            WorkspaceRepo { path: "/dev/web".into(), remote: "https://example.test/team/web.git".into(), name: "web".into() },
        ]);
        assert_eq!(repos(&workspace).len(), 2);
        assert_eq!(repos(&workspace)[0].name, "api");
        let text = export_text(&workspace).unwrap();
        assert!(text.contains("\"remote\": \"git@example.test:team/api.git\""));
        assert!(!text.contains("\"path\": \"\""));
        let fixture = tempfile::tempdir().unwrap();
        let file = fixture.path().join("Alpha.gitcraft-workspace");
        std::fs::write(&file, text).unwrap();
        let (name, rows) = read_file(&file).unwrap();
        assert_eq!(name, "Alpha");
        assert_eq!(rows.len(), 2);
        assert_eq!(rows[0].remote, "git@example.test:team/api.git");
        assert!(rows[0].path.is_empty());
        assert_eq!(rows[1].path, "/dev/web");
        // An empty workspace is a valid backup.
        let empty = record("c", "Empty", &[]);
        std::fs::write(&file, export_text(&empty).unwrap()).unwrap();
        assert!(read_file(&file).unwrap().1.is_empty());
    }

    #[test]
    fn remote_names_handle_urls_and_scp_addresses() {
        assert_eq!(name_from_remote("https://example.test/team/project.git"), "project");
        assert_eq!(name_from_remote("git@example.test:team/project.git"), "project");
        assert_eq!(name_from_remote("/srv/git/project"), "project");
        assert!(same_remote("https://example.test/team/project.git", "https://example.test/team/project/"));
        assert!(same_remote("https://example.test/team/project.git", "git@example.test:team/project.git"));
        assert!(same_remote("https://example.test/team/project.git", "ssh://git@example.test/team/project.git"));
        assert!(!same_remote("https://example.test/team/project.git", "https://example.test/team/other.git"));
        assert!(!same_remote("https://example.test/team/project.git", "git@other.test:team/project.git"));
        assert!(!same_remote("https://example.test:8443/team/project.git", "https://example.test:9443/team/project.git"));
        assert!(same_remote("https://example.test:8443/team/project.git", "ssh://git@example.test:8443/team/project.git"));
    }
}
