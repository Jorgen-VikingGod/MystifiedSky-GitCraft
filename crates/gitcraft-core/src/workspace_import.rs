//! Read local repository folders from an editor's .code-workspace file.

use serde::Deserialize;
use std::collections::HashSet;
use std::io::Read;
use std::path::{Path, PathBuf};

#[derive(Debug, PartialEq)]
pub enum WorkspaceFolderStatus {
    Repository(PathBuf),
    Duplicate,
    Missing,
    NotRepository,
    NonLocal,
}

pub struct WorkspaceFolder {
    pub name: Option<String>,
    pub path: String,
    pub status: WorkspaceFolderStatus,
}

#[derive(Deserialize)]
struct Workspace {
    folders: Vec<WorkspaceEntry>,
}

#[derive(Deserialize)]
struct WorkspaceEntry {
    name: Option<String>,
    path: Option<String>,
    uri: Option<String>,
}

pub fn read_workspace(file: &Path) -> Result<Vec<WorkspaceFolder>, String> {
    const LIMIT: u64 = 8 * 1024 * 1024;
    let mut bytes = Vec::new();
    std::fs::File::open(file).and_then(|source| source.take(LIMIT + 1).read_to_end(&mut bytes))
        .map_err(|error| format!("Could not read the workspace: {error}"))?;
    if bytes.len() as u64 > LIMIT {
        return Err("The workspace file is larger than 8 MiB.".into());
    }
    let json = json_without_comments(&bytes)?;
    let workspace: Workspace = serde_json::from_slice(&json).map_err(|error| format!("Could not read the workspace folders: {error}"))?;
    // Keep relative paths relative to the named file's directory, including files opened through a link.
    let base = file.parent().unwrap_or_else(|| Path::new("."));
    let mut seen = HashSet::new();
    let mut rows = Vec::new();
    for entry in workspace.folders {
        let (shown, status) = match workspace_path(base, &entry) {
            Some(path) => {
                let status = if !path.is_dir() {
                    WorkspaceFolderStatus::Missing
                } else if let Some(root) = crate::git::repo_root(&path).and_then(|root| root.canonicalize().ok()) {
                    if seen.insert(root.clone()) { WorkspaceFolderStatus::Repository(root) } else { WorkspaceFolderStatus::Duplicate }
                } else {
                    WorkspaceFolderStatus::NotRepository
                };
                (path.to_string_lossy().into_owned(), status)
            }
            None => (entry.path.or(entry.uri).unwrap_or_else(|| "Folder path is missing".into()), WorkspaceFolderStatus::NonLocal),
        };
        rows.push(WorkspaceFolder { name: entry.name, path: shown, status });
    }
    Ok(rows)
}

fn workspace_path(base: &Path, entry: &WorkspaceEntry) -> Option<PathBuf> {
    let path = match &entry.path {
        Some(path) if !path.trim().is_empty() => base.join(path),
        Some(_) => return None,
        None => {
            let url = url::Url::parse(entry.uri.as_deref()?).ok()?;
            if url.scheme() != "file" || url.host_str().is_some_and(|host| host != "localhost") {
                return None;
            }
            url.to_file_path().ok()?
        }
    };
    #[cfg(windows)]
    if let Some(std::path::Component::Prefix(prefix)) = path.components().next() {
        use std::path::Prefix;
        // A local workspace import should not initiate access to a network share or device.
        if !matches!(prefix.kind(), Prefix::Disk(_) | Prefix::VerbatimDisk(_)) || !path.is_absolute() {
            return None;
        }
    }
    Some(path)
}

/// Strip JSONC comments and trailing commas while preserving strings and positions for parse errors.
fn json_without_comments(data: &[u8]) -> Result<Vec<u8>, String> {
    let data = data.strip_prefix(b"\xef\xbb\xbf").unwrap_or(data);
    let mut output = data.to_vec();
    let mut pos = 0;
    let mut after_value = false;
    let mut comma = None;
    while pos < data.len() {
        let byte = data[pos];
        let start = pos;
        pos += 1;
        match byte {
            b'"' => {
                while let Some(&byte) = data.get(pos) {
                    pos += 1;
                    match byte {
                        b'\\' => pos += 1,
                        b'"' => break,
                        _ => {}
                    }
                }
                after_value = true;
                comma = None;
            }
            b'/' if data.get(pos) == Some(&b'/') => {
                while data.get(pos).is_some_and(|byte| *byte != b'\n') {
                    pos += 1;
                }
                output[start..pos].fill(b' ');
            }
            b'/' if data.get(pos) == Some(&b'*') => {
                pos += 1;
                while data.get(pos..pos + 2).is_some_and(|pair| pair != b"*/") {
                    pos += 1;
                }
                if data.get(pos..pos + 2) != Some(b"*/") {
                    return Err("A block comment in the workspace is incomplete.".into());
                }
                pos += 2;
                for byte in &mut output[start..pos] {
                    if !matches!(*byte, b'\r' | b'\n') {
                        *byte = b' ';
                    }
                }
            }
            b',' => {
                comma = after_value.then_some(start);
                after_value = false;
            }
            b'}' | b']' => {
                if let Some(comma) = comma.take() {
                    output[comma] = b' ';
                }
                after_value = true;
            }
            byte if byte.is_ascii_whitespace() => {}
            _ => {
                after_value = !matches!(byte, b'{' | b'[' | b':');
                comma = None;
            }
        }
    }
    Ok(output)
}

#[test]
fn editor_workspace_preserves_order_and_reports_duplicate_and_missing_folders() {
    let fixture = tempfile::tempdir().unwrap();
    let dir = fixture.path();
    let app = dir.join("app");
    let docs = dir.join("docs");
    std::fs::create_dir_all(app.join("src")).unwrap();
    std::fs::create_dir(&docs).unwrap();
    assert!(crate::git::run(&app, &["init", "-b", "main"]).ok);
    assert!(crate::git::run(&docs, &["init", "-b", "main"]).ok);
    let uri = url::Url::from_file_path(&docs).unwrap();
    let file = dir.join("Example.code-workspace");
    std::fs::write(&file, format!(r#"{{
      // Relative folders are based on this file.
      "folders": [
        {{ "name": "App // source", "path": "app" }},
        {{ "uri": "{uri}" }},
        {{ "path": "app/src" }}, /* same repository */
        {{ "path": "not-here" }},
        {{ "uri": "vscode-remote://ssh-remote+example.test/code" }},
      ],
    }}"#)).unwrap();
    let rows = read_workspace(&file).unwrap();
    assert_eq!(rows[0].name.as_deref(), Some("App // source"));
    assert_eq!(rows[0].status, WorkspaceFolderStatus::Repository(app.canonicalize().unwrap()));
    assert_eq!(rows[1].status, WorkspaceFolderStatus::Repository(docs.canonicalize().unwrap()));
    assert_eq!(rows[2].status, WorkspaceFolderStatus::Duplicate);
    assert_eq!(rows[3].status, WorkspaceFolderStatus::Missing);
    assert_eq!(rows[4].status, WorkspaceFolderStatus::NonLocal);
    assert!(json_without_comments(b"{ /* unfinished").is_err());
}
