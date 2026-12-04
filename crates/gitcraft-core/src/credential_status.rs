//! Local presence checks for the Git credential cleanup in Preferences.

use crate::git;

pub enum Presence {
    Present,
    Empty,
    Unknown,
}

/// Check configured helpers without running credential fill, which can contact
/// the remote service or start authentication.
pub fn for_hosts(hosts: &[String]) -> Presence {
    let mut command = git::git_cmd(&std::env::temp_dir());
    command.args(["config", "--null", "--includes", "--get-regexp", r"^credential(\..*)?\.(helper|credentialstore|namespace)$"]);
    let Ok(output) = command.output() else { return Presence::Unknown };
    if output.status.code() == Some(1) && output.stderr.is_empty() {
        return Presence::Empty;
    }
    if !output.status.success() {
        return Presence::Unknown;
    }
    let Ok(config) = String::from_utf8(output.stdout) else { return Presence::Unknown };
    let mut found_helper = false;
    let mut stock_windows_store = std::env::var_os("GCM_NAMESPACE").is_none()
        && std::env::var_os("GCM_CREDENTIAL_STORE").is_none_or(|store| store == "wincredman");
    for (key, value) in config.split('\0').filter_map(|entry| entry.split_once('\n')) {
        if key.ends_with(".helper") && !value.is_empty() {
            found_helper = true;
            stock_windows_store &= matches!(value, "manager" | "manager-core" | "wincred");
        } else if key.ends_with(".namespace") || key.ends_with(".credentialstore") && value != "wincredman" {
            stock_windows_store = false;
        }
    }
    if !found_helper {
        return Presence::Empty;
    }
    #[cfg(windows)]
    if stock_windows_store {
        return windows_presence(hosts);
    }
    let _ = (hosts, stock_windows_store);
    Presence::Unknown
}

#[cfg(windows)]
fn windows_presence(hosts: &[String]) -> Presence {
    use std::ptr::null_mut;
    use windows_sys::Win32::Foundation::{ERROR_NOT_FOUND, GetLastError};
    use windows_sys::Win32::Security::Credentials::{CRED_TYPE_GENERIC, CredEnumerateW, CredFree, CREDENTIALW};

    let hosts: Vec<_> = hosts.iter().filter_map(|host| {
        url::Url::parse(&format!("https://{host}")).ok()
    }).collect();
    let prefix: Vec<u16> = "git:https://*".encode_utf16().chain(Some(0)).collect();
    let mut count = 0;
    let mut credentials: *mut *mut CREDENTIALW = null_mut();
    // The query is restricted to Git's HTTPS namespace. Only target names are
    // read from the returned buffer, which remains valid until CredFree.
    unsafe {
        if CredEnumerateW(prefix.as_ptr(), 0, &mut count, &mut credentials) == 0 {
            return if GetLastError() == ERROR_NOT_FOUND { Presence::Empty } else { Presence::Unknown };
        }
        if count == 0 {
            CredFree(credentials.cast());
            return Presence::Empty;
        }
        let mut present = false;
        for entry in std::slice::from_raw_parts(credentials, count as usize) {
            let credential = &**entry;
            if credential.Type != CRED_TYPE_GENERIC {
                continue;
            }
            let name = credential.TargetName;
            let mut length = 0;
            while *name.add(length) != 0 {
                length += 1;
            }
            let target = String::from_utf16_lossy(std::slice::from_raw_parts(name, length));
            if target_matches(&target, &hosts) {
                present = true;
                break;
            }
        }
        CredFree(credentials.cast());
        if present { Presence::Present } else { Presence::Empty }
    }
}

#[cfg(any(test, windows))]
fn target_matches(target: &str, hosts: &[url::Url]) -> bool {
    let target = target.strip_prefix("LegacyGeneric:target=").unwrap_or(target);
    let Some(target) = target.strip_prefix("git:").and_then(|url| url::Url::parse(url).ok()) else {
        return false;
    };
    target.scheme() == "https" && hosts.iter().any(|host| {
        target.host_str() == host.host_str() && target.port_or_known_default() == host.port_or_known_default()
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn windows_targets_match_only_the_configured_https_host_and_port() {
        let hosts = [url::Url::parse("https://audit.invalid:8443").unwrap()];
        assert!(target_matches("git:https://audit.invalid:8443/repo", &hosts));
        assert!(target_matches("LegacyGeneric:target=git:https://user@audit.invalid:8443", &hosts));
        assert!(!target_matches("git:https://audit.invalid", &hosts));
        assert!(!target_matches("git:https://audit.invalid.evil:8443", &hosts));
        assert!(!target_matches("git:https://audit.invalid:8443@unrelated.invalid:8443", &hosts));
    }
}
