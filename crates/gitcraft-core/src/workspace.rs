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
        !self.path.is_empty() && Path::new(&self.path).is_dir()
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

/// Compare remotes without a trailing slash, a `.git` suffix or letter case.
/// HTTPS, SSH and scp-style addresses for the same host and repository count as equal.
pub fn same_remote(left: &str, right: &str) -> bool {
    fn normalize(value: &str) -> String {
        let value = value.trim().trim_end_matches('/');
        value.strip_suffix(".git").unwrap_or(value).to_lowercase()
    }
    match (remote_identity(left), remote_identity(right)) {
        (Some(left), Some(right)) => left == right,
        _ => normalize(left) == normalize(right),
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
        let (_, host) = user_host.rsplit_once('@')?;
        if repository.starts_with('/') {
            return None;
        }
        return Some((host.to_ascii_lowercase(), path(repository)));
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
pub fn export_text(workspace: &Value) -> Result<String, String> {
    let name = workspace["name"].as_str().unwrap_or("Workspace");
    let repos: Vec<Value> = repos(workspace).iter().map(repo_value).collect();
    serde_json::to_string_pretty(&serde_json::json!({
        "format": "gitcraft-workspace",
        "version": 1,
        "name": name,
        "repos": repos,
    })).map_err(|error| format!("Could not write the workspace: {error}"))
}

pub fn read_file(file: &Path) -> Result<(String, Vec<WorkspaceRepo>), String> {
    const LIMIT: u64 = 1024 * 1024;
    let mut bytes = Vec::new();
    std::fs::File::open(file).and_then(|source| source.take(LIMIT + 1).read_to_end(&mut bytes))
        .map_err(|error| format!("Could not read the workspace: {error}"))?;
    if bytes.len() as u64 > LIMIT {
        return Err("The workspace file is larger than 1 MiB.".into());
    }
    let value: Value = serde_json::from_slice(&bytes).map_err(|error| format!("Could not read the workspace: {error}"))?;
    if let Some(format) = value["format"].as_str().filter(|format| *format != "gitcraft-workspace") {
        return Err(format!("This is not a GitCraft workspace file ({format})."));
    }
    let repos = repos(&value);
    let name = value["name"].as_str().map(str::trim).filter(|name| !name.is_empty()).map(str::to_owned)
        .or_else(|| file.file_stem().map(|stem| stem.to_string_lossy().into_owned()))
        .unwrap_or_else(|| "Imported workspace".into());
    Ok((name, repos))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn legacy_paths_and_saved_records_read_alike() {
        let legacy = serde_json::json!({"id": "a", "name": "A", "repos": ["/first", "/second"]});
        assert_eq!(paths(&legacy), ["/first", "/second"]);
        assert_eq!(repos(&legacy)[0].name, "first");
        let saved = record("b", "B", &[entry("/first")]);
        assert_eq!(paths(&saved), ["/first"]);
        assert_eq!(repos(&saved)[0].remote, "");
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
