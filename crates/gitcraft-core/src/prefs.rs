//! Back end for the Preferences screen: settings that change how Git runs (executable, SSH key, logging),
//! global / repository Git config values, GPG key tools, and stored-credential clean-up.
//! Defaults for the settings below.

use crate::git;
use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::RwLock;

/// Initial commits in the graph: minimum 500.
pub const MIN_INITIAL_COMMITS: usize = 500;

#[derive(Deserialize, Serialize, Clone, Default, Debug)]
#[serde(rename_all = "camelCase", default)]
pub struct RuntimeSettings {
    /// Experimental > Git Executable: an explicit git.exe (empty = the one on PATH).
    pub git_path: String,
    /// SSH > Use local SSH agent (and the system's SSH config). When off, `ssh_private_key` is used.
    pub ssh_use_agent: bool,
    pub ssh_private_key: String,
    /// General > Use extended logging in activity log.
    pub extended_log: bool,
    /// Repo-Specific > Encoding: repository path -> encoding label (WHATWG names such as windows-1252).
    pub encodings: HashMap<String, String>,
}

fn same_path(a: &Path, b: &str) -> bool {
    let n = |s: &str| s.replace('\\', "/").trim_end_matches('/').to_lowercase();
    if cfg!(windows) { n(&a.to_string_lossy()) == n(b) } else { a == Path::new(b) }
}

/// The encoding chosen for files in this repository (None = UTF-8).
pub fn encoding_for(dir: &Path) -> Option<&'static encoding_rs::Encoding> {
    let r = runtime();
    let label = r.encodings.iter().find(|(p, _)| same_path(dir, p)).map(|(_, e)| e.clone())?;
    encoding_rs::Encoding::for_label(label.trim().as_bytes()).filter(|e| *e != encoding_rs::UTF_8)
}

/// Text from file bytes in the repository's encoding (BOMs win, like editors do).
pub fn decode(bytes: &[u8], enc: &'static encoding_rs::Encoding) -> String {
    enc.decode(bytes).0.into_owned()
}

/// Decode previews while retaining whether undecodable bytes were replaced.
pub fn decode_preview(bytes: &[u8], encoding: Option<&'static encoding_rs::Encoding>) -> (String,bool) {
    let (text,_,loss)=encoding.unwrap_or(encoding_rs::UTF_8).decode(bytes);
    (text.into_owned(),loss)
}

/// Bytes for saving text in the repository's encoding. UTF-16 is written by hand (encoding_rs only decodes it).
pub fn encode(text: &str, enc: &'static encoding_rs::Encoding, had_bom: bool) -> Result<Vec<u8>, String> {
    if enc == encoding_rs::UTF_16LE || enc == encoding_rs::UTF_16BE {
        let le = enc == encoding_rs::UTF_16LE;
        let mut out = Vec::new();
        let units = if had_bom { std::iter::once(0xFEFF_u16).chain(text.encode_utf16()).collect::<Vec<_>>() } else { text.encode_utf16().collect() };
        for u in units {
            out.extend(if le { u.to_le_bytes() } else { u.to_be_bytes() });
        }
        return Ok(out);
    }
    let (bytes, _, errors) = enc.encode(text);
    if errors { return Err(format!("ENCODING_UNREPRESENTABLE: This text cannot be saved as {}. Save as UTF-8 to preserve all characters.", enc.name())); }
    Ok(bytes.into_owned())
}

static RUNTIME: RwLock<Option<RuntimeSettings>> = RwLock::new(None);

pub fn set_runtime(s: RuntimeSettings) {
    if let Ok(mut r) = RUNTIME.write() {
        *r = Some(s);
    }
}

pub fn runtime() -> RuntimeSettings {
    RUNTIME.read().ok().and_then(|r| r.clone()).unwrap_or(RuntimeSettings { ssh_use_agent: true, ..Default::default() })
}

/// The git program to start.
pub fn git_program() -> String {
    let r = runtime();
    if r.git_path.trim().is_empty() {
        "git".into()
    } else {
        r.git_path.trim().to_string()
    }
}

/// GIT_SSH_COMMAND for a chosen private key (forward slashes: the value goes through Git's sh).
pub fn ssh_command(r: &RuntimeSettings) -> Option<String> {
    if r.ssh_use_agent || r.ssh_private_key.trim().is_empty() {
        return None;
    }
    let key = r.ssh_private_key.trim().replace('\\', "/");
    Some(format!("ssh -i '{}' -o IdentitiesOnly=yes", key.replace('\'', "'\\''")))
}

#[derive(Serialize, Default)]
pub struct Versions {
    pub git: String,
    pub git_path: String,
    pub ssh: String,
    pub gpg: String,
}

fn first_line(program: &str, args: &[&str]) -> String {
    let mut c = std::process::Command::new(program);
    c.args(args);
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt;
        c.creation_flags(0x0800_0000);
    }
    match c.output() {
        Ok(o) => {
            let s = if o.stdout.is_empty() { o.stderr } else { o.stdout };
            String::from_utf8_lossy(&s).lines().next().unwrap_or_default().trim().to_string()
        }
        Err(_) => String::new(),
    }
}

/// "Selected Git executable" and "Detected OpenSSH version" in Experimental.
pub fn versions(gpg_program: &str) -> Versions {
    let program = git_program();
    let path = if program == "git" { first_line(if cfg!(windows) { "where" } else { "which" }, &["git"]) } else { program.clone() };
    Versions {
        git: first_line(&program, &["--version"]),
        git_path: path,
        ssh: first_line("ssh", &["-V"]),
        gpg: first_line(if gpg_program.trim().is_empty() { "gpg" } else { gpg_program.trim() }, &["--version"]),
    }
}

/// Find Windows Git executables on PATH and in the standard installer locations.
#[cfg(windows)]
pub fn windows_git_installations() -> Vec<String> {
    let on_path = std::env::var_os("PATH").into_iter()
        .flat_map(|value| std::env::split_paths(&value).collect::<Vec<_>>())
        .map(|dir| dir.join("git.exe"));
    let installed = [
        ("ProgramW6432", "Git"),
        ("ProgramFiles", "Git"),
        ("ProgramFiles(x86)", "Git"),
        ("LOCALAPPDATA", "Programs/Git"),
    ].into_iter().filter_map(|(var, relative)| {
        std::env::var_os(var).map(|root| PathBuf::from(root).join(relative).join("cmd/git.exe"))
    });
    let mut choices: Vec<String> = Vec::new();
    for path in on_path.chain(installed).filter(|path| path.is_absolute() && path.is_file()) {
        let Some(path_string) = path.to_str() else { continue };
        if !choices.iter().any(|choice| same_path(&path, choice)) {
            choices.push(path_string.to_owned());
        }
    }
    choices
}

/// Read several Git config values at once (scope "global", "local" or "system"; "" reads the values in effect).
pub fn config_get(dir: Option<&Path>, scope: &str, keys: &[String]) -> HashMap<String, String> {
    let d = dir.map(|p| p.to_path_buf()).unwrap_or_else(std::env::temp_dir);
    let mut args = vec!["config", "--list", "-z", "--includes"];
    let scope_option = match scope { "" => None, "local" => Some("--local"), "system" => Some("--system"), _ => Some("--global") };
    args.extend(scope_option);
    let output = git::run(&d, &args);
    let mut values = HashMap::new();
    for record in output.stdout.split('\0') {
        if let Some((key, value)) = record.split_once('\n') { values.insert(key.to_lowercase(), value.trim().to_owned()); }
        else if !record.is_empty() { values.insert(record.to_lowercase(), "true".into()); }
    }
    keys.iter().filter_map(|key| {
        let lower=key.to_lowercase();
        if matches!(lower.as_str(), "pull.autostash" | "rebase.autostash") && !values.contains_key(&lower) {
            return None;
        }
        let mut value=values.get(&lower).cloned().unwrap_or_default();
        if matches!(lower.as_str(), "commit.gpgsign" | "tag.gpgsign" | "tag.forcesignannotated" | "pull.autostash" | "rebase.autostash") {
            let mut args = vec!["config", "--type=bool", "--includes"];
            args.extend(scope_option);
            args.extend(["--get", &lower]);
            let result = git::run(&d, &args);
            if result.ok {
                value = result.stdout.trim().to_owned();
            } else if !matches!(lower.as_str(), "pull.autostash" | "rebase.autostash") {
                value = "false".into();
            }
        }
        Some((key.clone(), value))
    }).collect()
}

// A just-installed executable can briefly be busy on Unix. Retry only that
// spawn error, before GPG has received input or made any changes.
fn spawn_gpg(command: &mut std::process::Command) -> std::io::Result<std::process::Child> {
    let expires = std::time::Instant::now() + std::time::Duration::from_millis(200);
    loop {
        match command.spawn() {
            Err(error) if error.kind() == std::io::ErrorKind::ExecutableFileBusy
                && std::time::Instant::now() < expires =>
            {
                std::thread::sleep(std::time::Duration::from_millis(10));
            }
            result => return result,
        }
    }
}

/// Generate a signing key and return its fingerprint.
pub fn gpg_generate(program: &str, name: &str, email: &str, passphrase: &str) -> Result<String, String> {
    if name.trim().is_empty() || email.trim().is_empty() {
        return Err("Set your name and email (Profiles or Accounts) first.".into());
    }
    let program = if program.trim().is_empty() { "gpg" } else { program.trim() };
    let uid = format!("{} <{}>", name.trim(), email.trim());
    let mut c = std::process::Command::new(program);
    c.args(["--batch", "--pinentry-mode", "loopback", "--passphrase-fd", "0", "--quick-gen-key", &uid, "rsa4096", "sign", "2y"]);
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt;
        c.creation_flags(0x0800_0000);
    }
    if passphrase.contains(['\r', '\n']) { return Err("A GPG passphrase cannot contain line breaks.".into()); }
    use std::io::Write;
    c.stdin(std::process::Stdio::piped()).stdout(std::process::Stdio::piped()).stderr(std::process::Stdio::piped());
    let mut child = spawn_gpg(&mut c).map_err(|e| format!("Could not start {program}: {e}"))?;
    if let Some(mut input) = child.stdin.take() { input.write_all(format!("{passphrase}\n").as_bytes()).map_err(|e| e.to_string())?; }
    let o = child.wait_with_output().map_err(|e| e.to_string())?;
    if !o.status.success() {
        return Err(String::from_utf8_lossy(&o.stderr).trim().to_string());
    }
    let mut l = std::process::Command::new(program);
    l.args(["--list-secret-keys", "--with-colons", &uid]);
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt;
        l.creation_flags(0x0800_0000);
    }
    l.stdin(std::process::Stdio::null()).stdout(std::process::Stdio::piped()).stderr(std::process::Stdio::piped());
    let out = spawn_gpg(&mut l).and_then(|child| child.wait_with_output()).map_err(|e| e.to_string())?;
    let text = String::from_utf8_lossy(&out.stdout).into_owned();
    let fpr = text.lines().filter_map(|x| x.strip_prefix("fpr:::::::::")).next_back().map(|f| f.trim_end_matches(':').to_string());
    fpr.ok_or_else(|| "The key was created but could not be found afterwards.".into())
}

pub fn gpg_export(program: &str, key: &str) -> Result<String, String> {
    let program = if program.trim().is_empty() { "gpg" } else { program.trim() };
    let mut c = std::process::Command::new(program);
    c.args(["--armor", "--export", key]);
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt;
        c.creation_flags(0x0800_0000);
    }
    let o = c.output().map_err(|e| e.to_string())?;
    let s = String::from_utf8_lossy(&o.stdout).trim().to_string();
    if s.is_empty() {
        Err(format!("No public key found for {key}"))
    } else {
        Ok(s)
    }
}

/// "Forget all Usernames and Passwords": ask Git's credential helper to drop what it saved for these hosts.
pub fn forget_credentials(hosts: &[String]) -> usize {
    use std::io::Write;
    let mut n = 0;
    for h in hosts {
        let mut c = git::git_cmd(&std::env::temp_dir());
        c.args(["credential", "reject"]).stdin(std::process::Stdio::piped()).stdout(std::process::Stdio::null()).stderr(std::process::Stdio::null());
        if let Ok(mut ch) = c.spawn() {
            if let Some(mut si) = ch.stdin.take() {
                let _ = si.write_all(format!("protocol=https\nhost={h}\n\n").as_bytes());
            }
            if ch.wait().map(|s| s.success()).unwrap_or(false) {
                n += 1;
            }
        }
    }
    n
}

/// General > Delete ".orig" files after merging: the backup copies merge tools leave behind.
fn orig_manifest(dir: &Path) -> PathBuf {
    dir.join(git::run(dir, &["rev-parse", "--git-path", "gitcraft-orig-before.json"]).stdout.trim())
}
pub fn orig_files(dir: &Path) -> Vec<String> {
    git::run(dir, &["ls-files", "--others", "-z", "--", "*.orig"]).stdout.split('\0').filter(|s| s.ends_with(".orig")).map(str::to_owned).collect()
}
pub fn begin_orig_cleanup(dir: &Path) {
    if operation_in_progress(dir) { return; }
    if let Ok(bytes) = serde_json::to_vec(&orig_files(dir)) { let _ = std::fs::write(orig_manifest(dir), bytes); }
}
pub fn cancel_orig_cleanup(dir: &Path) { let _ = std::fs::remove_file(orig_manifest(dir)); }
fn operation_in_progress(dir: &Path) -> bool {
    ["MERGE_HEAD", "CHERRY_PICK_HEAD", "REVERT_HEAD", "rebase-merge", "rebase-apply"].iter().any(|state| dir.join(git::run(dir, &["rev-parse", "--git-path", state]).stdout.trim()).exists())
}
#[derive(serde::Deserialize, Serialize)]
pub struct OrigCandidate { pub path: String, pub expected: String }
pub fn orig_cleanup_candidates(dir: &Path) -> Vec<OrigCandidate> {
    if operation_in_progress(dir) { return vec![]; }
    let Some(before) = std::fs::read(orig_manifest(dir)).ok().and_then(|s| serde_json::from_slice::<Vec<String>>(&s).ok()) else { return vec![] };
    let output = git::run(dir, &["ls-files", "--others", "--exclude-standard", "-z", "--", "*.orig"]);
    output.stdout.split('\0').filter(|path| path.ends_with(".orig") && !before.iter().any(|old| old == path)).filter_map(|path| {
        let bytes = std::fs::read(dir.join(path)).ok()?;
        Some(OrigCandidate { path: path.into(), expected: crate::files::content_token(Some(&bytes)) })
    }).collect()
}
pub fn delete_orig_selected(dir: &Path, selected: &[OrigCandidate]) -> Result<Vec<String>, String> {
    let current = orig_cleanup_candidates(dir);
    if selected.iter().any(|chosen| !current.iter().any(|candidate| candidate.path == chosen.path && candidate.expected == chosen.expected)) {
        return Err("The backup files or Git operation changed. Review the candidates again before deleting them.".into());
    }
    let mut removed = Vec::new();
    for candidate in selected { std::fs::remove_file(dir.join(&candidate.path)).map_err(|e| e.to_string())?; removed.push(candidate.path.clone()); }
    cancel_orig_cleanup(dir);
    Ok(removed)
}
#[cfg(test)]
pub fn delete_orig_files(dir: &Path) -> Vec<String> {
    let candidates = orig_cleanup_candidates(dir);
    if candidates.is_empty() { return vec![]; }
    delete_orig_selected(dir, &candidates).unwrap_or_default()
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::fs;

    #[test]
    fn repository_encodings_round_trip() {
        let w1252 = encoding_rs::Encoding::for_label(b"windows-1252").unwrap();
        assert_eq!(decode(&[0x63, 0x61, 0x66, 0xE9], w1252), "café");
        assert_eq!(encode("café", w1252, false).unwrap(), vec![0x63, 0x61, 0x66, 0xE9]);
        let le = encoding_rs::UTF_16LE;
        let bytes = encode("hi", le, true).unwrap();
        assert_eq!(bytes, vec![0xFF, 0xFE, b'h', 0, b'i', 0]);
        assert_eq!(decode(&bytes, le), "hi");
        set_runtime(RuntimeSettings { encodings: [(r"C:\Repo".to_string(), "windows-1252".to_string())].into(), ssh_use_agent: true, ..Default::default() });
        #[cfg(windows)] assert_eq!(encoding_for(Path::new("c:/repo/")), Some(w1252));
        #[cfg(not(windows))] assert_eq!(encoding_for(Path::new("c:/repo/")), None);
        assert_eq!(encoding_for(Path::new("c:/other")), None);
        set_runtime(RuntimeSettings { ssh_use_agent: true, ..Default::default() });
    }

    #[test]
    fn chosen_ssh_key_becomes_ssh_command() {
        let mut r = RuntimeSettings { ssh_use_agent: false, ssh_private_key: r"C:\Users\Sam\.ssh\id_ed25519".into(), ..Default::default() };
        assert_eq!(ssh_command(&r).as_deref(), Some("ssh -i 'C:/Users/Sam/.ssh/id_ed25519' -o IdentitiesOnly=yes"));
        r.ssh_use_agent = true;
        assert_eq!(ssh_command(&r), None);
    }

    #[test]
    fn orig_files_are_deleted_and_nothing_else() {
        let d = std::env::temp_dir().join(format!("gitcraft-orig-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(d.join("src")).unwrap();
        assert!(git::run(&d, &["init", "-q"]).ok);
        fs::write(d.join("a.txt"), "a").unwrap();
        begin_orig_cleanup(&d);
        fs::write(d.join("a.txt.orig"), "backup").unwrap();
        fs::write(d.join("src").join("b.rs.orig"), "backup").unwrap();
        let mut gone = delete_orig_files(&d);
        gone.sort();
        assert_eq!(gone, vec!["a.txt.orig".to_string(), "src/b.rs.orig".to_string()]);
        assert!(d.join("a.txt").exists());
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn reads_several_config_values() {
        let d = std::env::temp_dir().join(format!("gitcraft-cfg-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        assert!(git::run(&d, &["init", "-q"]).ok);
        assert!(git::run(&d, &["config", "core.hooksPath", ".githooks"]).ok);
        let m = config_get(Some(&d), "local", &["core.hooksPath".into(), "core.missing".into()]);
        assert_eq!(m["core.hooksPath"], ".githooks");
        assert_eq!(m["core.missing"], "");
        let _ = fs::remove_dir_all(&d);
    }
}
