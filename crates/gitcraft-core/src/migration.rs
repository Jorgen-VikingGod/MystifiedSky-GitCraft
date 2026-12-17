//! One resumable import for a pair of Linux config/state directories.
//!
//! A plan is immutable, replicated before payload writes, and reserves incomplete endpoints.
//! All reads/writes are relative to held directory descriptors; paths are only locators.
//! Older GitCraft versions must be closed before this protocol runs.

use crate::storage::{invalid_record, lock_all, Directory, Identity};
use serde::{Deserialize, Serialize};
use std::{fs::File, io::{self, Read}, path::Path};

const CONFIG_DONE: &str = ".legacy-settings-migrated";
const STATE_DONE: &str = ".legacy-state-migrated";

#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
enum Area { Config, State, Undo }

#[derive(Clone, Copy, Debug, Serialize, Deserialize, PartialEq, Eq)]
enum Input { Legacy, Undo, State }

#[derive(Clone, Debug, Serialize, Deserialize, PartialEq, Eq)]
struct Copy {
    input: Input,
    name: String,
    target: Area,
    output: String,
    identity: Identity,
}

#[derive(Clone, Debug, Serialize, Deserialize, PartialEq, Eq)]
struct Source {
    root: Identity,
    undo: Option<Identity>,
}

struct OpenSource {
    root: Directory,
    undo: Option<Directory>,
}

impl OpenSource {
    fn identity(&self) -> Source {
        Source { root: self.root.id, undo: self.undo.as_ref().map(|undo| undo.id) }
    }

    fn open(path: &Path, owner: u32, expected: Option<&Source>, need_undo: bool) -> io::Result<Option<Self>> {
        let Some(root) = Directory::optional(path)? else { return Ok(None) };
        root.check_owner(owner)?;
        if expected.is_some_and(|expected| expected.root != root.id) { return Err(conflict(path)); }
        let want_undo = need_undo && match expected { Some(source) => source.undo.is_some(), None => root.exists("undo")? };
        let undo = if want_undo {
            let undo = root.child("undo", false)?;
            if expected.is_some() { undo.check_owner(owner)?; }
            Some(undo)
        } else { None };
        let source = Self { root, undo };
        if need_undo && expected.is_some_and(|expected| *expected != source.identity()) { return Err(conflict(path)); }
        Ok(Some(source))
    }
}

#[derive(Clone, Debug, Serialize, Deserialize, PartialEq, Eq)]
struct Plan {
    version: u32,
    config: Identity,
    state: Identity,
    already_complete: [bool; 2],
    source: Option<Source>,
    /// Diagnostic locator only. Resumption opens the caller's root and checks its descriptor.
    source_hint: Option<String>,
    undo_target: Option<Identity>,
    files: Vec<Copy>,
}

impl Plan {
    fn name(&self) -> String { plan_name(self.config, self.state) }

    fn valid(&self) -> bool {
        self.version == 1 && self.files.iter().all(|copy| {
            let same = copy.name == copy.output;
            match (copy.input, copy.target) {
                (Input::Legacy, Area::Config) => self.source.is_some() && same && matches!(copy.name.as_str(), "settings.json" | "settings.json.bak"),
                (Input::Legacy, Area::State) => self.source.is_some() &&
                    ((copy.output == "window.json" && matches!(copy.name.as_str(), "window.json" | "egui-window.json")) ||
                    (same && matches!(copy.name.as_str(), "diagnostics.log" | "diagnostics.previous.log"))),
                (Input::State, Area::State) => copy.name == "egui-window.json" && copy.output == "window.json",
                (Input::Undo, Area::Undo) => same && undo_name(&copy.name) && self.undo_target.is_some() && self.source.as_ref().is_some_and(|source| source.undo.is_some()),
                _ => false,
            }
        }) && self.files.iter().all(|copy| !self.already_complete[if copy.target == Area::Config { 0 } else { 1 }])
    }
}

#[derive(Serialize, Deserialize)]
struct Completion { version: u32, transaction: String }

/// Some(None) denotes a completed profile produced by an earlier development build.
fn completed(directory: &Directory, name: &str) -> io::Result<Option<Option<String>>> {
    let Some(bytes) = directory.read(name)? else { return Ok(None) };
    if bytes == b"1\n" { return Ok(Some(None)); }
    let done: Completion = serde_json::from_slice(&bytes).map_err(|_| invalid_record(&directory.path.join(name)))?;
    if done.version != 1 || !journal_name(&done.transaction) { return Err(invalid_record(&directory.path.join(name))); }
    Ok(Some(Some(done.transaction)))
}

fn plan_name(config: Identity, state: Identity) -> String {
    format!(".legacy-import-{:x}-{:x}-{:x}-{:x}.json", config.device, config.inode, state.device, state.inode)
}

fn journal_name(name: &str) -> bool {
    name.strip_prefix(".legacy-import-").and_then(|name| name.strip_suffix(".json"))
        .is_some_and(|parts| parts.split('-').count() == 4 && parts.split('-').all(|part| !part.is_empty() && part.bytes().all(|b| b.is_ascii_hexdigit())))
}

fn undo_name(name: &str) -> bool {
    name.starts_with("gitcraft-undo-") && name.ends_with(".json") && !name.contains(['/', '\0'])
}

fn read_plan(directory: &Directory, name: &str) -> io::Result<Option<Plan>> {
    let Some(bytes) = directory.read(name)? else { return Ok(None) };
    let plan: Plan = serde_json::from_slice(&bytes).map_err(|_| invalid_record(&directory.path.join(name)))?;
    if !plan.valid() || plan.name() != name { return Err(invalid_record(&directory.path.join(name))); }
    Ok(Some(plan))
}

fn conflict(path: &Path) -> io::Error {
    io::Error::new(io::ErrorKind::InvalidData, tr!("core-system-migration-conflict", path = path.display()))
}

fn check_completion(plan: &Plan, config_done: &Option<Option<String>>, state_done: &Option<Option<String>>, path: &Path) -> io::Result<()> {
    let name = plan.name();
    for (before, done) in plan.already_complete.iter().zip([config_done, state_done]) {
        if (*before && done.is_none()) || (!before && done.as_ref().is_some_and(|transaction| transaction.as_deref() != Some(name.as_str()))) {
            return Err(conflict(path));
        }
    }
    Ok(())
}

/// An incomplete journal reserves its endpoint, even before the first payload is published.
fn check_reservations(directory: &Directory, current: &str) -> io::Result<()> {
    for name in directory.names()?.into_iter().filter(|name| journal_name(name) && name != current) {
        let plan = read_plan(directory, &name)?.ok_or_else(|| invalid_record(&directory.path.join(&name)))?;
        let mut belongs = false;
        for (identity, marker) in [(plan.config, CONFIG_DONE), (plan.state, STATE_DONE)] {
            if identity == directory.id {
                belongs = true;
                if completed(directory, marker)?.is_none() { return Err(conflict(&directory.path.join(&name))); }
            }
        }
        if !belongs && (completed(directory, CONFIG_DONE)?.is_none() && completed(directory, STATE_DONE)?.is_none()) {
            return Err(conflict(&directory.path.join(&name)));
        }
    }
    Ok(())
}

#[allow(clippy::too_many_arguments)]
fn add(plan: &mut Plan, source: &Directory, input: Input, name: &str, target: &Directory, area: Area, output: &str, owner: u32) -> io::Result<()> {
    if target.exists(output)? || !source.exists(name)? { return Ok(()); }
    let file = source.source_file(name, owner)?;
    plan.files.push(Copy { input, name: name.into(), target: area, output: output.into(), identity: Identity::of(&file)? });
    Ok(())
}

fn make_plan(config: &Directory, state: &Directory, source: Option<&OpenSource>, done: [bool; 2], owner: u32) -> io::Result<Plan> {
    let mut plan = Plan { version: 1, config: config.id, state: state.id, already_complete: done,
        source: source.map(OpenSource::identity), source_hint: source.map(|source| source.root.path.display().to_string()),
        undo_target: None, files: Vec::new() };
    if !done[0] && !config.exists("settings.json")? && !config.exists("settings.json.bak")? {
        if let Some(source) = source {
            for name in ["settings.json", "settings.json.bak"] { add(&mut plan, &source.root, Input::Legacy, name, config, Area::Config, name, owner)?; }
        }
    }
    if !done[1] {
        if !state.exists("window.json")? {
            if state.exists("egui-window.json")? {
                add(&mut plan, state, Input::State, "egui-window.json", state, Area::State, "window.json", owner)?;
            } else if let Some(source) = source {
                let name = if source.root.exists("window.json")? { "window.json" } else { "egui-window.json" };
                add(&mut plan, &source.root, Input::Legacy, name, state, Area::State, "window.json", owner)?;
            }
        }
        if let Some(source) = source {
            for name in ["diagnostics.log", "diagnostics.previous.log"] { add(&mut plan, &source.root, Input::Legacy, name, state, Area::State, name, owner)?; }
            if let Some(undo) = &source.undo {
                let names: Vec<_> = undo.names()?.into_iter().filter(|name| undo_name(name)).collect();
                if !names.is_empty() {
                    undo.check_owner(owner)?;
                    let target = state.owned_child("undo", true)?;
                    plan.undo_target = Some(target.id);
                    for name in names { add(&mut plan, undo, Input::Undo, &name, &target, Area::Undo, &name, owner)?; }
                }
            }
        }
    }
    if !plan.files.iter().any(|copy| copy.input == Input::Undo) {
        if let Some(source) = &mut plan.source { source.undo = None; }
        plan.undo_target = None;
    }
    Ok(plan)
}

fn input<'a>(copy: &Copy, source: Option<&'a OpenSource>, state: &'a Directory) -> io::Result<&'a Directory> {
    match copy.input {
        Input::State => Ok(state),
        Input::Legacy => source.map(|source| &source.root).ok_or_else(|| conflict(&state.path)),
        Input::Undo => source.and_then(|source| source.undo.as_ref()).ok_or_else(|| conflict(&state.path)),
    }
}

fn selected_file(copy: &Copy, source: Option<&OpenSource>, state: &Directory, owner: u32) -> io::Result<File> {
    let directory = input(copy, source, state)?;
    let file = directory.source_file(&copy.name, owner)?;
    if Identity::of(&file)? != copy.identity { return Err(conflict(&directory.path.join(&copy.name))); }
    Ok(file)
}

fn validate_preferences(plan: &Plan, source: Option<&OpenSource>, config: &Directory, state: &Directory, owner: u32) -> io::Result<()> {
    if plan.already_complete[0] { return Ok(()); }
    let selected: Vec<_> = plan.files.iter().filter(|copy| copy.target == Area::Config).collect();
    if selected.is_empty() { return Ok(()); }
    let mut readable = false;
    for copy in selected {
        let bytes = if config.exists(&copy.output)? {
            // A different writer's existing destination still wins. Its loader handles recovery.
            config.read(&copy.output)?.unwrap_or_default()
        } else {
            let mut bytes = Vec::new();
            selected_file(copy, source, state, owner)?.read_to_end(&mut bytes)?;
            bytes
        };
        readable |= serde_json::from_slice::<serde_json::Value>(&bytes).is_ok_and(|value| value.is_object());
    }
    if !readable { return Err(io::Error::new(io::ErrorKind::InvalidData, tr!("core-system-migration-no-readable-preferences"))); }
    Ok(())
}

pub(crate) fn migrate(config_path: &Path, state_path: &Path, legacy: Option<&Path>, owner: u32) -> io::Result<()> {
    migrate_with(config_path, state_path, legacy, owner, |_| Ok(()))
}

pub(crate) fn migrate_with(config_path: &Path, state_path: &Path, legacy: Option<&Path>, owner: u32, mut checkpoint: impl FnMut(&str) -> io::Result<()>) -> io::Result<()> {
    let config = Directory::create(config_path)?;
    let state = Directory::create(state_path)?;
    let name = plan_name(config.id, state.id);
    let get_plan = || -> io::Result<Option<Plan>> {
        let first = read_plan(&config, &name)?;
        let second = read_plan(&state, &name)?;
        if first.is_some() && second.is_some() && first != second { return Err(conflict(&config.path.join(&name))); }
        Ok(first.or(second))
    };
    let mut config_done = completed(&config, CONFIG_DONE)?;
    let mut state_done = completed(&state, STATE_DONE)?;
    if config_done.is_some() && state_done.is_some() {
        if let Some(plan) = get_plan()? { check_completion(&plan, &config_done, &state_done, &config.path)?; }
        config.verify_path()?;
        return state.verify_path();
    }
    // Only an unfinished endpoint is written, so a completed one (possibly on a read-only
    // mount) is neither locked for writing nor given a journal.
    let mut lock_files = Vec::new();
    if config_done.is_none() { lock_files.push(config.lock_file(".migration.lock")?); }
    if state_done.is_none() { lock_files.push(state.lock_file(".migration.lock")?); }
    if config_done.is_none() { lock_files.push(config.lock_file("settings.json.lock")?); }
    let _locks = lock_all(lock_files)?;
    config_done = completed(&config, CONFIG_DONE)?;
    state_done = completed(&state, STATE_DONE)?;
    if config_done.is_some() && state_done.is_some() {
        if let Some(plan) = get_plan()? { check_completion(&plan, &config_done, &state_done, &config.path)?; }
        config.verify_path()?;
        return state.verify_path();
    }
    // A completed endpoint is only read, so another transaction's unfinished claim on that
    // directory (for its other role) does not stop this launch from using it.
    if config_done.is_none() { check_reservations(&config, &name)?; }
    if state_done.is_none() { check_reservations(&state, &name)?; }
    let existing = get_plan()?;
    if existing.is_none() && !(config_done.is_some() && state_done.is_some()) {
        for (directory, old, done) in [(&config, ".legacy-settings-selected", &config_done), (&state, ".legacy-state-selected", &state_done)] {
            if done.is_none() && directory.exists(old)? { return Err(conflict(&directory.path.join(old))); }
        }
    }
    if let Some(plan) = &existing { check_completion(plan, &config_done, &state_done, &config.path)?; }
    let need_undo = if state_done.is_some() { false } else if let Some(plan) = &existing {
        let copies: Vec<_> = plan.files.iter().filter(|copy| copy.input == Input::Undo).collect();
        if copies.is_empty() { false } else {
            let target = state.owned_child("undo", false)?;
            if Some(target.id) != plan.undo_target { return Err(conflict(&target.path)); }
            let mut missing = false;
            for copy in copies { missing |= !target.exists(&copy.output)?; }
            missing
        }
    } else { true };
    let source = match existing.as_ref().map(|plan| &plan.source) {
        Some(None) => None, // A recorded no-import decision is immutable too.
        Some(Some(expected)) => {
            let path = legacy.ok_or_else(|| conflict(&config.path.join(&name)))?;
            Some(OpenSource::open(path, owner, Some(expected), need_undo)?.ok_or_else(|| conflict(path))?)
        }
        None => match legacy { Some(path) => OpenSource::open(path, owner, None, need_undo)?, None => None },
    };
    checkpoint("source-opened")?;
    let fresh_selection = existing.is_none();
    let plan = match existing {
        Some(plan) => plan,
        None => make_plan(&config, &state, source.as_ref(), [config_done.is_some(), state_done.is_some()], owner)?,
    };
    if plan.config != config.id || plan.state != state.id { return Err(conflict(&config.path)); }
    check_completion(&plan, &config_done, &state_done, &config.path)?;
    // A new selection that cannot succeed is rejected before it is journaled, so restoring the
    // missing file and retrying considers the repaired source. Resumed plans validate below.
    if fresh_selection && config_done.is_none() { validate_preferences(&plan, source.as_ref(), &config, &state, owner)?; }
    let bytes = serde_json::to_vec(&plan).map_err(io::Error::other)?;
    if config_done.is_none() && read_plan(&config, &name)?.is_none() { config.write(&name, &bytes, false)?; }
    checkpoint("first-journal")?;
    if state_done.is_none() && read_plan(&state, &name)?.is_none() { state.write(&name, &bytes, false)?; }
    if get_plan()?.as_ref() != Some(&plan) { return Err(conflict(&config.path.join(&name))); }
    // Make the state journal's directory entry durable before config can complete.
    if config_done.is_none() { config.sync()?; }
    if state_done.is_none() { state.sync()?; }
    checkpoint("selected")?;
    let undo = match plan.undo_target {
        Some(expected) => {
            let undo = state.owned_child("undo", false)?;
            if undo.id != expected { return Err(conflict(&undo.path)); }
            Some(undo)
        }
        None => None,
    };
    if config_done.is_none() { validate_preferences(&plan, source.as_ref(), &config, &state, owner)?; }
    for (role, directory, marker, done) in [(0, &config, CONFIG_DONE, config_done), (1, &state, STATE_DONE, state_done)] {
        if done.is_some() { continue; }
        for copy in plan.files.iter().filter(|copy| (copy.target == Area::Config) == (role == 0)) {
            let target = if copy.target == Area::Undo { undo.as_ref().ok_or_else(|| conflict(&state.path))? } else { directory };
            if !target.exists(&copy.output)? {
                target.copy(&copy.output, &mut selected_file(copy, source.as_ref(), &state, owner)?, false)?;
            }
            checkpoint(&copy.output)?;
        }
        // The completion marker must never become durable before the Undo entries it describes,
        // including entries a previous interrupted run published but did not sync.
        if role == 1 { if let Some(undo) = &undo { undo.sync()?; } }
        directory.write(marker, &serde_json::to_vec(&Completion { version: 1, transaction: name.clone() }).map_err(io::Error::other)?, false)?;
        if completed(directory, marker)? != Some(Some(name.clone())) { return Err(conflict(&directory.path.join(marker))); }
        checkpoint(if role == 0 { "config-complete" } else { "state-complete" })?;
    }
    config.verify_path()?;
    state.verify_path()?;
    if let Some(undo) = undo { undo.verify_path()?; }
    Ok(())
}
