use serde_json::Value;
use std::{fs, io::{self, Write}, path::Path, sync::{Mutex, MutexGuard}, time::{Duration, Instant}};

static ACCESS: Mutex<()> = Mutex::new(());

fn parse(bytes: &[u8]) -> Option<Value> {
    let mut doc = serde_json::from_slice::<Value>(bytes).ok()?;
    // Older writers could leave a deleted profile's effective settings behind.
    restore_missing_profile(doc.as_object_mut()?);
    Some(doc)
}

fn write_atomic(path: &Path, bytes: &[u8]) -> io::Result<()> {
    let parent = path.parent().ok_or_else(|| io::Error::other(tr!("core-system-settings-path-has-no-parent")))?;
    fs::create_dir_all(parent)?;
    let mut pending = tempfile::NamedTempFile::new_in(parent)?;
    pending.write_all(bytes)?;
    pending.as_file().sync_all()?;
    pending.persist(path).map_err(|error| error.error)?;
    Ok(())
}

/// Match the profile picker even for documents predating explicit profiles.
pub fn workspace_profile(doc: &serde_json::Map<String, Value>) -> &str {
    let profiles = doc.get("profiles").and_then(Value::as_array).map_or(&[][..], Vec::as_slice);
    profiles.iter().find(|p| p.get("id") == doc.get("activeProfile"))
        .or_else(|| profiles.first()).and_then(|p| p["id"].as_str()).unwrap_or("default")
}

/// Serialize the final comparison and credential operation with other windows'
/// settings writes. Never invoke the callback if a newer AI snapshot won.
pub fn with_current_ai(path: &Path, expected: &Value, apply: impl FnOnce() -> Result<(), String>) -> Result<(), String> {
    let deadline = Some(Instant::now() + Duration::from_secs(3));
    let _guard = access_within(deadline)?;
    let lock = open_lock(path).map_err(|error| error.to_string())?;
    file_lock_within(&lock, deadline)?;
    let saved = read_optional(path).map_err(|e| e.to_string())?.as_deref().and_then(parse);
    if saved.as_ref().and_then(|doc| doc.get("settings")).and_then(|s| s.get("ai")) != Some(expected) {
        return Err(tr!("prefs-ai-concurrent-edit").into());
    }
    apply()
}

/// Verify the switch against the same document the picker displayed. No
/// other GitCraft writer can retire the target between validation and the
/// identity handoff. Publish only after Git accepts both author fields.
/// Returns false only for a verified, read-only session switch without Git writes.
pub fn commit_profile_switch(path: &Path, expected: &Value, next: &Value, sync_author: bool,
    install: impl FnOnce() -> Result<(), String>, rollback: impl FnOnce() -> Result<(), String>) -> Result<bool, String> {
    let deadline = Some(Instant::now() + Duration::from_millis(50));
    let _guard = access_within(deadline)?;
    let read_current = || {
        let bytes = fs::read(path).map_err(|e| e.to_string())?;
        if parse(&bytes).as_ref() != Some(expected) {
            return Err(tr!("prefs-profile-changed-retry").to_owned());
        }
        Ok(bytes)
    };
    let session_only = |e: &io::Error| !sync_author && matches!(e.kind(), io::ErrorKind::PermissionDenied | io::ErrorKind::ReadOnlyFilesystem);
    let lock = match open_lock(path) {
        Ok(lock) => lock,
        Err(e) if session_only(&e) => { read_current()?; return Ok(false); }
        Err(e) => return Err(e.to_string()),
    };
    file_lock_within(&lock, deadline)?;
    let bytes = read_current()?;
    let update = serde_json::to_vec_pretty(next).map_err(|e| e.to_string())?;
    if let Err(e) = write_atomic(&path.with_extension("json.bak"), &bytes) {
        return if session_only(&e) { Ok(false) } else { Err(e.to_string()) };
    }
    if !sync_author {
        return match write_atomic(path, &update) {
            Ok(()) => Ok(true),
            Err(e) if session_only(&e) => Ok(false),
            Err(e) => Err(e.to_string()),
        };
    }
    if let Err(error) = install().and_then(|()| write_atomic(path, &update).map_err(|e| e.to_string())) {
        rollback().map_err(|e| format!("{error} ({e})"))?;
        return Err(error);
    }
    Ok(true)
}

pub fn load(path: &Path) -> Result<Value, String> {
    load_within(path, None)
}

/// GUI reloads bound recovery lock waits and keep their current document on LOCK_BUSY.
pub fn load_within(path: &Path, wait: Option<Duration>) -> Result<Value, String> {
    let deadline = wait.map(|wait| Instant::now() + wait);
    let _guard = access_within(deadline)?;
    load_inner(path, deadline).map_err(|error| {
        if error == LOCK_BUSY { error }
        else { tr!("core-system-could-not-read-the-existing-preferences", path = path.display(), error = error) }
    })
}

fn retry_lock(deadline: Instant) -> Result<(), String> {
    let left = deadline.saturating_duration_since(Instant::now());
    if left.is_zero() { return Err(LOCK_BUSY.into()); }
    std::thread::sleep(left.min(Duration::from_millis(5)));
    Ok(())
}

fn access_within(deadline: Option<Instant>) -> Result<MutexGuard<'static, ()>, String> {
    let Some(deadline) = deadline else { return Ok(ACCESS.lock().unwrap_or_else(|error| error.into_inner())) };
    loop {
        match ACCESS.try_lock() {
            Ok(guard) => return Ok(guard),
            Err(std::sync::TryLockError::Poisoned(error)) => return Ok(error.into_inner()),
            Err(std::sync::TryLockError::WouldBlock) => retry_lock(deadline)?,
        }
    }
}

fn file_lock_within(file: &fs::File, deadline: Option<Instant>) -> Result<(), String> {
    let Some(deadline) = deadline else { return file.lock().map_err(|error| tr!("core-system-could-not-lock-the-preferences", error = error)) };
    loop {
        match file.try_lock() {
            Ok(()) => return Ok(()),
            Err(fs::TryLockError::WouldBlock) => retry_lock(deadline)?,
            Err(fs::TryLockError::Error(error)) => return Err(tr!("core-system-could-not-lock-the-preferences", error = error)),
        }
    }
}

fn read_optional(path: &Path) -> io::Result<Option<Vec<u8>>> {
    match fs::read(path) {
        Ok(bytes) => Ok(Some(bytes)),
        Err(error) if error.kind() == io::ErrorKind::NotFound => match path.symlink_metadata() {
            Err(metadata) if metadata.kind() == io::ErrorKind::NotFound => Ok(None),
            Err(metadata) => Err(metadata),
            // Another window published the file between the two checks: read the new file
            // instead of reporting a profile that cannot be read. A dangling symlink still fails.
            Ok(_) => fs::read(path).map(Some),
        },
        Err(error) => Err(error),
    }
}

/// Global author edits from Preferences must also wait for profile publication
/// and any rollback, including when they come from another GitCraft process.
pub(crate) fn lock_for_author_edit() -> Result<fs::File, String> {
    let lock = open_lock(&crate::paths::config_dir().join("settings.json")).map_err(|e| e.to_string())?;
    file_lock_within(&lock, Some(Instant::now() + Duration::from_secs(3)))?;
    Ok(lock)
}

fn open_lock(path: &Path) -> io::Result<fs::File> {
    let parent = path.parent().ok_or_else(|| io::Error::other(tr!("core-system-settings-path-has-no-parent")))?;
    fs::create_dir_all(parent)?;
    let mut options = fs::OpenOptions::new();
    options.create(true).truncate(false).read(true).write(true);
    #[cfg(unix)]
    {
        use std::os::unix::fs::OpenOptionsExt;
        options.mode(0o600);
    }
    options.open(path.with_extension("json.lock"))
}

fn load_inner(path: &Path, deadline: Option<Instant>) -> Result<Value, String> {
    let primary = read_optional(path).map_err(|error| error.to_string())?;
    if let Some(value) = primary.as_deref().and_then(parse) { return Ok(value); }
    let backup = path.with_extension("json.bak");
    if primary.is_none() && read_optional(&backup).map_err(|error| error.to_string())?.is_none() { return Ok(Value::Null); }
    // Ordinary reads need no write permission. Recovery, however, uses the writers' lock
    // and rereads both files: another window may have repaired/saved them while we waited.
    let lock = open_lock(path).map_err(|error| error.to_string())?;
    file_lock_within(&lock, deadline)?;
    recover_locked(path)
}

/// Reread both files and restore the backup, with the writers' lock already held by the caller.
fn recover_locked(path: &Path) -> Result<Value, String> {
    let backup = path.with_extension("json.bak");
    let primary = read_optional(path).map_err(|error| error.to_string())?;
    if let Some(value) = primary.as_deref().and_then(parse) { return Ok(value); }
    let saved_backup = read_optional(&backup).map_err(|error| error.to_string())?;
    if primary.is_none() && saved_backup.is_none() { return Ok(Value::Null); }
    let Some(mut recovered) = saved_backup.as_deref().and_then(parse) else {
        let saved = if primary.is_some() { path } else { &backup };
        let warning = tr!("core-system-invalid-preferences-were-preserved-in", saved = saved.display());
        return Err(tr!("core-system-no-readable-backup-was-available", warning = warning));
    };
    let warning = if let Some(bytes) = primary {
        let parent = path.parent().ok_or(tr!("core-system-settings-path-has-no-parent"))?;
        let mut quarantined = tempfile::Builder::new().prefix("settings.corrupt-").suffix(".json").tempfile_in(parent).map_err(|error| error.to_string())?;
        quarantined.write_all(&bytes).and_then(|_| quarantined.as_file().sync_all()).map_err(|error| error.to_string())?;
        let (_, saved) = quarantined.keep().map_err(|error| error.to_string())?;
        Some(tr!("core-system-invalid-preferences-were-preserved-in", saved = saved.display()))
    } else { None };
    recovered["recoveryWarning"] = match &warning {
            Some(warning) => format!("{warning} {}", tr!("core-system-restored-preferences-from-the-last-readable")),
            None => tr!("core-system-restored-preferences-from-the-last-readable").to_owned(),
    }.into();
    let mut clean = recovered.clone(); clean.as_object_mut().expect("validated JSON object").remove("recoveryWarning");
    write_atomic(path, &serde_json::to_vec_pretty(&clean).map_err(|error| error.to_string())?).map_err(|error| error.to_string())?;
    Ok(recovered)
}

pub fn save(path: &Path, settings: &Value) -> Result<(), String> {
    let _guard = ACCESS.lock().unwrap_or_else(|error| error.into_inner());
    if !settings.is_object() { return Err(tr!("core-system-preferences-must-be-a-json-object").into()); }
    let lock = open_lock(path).map_err(|error| error.to_string())?;
    lock.lock().map_err(|error| error.to_string())?;
    match fs::read(path) {
        Ok(bytes) if parse(&bytes).is_some() => write_atomic(&path.with_extension("json.bak"), &bytes).map_err(|error| error.to_string())?,
        Ok(_) => return Err(tr!("core-system-preferences-on-disk-are-invalid-restart").into()),
        Err(error) if error.kind() == io::ErrorKind::NotFound => {},
        Err(error) => return Err(error.to_string()),
    }
    write_atomic(path, &serde_json::to_vec_pretty(settings).map_err(|error| error.to_string())?).map_err(|error| error.to_string())
}

pub const MAX_REVIEW_MARKS: usize = 2_000;

fn child_map<'a>(parent: &'a mut serde_json::Map<String, Value>, key: &str) -> &'a mut serde_json::Map<String, Value> {
    let entry = parent.entry(key).or_insert_with(|| serde_json::json!({}));
    if !entry.is_object() { *entry = serde_json::json!({}); }
    entry.as_object_mut().unwrap()
}

/// Merge individual changes by profile ID under the save lock. A different
/// window may have switched profiles since the user clicked.
fn merge_profile_state(root: &mut serde_json::Map<String, Value>, changes: &Changes) {
    let profiles_changed = changes.sections.contains_key("profiles");
    if changes.review_marks.is_empty() && changes.sidebar.is_empty() && !profiles_changed {
        return;
    }
    let available: std::collections::HashSet<String> = root.get("profiles").and_then(Value::as_array)
        .into_iter().flatten().filter_map(|profile| profile["id"].as_str().map(str::to_owned)).collect();
    let valid = |id: &str| if available.is_empty() { id == "default" } else { available.contains(id) };

    if !changes.sidebar.is_empty() || profiles_changed {
        let profiles = child_map(root, "sidebarExpansion");
        profiles.retain(|id, _| valid(id));
        for ((profile, path, key), expanded) in &changes.sidebar {
            if !valid(profile) { continue; }
            let repos = child_map(profiles, profile);
            let entries = child_map(repos, path);
            if let Some(open) = expanded {
                entries.insert(key.clone(), Value::Bool(*open));
            } else {
                entries.remove(key);
            }
            if entries.is_empty() { repos.remove(path); }
            if repos.is_empty() { profiles.remove(profile); }
        }
        if profiles.is_empty() { root.remove("sidebarExpansion"); }
    }

    if changes.review_marks.is_empty() && !profiles_changed {
        return;
    }
    let profiles = child_map(root, "reviewedFiles");
    profiles.retain(|id, _| valid(id));
    for (profile, edits) in &changes.review_marks {
        if !valid(profile) { continue; }
        let marks = child_map(profiles, profile);
        for (id, timestamp) in edits {
            if let Some(time) = timestamp {
                marks.insert(id.clone(), Value::from(*time));
            } else {
                marks.remove(id);
            }
        }
        if marks.len() > MAX_REVIEW_MARKS {
            let mut oldest: Vec<_> = marks.iter().map(|(id, time)| (time.as_u64().unwrap_or(0), id)).collect();
            let excess = oldest.len() - MAX_REVIEW_MARKS;
            oldest.select_nth_unstable(excess - 1);
            let evicted: Vec<_> = oldest.into_iter().take(excess).map(|(_, id)| id.clone()).collect();
            for id in evicted { marks.remove(&id); }
        }
        if marks.is_empty() { profiles.remove(profile); }
    }
    if profiles.is_empty() { root.remove("reviewedFiles"); }
}

/// Apply only this window's additions, removals and field edits. An ID missing
/// from both local snapshots belongs to another window and must survive.
fn merge_profiles(root: &mut serde_json::Map<String, Value>, base: &[Value], edited: &[Value]) {
    let mut latest = root.get("profiles").and_then(Value::as_array).cloned().unwrap_or_default();
    let contains = |list: &[Value], id: &Value| list.iter().any(|p| p["id"] == *id);
    // A stale deletion must not silently change the global Git author.
    let synced = root.get("settings").and_then(|s| s.get("keepGitconfigUpdated")).and_then(Value::as_bool).unwrap_or(true);
    latest.retain(|p| !contains(base, &p["id"]) || contains(edited, &p["id"])
        || (synced && root.get("activeProfile") == p.get("id")));
    for profile in edited {
        let id = &profile["id"];
        if let Some(before) = base.iter().find(|p| p["id"] == *id) {
            if let (Some(current), Some(fields)) = (latest.iter_mut().find(|p| p["id"] == *id), profile.as_object()) {
                for (key, value) in fields {
                    if before.get(key) != Some(value) {
                        current[key] = value.clone();
                    }
                }
            }
        } else if !contains(&latest, id) {
            latest.push(profile.clone());
        } else if id == "default" && base.is_empty() {
            // Two windows may both materialize the implicit default. Only
            // carry over edits to its initial name and icon, never stale settings.
            if let Some(current) = latest.iter_mut().find(|p| p["id"] == *id) {
                if let Some(name) = profile["name"].as_str().filter(|name| !gitcraft_l10n::is_message!(*name, "prefs-default-profile")) {
                    current["name"] = Value::from(name);
                }
                if let Some(icon) = profile["icon"].as_u64().filter(|icon| *icon != 0) {
                    current["icon"] = Value::from(icon);
                }
            }
        }
    }
    // Two windows can each delete the other's last remaining profile.
    if latest.is_empty() && !edited.is_empty() {
        return;
    }
    root.insert("profiles".into(), Value::Array(latest));
}

/// A concurrent deletion can retire the active profile. Restore the same
/// fallback as the picker before an expanded section can use its integrations.
fn restore_missing_profile(root: &mut serde_json::Map<String, Value>) {
    let Some(active) = root.get("activeProfile") else { return };
    let Some(profiles) = root.get("profiles").and_then(Value::as_array) else { return };
    if profiles.iter().any(|p| p.get("id") == Some(active)) { return; }
    let Some(first) = profiles.first() else { return };
    let Some(id) = first.get("id").cloned() else { return };
    let mut settings = first.get("settings").filter(|v| v.is_object()).cloned().unwrap_or_else(|| serde_json::json!({}));
    if let Some(recents) = root.get("settings").and_then(|s| s.get("recents")) {
        settings["recents"] = recents.clone();
    }
    root.insert("activeProfile".into(), id);
    root.insert("settings".into(), settings);
}

/// What one window changed since it last saved: preferences by key, entries of map preferences
/// changed one at a time, and whole top-level sections (`tabs`, `drafts`, `profiles`, or all of
/// `settings` when a profile is switched). `None` removes the key or entry.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Changes {
    /// A verified switch without Git writes that could not yet be published.
    pub pending_switch: Option<(Value, Value)>,
    /// Compare the original AI snapshot under the file lock. Its connection
    /// settings must move together, even when other preferences can merge.
    pub ai_base: Option<Value>,
    /// Snapshot before the first unsaved profile edit in this window.
    pub profiles_base: Option<Vec<Value>>,
    pub preference_profile: Option<String>,
    /// Per (profile, repository, row). None clears an override.
    pub sidebar: std::collections::BTreeMap<(String, String, String), Option<bool>>,
    pub review_marks: std::collections::BTreeMap<String, std::collections::BTreeMap<String, Option<u64>>>,
    pub settings: std::collections::BTreeMap<String, Option<Value>>,
    pub entries: std::collections::BTreeMap<String, std::collections::BTreeMap<String, Option<Value>>>,
    /// Compare workspace changes to their originating profile and list under the save lock.
    pub workspace_base: Option<(String, Value)>,
    pub sections: std::collections::BTreeMap<String, Option<Value>>,
}

impl Changes {
    pub fn is_empty(&self) -> bool {
        self.pending_switch.is_none() && self.sidebar.is_empty() && self.review_marks.is_empty() && self.settings.is_empty() && self.entries.is_empty() && self.sections.is_empty()
    }

    /// `doc` with these changes made: sections first, then the preferences on top.
    pub fn apply(&self, doc: &mut Value) {
        if !doc.is_object() {
            *doc = Value::Object(serde_json::Map::new());
        }
        // Publish the selection before edits owned by the new profile. Keep
        // shared changes from other windows and never revive a retired profile.
        let keys = ["profiles", "activeProfile", "settings"];
        if let Some((_, next)) = self.pending_switch.as_ref()
            .filter(|(expected, _)| keys.iter().all(|key| doc.get(*key) == expected.get(*key)))
        {
            for key in keys { doc[key] = next[key].clone(); }
        }
        let root = doc.as_object_mut().expect("just made an object");
        for (key, value) in &self.sections {
            if let ("profiles", Some(base), Some(edited)) = (key.as_str(), &self.profiles_base, value.as_ref().and_then(Value::as_array)) {
                merge_profiles(root, base, edited);
                continue;
            }
            match value {
                Some(value) => root.insert(key.clone(), value.clone()),
                None => root.remove(key),
            };
        }
        merge_profile_state(root, self);
        self.apply_preferences(root);
        if ["profiles", "activeProfile", "settings"].iter().any(|key| self.sections.contains_key(*key)) {
            restore_missing_profile(root);
        }
    }

    fn apply_preferences(&self, root: &mut serde_json::Map<String, Value>) {
        let switched = self.preference_profile.as_ref().is_some_and(|owner| {
            let active = root.get("activeProfile").and_then(Value::as_str)
                .or_else(|| root.get("profiles")?.as_array()?.first()?.get("id")?.as_str()).unwrap_or("default");
            owner != active
        });
        if self.settings.is_empty() && self.entries.is_empty() {
            return;
        }
        let profile_changed = self.workspace_base.as_ref().is_some_and(|(profile, _)| workspace_profile(root) != profile);
        let settings = root.entry("settings").or_insert_with(|| Value::Object(serde_json::Map::new()));
        if !settings.is_object() {
            *settings = Value::Object(serde_json::Map::new());
        }
        let settings = settings.as_object_mut().expect("just made an object");
        for (key, value) in &self.settings {
            if key == "workspaces" && (profile_changed || self.workspace_base.as_ref()
                .is_some_and(|(_, base)| settings.get(key).unwrap_or(&Value::Null) != base))
            {
                continue;
            }
            if switched && key != "recents" { continue; }
            if key == "ai" && self.ai_base.as_ref().is_some_and(|base| settings.get(key).unwrap_or(&Value::Null) != base) {
                continue;
            }
            match value {
                Some(value) => settings.insert(key.clone(), value.clone()),
                None => settings.remove(key),
            };
        }
        if switched { return; }
        for (key, entries) in &self.entries {
            let value = settings.entry(key.clone()).or_insert_with(|| Value::Object(serde_json::Map::new()));
            if !value.is_object() {
                *value = Value::Object(serde_json::Map::new());
            }
            let map = value.as_object_mut().expect("just made an object");
            for (entry, value) in entries {
                match value {
                    Some(value) => map.insert(entry.clone(), value.clone()),
                    None => map.remove(entry),
                };
            }
            if map.is_empty() {
                settings.remove(key);
            }
        }
    }
}

/// What [`save_changes_within`] returns when another window held the lock all the while.
pub const LOCK_BUSY: &str = "The preferences are being saved by another GitCraft window.";

/// Write `changes` into the preferences file as it is now on disk, so what another GitCraft
/// window saved in the meantime is kept, and return the merged document. Other processes
/// wait on the lock file beside it while this one reads and writes.
pub fn save_changes(path: &Path, changes: &Changes) -> Result<Value, String> {
    save_changes_within(path, changes, None)
}

/// [`save_changes`], waiting at most `wait` for the lock (`None`: as long as it takes), so a
/// window that saves while another one holds the lock stays responsive and tries again later.
/// Gives [`LOCK_BUSY`] when the wait ran out.
pub fn save_changes_within(path: &Path, changes: &Changes, wait: Option<std::time::Duration>) -> Result<Value, String> {
    let deadline = wait.map(|wait| Instant::now() + wait);
    let _guard = access_within(deadline)?;
    let lock = open_lock(path).map_err(|error| error.to_string())?;
    file_lock_within(&lock, deadline)?;
    let mut doc = match fs::read(path) {
        Ok(bytes) => match parse(&bytes) {
            Some(doc) => {
                write_atomic(&path.with_extension("json.bak"), &bytes).map_err(|error| error.to_string())?;
                doc
            }
            // A pending edit must not leave a damaged primary in place: restore the last
            // readable backup (keeping the damaged bytes) while holding the lock, then apply it.
            None => {
                let mut recovered = recover_locked(path)?;
                let warning = recovered.as_object_mut().and_then(|root| root.remove("recoveryWarning"));
                changes.apply(&mut recovered);
                write_atomic(path, &serde_json::to_vec_pretty(&recovered).map_err(|error| error.to_string())?).map_err(|error| error.to_string())?;
                if let (Some(warning), Some(root)) = (warning, recovered.as_object_mut()) { root.insert("recoveryWarning".into(), warning); }
                return Ok(recovered);
            }
        },
        Err(error) if error.kind() == io::ErrorKind::NotFound => Value::Object(serde_json::Map::new()),
        Err(error) => return Err(error.to_string()),
    };
    changes.apply(&mut doc);
    write_atomic(path, &serde_json::to_vec_pretty(&doc).map_err(|error| error.to_string())?).map_err(|error| error.to_string())?;
    Ok(doc)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn concurrent_default_creation_preserves_independent_edits() {
        use serde_json::json;
        let mut disk = json!({"profiles":[{"id":"default","name":"First","icon":0,"settings":{"zoom":2}}]});
        let edited = json!({"id":"default","name":tr!("prefs-default-profile"),"icon":3});
        merge_profiles(disk.as_object_mut().unwrap(), &[], &[edited]);
        assert_eq!(disk["profiles"], json!([{"id":"default","name":"First","icon":3,"settings":{"zoom":2}}]));
    }

    #[test]
    fn retry_switch_before_applying_edits_to_its_owner() {
        use serde_json::json;
        let old = json!({"activeProfile":"a","profiles":[{"id":"a"},{"id":"b"}],"settings":{"zoom":1}});
        let mut next = old.clone();
        next["activeProfile"] = json!("b");
        let mut edits = Changes {
            pending_switch: Some((old.clone(), next)),
            preference_profile: Some("b".into()),
            ..Changes::default()
        };
        edits.settings.insert("zoom".into(), Some(json!(2)));
        let mut disk = old.clone();
        disk["draft"] = json!("keep");
        edits.apply(&mut disk);
        assert_eq!(disk["draft"], "keep");
        assert_eq!(disk["activeProfile"], "b");
        assert_eq!(disk["settings"]["zoom"], 2);
        let mut retired = old;
        retired["profiles"] = json!([{"id":"a"}]);
        let expected = retired.clone();
        edits.apply(&mut retired);
        assert_eq!(retired, expected);
    }

    #[test]
    fn bounded_reads_do_not_wait_indefinitely_for_an_in_process_writer() {
        let held = ACCESS.lock().unwrap_or_else(|error| error.into_inner());
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        let started = Instant::now();
        let reader = std::thread::spawn(move || load_within(&path, Some(Duration::from_millis(50))));
        let result = reader.join().unwrap();
        drop(held);
        assert_eq!(result.unwrap_err(), LOCK_BUSY);
        assert!(started.elapsed() < Duration::from_secs(1));
    }

    #[test]
    fn unrecoverable_or_unreadable_pairs_remain_unchanged() {
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        fs::write(&path, b"damaged").unwrap();
        let error = load(&path).unwrap_err();
        assert!(gitcraft_l10n::mentions!(&error, "core-system-could-not-read-the-existing-preferences", path, error));
        assert_eq!(fs::read(&path).unwrap(), b"damaged");
        fs::create_dir(path.with_extension("json.bak")).unwrap();
        assert!(load(&path).is_err());
        assert_eq!(fs::read(&path).unwrap(), b"damaged");
        assert!(!fs::read_dir(temp.path()).unwrap().any(|entry| entry.unwrap().file_name().to_string_lossy().starts_with("settings.corrupt-")));
    }

    #[cfg(unix)]
    #[test]
    fn valid_read_only_preferences_need_no_writable_lock() {
        use std::os::unix::fs::PermissionsExt;
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        fs::write(&path, b"{\"settings\":{\"zoom\":1.5}}").unwrap();
        fs::set_permissions(&path, fs::Permissions::from_mode(0o400)).unwrap();
        fs::set_permissions(temp.path(), fs::Permissions::from_mode(0o500)).unwrap();
        let result = load(&path);
        fs::set_permissions(temp.path(), fs::Permissions::from_mode(0o700)).unwrap();
        assert_eq!(result.unwrap()["settings"]["zoom"], 1.5);
        assert!(!path.with_extension("json.lock").exists());
    }

    #[test]
    fn corrupt_primary_is_preserved_and_the_last_backup_is_restored() {
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        let first = serde_json::json!({"settings": {"zoom": 1.25}});
        save(&path, &first).unwrap();
        save(&path, &serde_json::json!({"settings": {"zoom": 2}})).unwrap();
        fs::write(&path, b"damaged preferences").unwrap();
        assert!(save(&path, &first).is_err());
        assert_eq!(fs::read(&path).unwrap(), b"damaged preferences");
        let recovered = load(&path).unwrap();
        assert_eq!(recovered["settings"], first["settings"]);
        assert!(recovered["recoveryWarning"].as_str().unwrap().contains("Restored"));
        let quarantined = fs::read_dir(temp.path()).unwrap().flatten().find(|entry| entry.file_name().to_string_lossy().starts_with("settings.corrupt-")).unwrap();
        assert_eq!(fs::read(quarantined.path()).unwrap(), b"damaged preferences");
        assert_eq!(load(&path).unwrap(), first);
    }

    #[test]
    fn a_pending_edit_restores_the_backup_instead_of_failing_on_a_damaged_primary() {
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        save(&path, &serde_json::json!({"settings": {"zoom": 1.25, "theme": "dark"}})).unwrap();
        save(&path, &serde_json::json!({"settings": {"zoom": 1.25, "theme": "dark"}})).unwrap();
        fs::write(&path, b"damaged preferences").unwrap();
        let mut changes = Changes::default();
        changes.settings.insert("zoom".into(), Some(serde_json::json!(2)));
        let merged = save_changes(&path, &changes).unwrap();
        assert_eq!(merged["settings"], serde_json::json!({"zoom": 2, "theme": "dark"}));
        assert_eq!(load(&path).unwrap()["settings"], merged["settings"]);
        let quarantined = fs::read_dir(temp.path()).unwrap().flatten().find(|entry| entry.file_name().to_string_lossy().starts_with("settings.corrupt-")).unwrap();
        assert_eq!(fs::read(quarantined.path()).unwrap(), b"damaged preferences");
        // With no readable backup both files stay as they are.
        fs::write(&path, b"damaged again").unwrap();
        fs::remove_file(path.with_extension("json.bak")).unwrap();
        assert!(save_changes(&path, &changes).is_err());
        assert_eq!(fs::read(&path).unwrap(), b"damaged again");
    }

    #[test]
    fn a_held_lock_makes_a_bounded_save_give_up_quickly() {
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        let mut changes = Changes::default();
        changes.settings.insert("zoom".into(), Some(serde_json::json!(1.5)));
        // Another window holds the lock (a separate open file, as another process would).
        let held = fs::OpenOptions::new().create(true).truncate(false).write(true).open(path.with_extension("json.lock")).unwrap();
        held.lock().unwrap();
        let started = std::time::Instant::now();
        assert_eq!(save_changes_within(&path, &changes, Some(std::time::Duration::from_millis(50))).unwrap_err(), LOCK_BUSY);
        assert!(started.elapsed() < std::time::Duration::from_secs(2));
        assert!(!path.exists(), "nothing written without the lock");
        held.unlock().unwrap();
        assert_eq!(save_changes_within(&path, &changes, Some(std::time::Duration::from_millis(50))).unwrap()["settings"]["zoom"], 1.5);
    }

    #[test]
    fn two_windows_keep_each_others_changes() {
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        save(&path, &serde_json::json!({"settings": {"zoom": 1, "theme": "dark"}, "tabs": ["/a"], "drafts": {"x": 1}})).unwrap();
        // One window changes the zoom and its tabs, the other the theme, a new key and removes one.
        let mut first = Changes::default();
        first.settings.insert("zoom".into(), Some(serde_json::json!(1.5)));
        first.sections.insert("tabs".into(), Some(serde_json::json!(["/a", "/b"])));
        save_changes(&path, &first).unwrap();
        let mut second = Changes::default();
        second.settings.insert("theme".into(), Some(serde_json::json!("light")));
        second.settings.insert("showLeft".into(), Some(serde_json::json!(false)));
        second.sections.insert("drafts".into(), None);
        let merged = save_changes(&path, &second).unwrap();
        let want = serde_json::json!({"settings": {"zoom": 1.5, "theme": "light", "showLeft": false}, "tabs": ["/a", "/b"]});
        assert_eq!(merged, want);
        assert_eq!(load(&path).unwrap(), want);
        // A whole-settings replacement (a profile switch) wins over the file, and keys set after it on top.
        let mut third = Changes::default();
        third.sections.insert("settings".into(), Some(serde_json::json!({"theme": "dark"})));
        third.settings.insert("zoom".into(), Some(serde_json::json!(2)));
        assert_eq!(save_changes(&path, &third).unwrap()["settings"], serde_json::json!({"theme": "dark", "zoom": 2}));
    }

    #[test]
    fn entries_of_a_map_setting_merge_across_windows() {
        let temp = tempfile::tempdir().unwrap();
        let path = temp.path().join("settings.json");
        save(&path, &serde_json::json!({"settings": {"tabWidths": {"/a": 100}}})).unwrap();
        let mut first = Changes::default();
        first.entries.entry("tabWidths".into()).or_default().insert("/b".into(), Some(serde_json::json!(200)));
        assert_eq!(save_changes(&path, &first).unwrap()["settings"]["tabWidths"], serde_json::json!({"/a": 100, "/b": 200}));
        let mut second = Changes::default();
        second.entries.entry("tabWidths".into()).or_default().insert("/a".into(), None);
        let merged = save_changes(&path, &second).unwrap();
        assert_eq!(merged["settings"]["tabWidths"], serde_json::json!({"/b": 200}));
        let mut third = Changes::default();
        third.entries.entry("tabWidths".into()).or_default().insert("/b".into(), None);
        assert_eq!(save_changes(&path, &third).unwrap()["settings"].get("tabWidths"), None);
    }
}
