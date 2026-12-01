//! The workspace dashboard: repositories, their status and multi-repository actions.

use super::App;
use super::dialogs::{Body, Dialog, Field, FieldKind, Pick};
use super::icons::{self, Icon};
use super::manage::{CheckedRepository, RepositoryReads};
use super::theme::{ACCENT, BAD, GOOD, WARN, p};
use super::widgets::{self, Kind, Tip};
use egui::{Align, CornerRadius, FontId, Layout, Rect, RichText, Sense, Stroke, StrokeKind, Ui, pos2, vec2};
use gitcraft_core::workspace::{self, WorkspaceRepo};
use std::collections::HashMap;
use std::path::Path;
use std::sync::{Arc, Mutex};

#[derive(Clone, Copy, PartialEq)]
enum Filter {
    All,
    Changes,
    Behind,
    Missing,
}

impl Filter {
    fn label(self) -> &'static str {
        match self {
            Filter::All => "All",
            Filter::Changes => "Changes",
            Filter::Behind => "Behind",
            Filter::Missing => "Missing",
        }
    }
}

#[derive(Clone, Default)]
struct Status {
    branch: Option<String>,
    changes: usize,
    conflicted: bool,
    ahead: u32,
    behind: u32,
    unavailable: Option<String>,
    fresh: bool,
}

enum RowAction {
    Open(String),
    Fetch(String),
    Pull(String),
    Folder(String),
    Remove(String),
    Clone(String),
    Locate(String),
}

/// Whether a workspace entry is the repository called `identity` (its remote or its old path).
pub(super) fn repo_matches(repo: &WorkspaceRepo, identity: &str) -> bool {
    (!repo.remote.is_empty() && workspace::same_remote(&repo.remote, identity))
        || (!repo.path.is_empty() && super::same_folder(&repo.path, identity))
}

impl App {
    pub(super) fn workspace_record(&self, id: &str) -> Option<serde_json::Value> {
        let list: Vec<serde_json::Value> = self.settings.get("workspaces")?;
        list.into_iter().find(|record| record["id"].as_str() == Some(id))
    }

    fn update_workspace(&mut self, id: &str, then: impl FnOnce(&mut Vec<WorkspaceRepo>)) {
        let mut list: Vec<serde_json::Value> = self.settings.get("workspaces").unwrap_or_default();
        let Some(record) = list.iter_mut().find(|record| record["id"].as_str() == Some(id)) else { return };
        let name = record["name"].as_str().unwrap_or("Workspace").to_owned();
        let mut repos = workspace::repos(record);
        then(&mut repos);
        *record = workspace::record(id, &name, &repos);
        self.settings.set("workspaces", list);
    }

    fn workspace_link(&mut self, id: &str, identity: &str, path: &str) {
        self.update_workspace(id, |repos| {
            if let Some(repo) = repos.iter_mut().find(|repo| repo_matches(repo, identity)) {
                repo.path = path.to_owned();
            }
        });
    }

    fn workspace_remove(&mut self, id: &str, identity: &str) {
        self.update_workspace(id, |repos| repos.retain(|repo| !repo_matches(repo, identity)));
    }

    pub(super) fn workspace_add(&mut self, id: &str, added: Vec<WorkspaceRepo>) {
        self.update_workspace(id, |repos| {
            for repo in added {
                let known = repos.iter_mut().find(|known| {
                    (!known.remote.is_empty() && !repo.remote.is_empty() && workspace::same_remote(&known.remote, &repo.remote))
                        || (!known.path.is_empty() && !repo.path.is_empty() && super::same_folder(&known.path, &repo.path))
                });
                match known {
                    Some(known) => {
                        if known.path.is_empty() {
                            known.path = repo.path;
                        }
                        if known.remote.is_empty() {
                            known.remote = repo.remote;
                        }
                    }
                    None => repos.push(repo),
                }
            }
        });
    }

    /// Show a workspace's repositories, status and bulk actions in one dashboard.
    pub(super) fn workspace_dashboard(&mut self, id: &str) {
        let Some(record) = self.workspace_record(id) else { return };
        let name = record["name"].as_str().unwrap_or("Workspace").to_owned();
        let id = id.to_owned();
        let reads: Arc<Mutex<RepositoryReads>> = Default::default();
        let mut query = String::new();
        let mut filter = Filter::All;
        let draw = move |app: &mut App, ui: &mut Ui| -> bool {
            app.workspace_dashboard_body(ui, &id, &mut query, &mut filter, &reads)
        };
        self.dialog = Some(Dialog::new(&format!("Workspace · {name}"), Body::Custom(Box::new(draw)))
            .width(900.0).cancel_label("Close"));
    }

    fn workspace_dashboard_body(&mut self, ui: &mut Ui, id: &str, query: &mut String, filter: &mut Filter, reads: &Arc<Mutex<RepositoryReads>>) -> bool {
        let c = p();
        let Some(record) = self.workspace_record(id) else { return true };
        let repos = workspace::repos(&record);
        let visible_paths: Vec<String> = repos.iter().filter(|repo| repo.is_local()).map(|repo| repo.path.clone()).collect();
        App::check_repository_rows(reads, &self.ctx, visible_paths.iter());
        let (generation, rows) = {
            let reads = reads.lock().unwrap_or_else(|error| error.into_inner());
            (reads.generation, reads.rows.clone())
        };
        let statuses: HashMap<String, Status> = rows.iter().map(|(path, read)| (path.clone(), status_of(read, generation))).collect();
        let mut changes = 0;
        let mut behind = 0;
        let mut missing = 0;
        let mut conflicts = 0;
        for repo in &repos {
            if !repo.is_local() {
                missing += 1;
                continue;
            }
            if let Some(status) = statuses.get(&repo.path).filter(|status| status.fresh) {
                conflicts += usize::from(status.conflicted);
                changes += usize::from(status.changes > 0);
                behind += usize::from(status.behind > 0);
            }
        }
        let mut export = false;
        let mut add = false;
        let mut clone_missing = false;
        let mut open_all = false;
        let mut run: Option<(Vec<String>, bool)> = None;
        let mut action = None;

        ui.add_space(4.0);
        ui.horizontal(|ui| {
            let noun = if repos.len() == 1 { "repository" } else { "repositories" };
            ui.label(RichText::new(format!("{} {noun}", repos.len())).size(12.5).color(c.fg2));
            let mut note = |count: usize, one: &str, many: &str, color| {
                if count > 0 {
                    ui.label(RichText::new("·").size(12.0).color(c.fg3));
                    ui.label(RichText::new(format!("{count} {}", if count == 1 { one } else { many })).size(12.0).color(color));
                }
            };
            note(conflicts, "conflict", "conflicts", BAD);
            note(changes, "changed", "with changes", WARN);
            note(behind, "behind", "behind", ACCENT);
            note(missing, "missing", "missing", c.fg3);
            ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
                if widgets::button(ui, Kind::Default, Some(Icon::Upload), "Export", 26.0, true).tip("Save this workspace as a file to share or back up").clicked() {
                    export = true;
                }
                if widgets::button(ui, Kind::Default, Some(Icon::Plus), "Add repositories", 26.0, true).tip("Add a local folder or a remote URL").clicked() {
                    add = true;
                }
            });
        });
        ui.add_space(10.0);
        ui.horizontal_wrapped(|ui| {
            let width = (ui.available_width() - 250.0).clamp(180.0, 430.0);
            widgets::field(ui, query, "Search repositories", width, 28.0, 12.5);
            for filter_choice in [Filter::All, Filter::Changes, Filter::Behind, Filter::Missing] {
                let kind = if *filter == filter_choice { Kind::Primary } else { Kind::Default };
                if widgets::button(ui, kind, None, filter_choice.label(), 24.0, true).clicked() {
                    *filter = filter_choice;
                }
            }
        });
        ui.add_space(6.0);
        ui.horizontal_wrapped(|ui| {
            if widgets::button(ui, Kind::Default, None, "Refresh", 26.0, true).tip("Read branch and working-copy status again").clicked() {
                reads.lock().unwrap_or_else(|error| error.into_inner()).refresh();
            }
            if widgets::button(ui, Kind::Default, Some(Icon::CloudDownload), "Fetch all", 26.0, true).tip("Fetch every cloned repository").clicked() {
                run = Some((visible_paths.clone(), false));
            }
            if widgets::button(ui, Kind::Default, Some(Icon::Download), "Pull all", 26.0, true).tip("Pull every cloned repository").clicked() {
                run = Some((visible_paths.clone(), true));
            }
            if widgets::button(ui, Kind::Default, Some(Icon::FolderOpen), "Open all", 26.0, true).tip("Open every cloned repository in tabs").clicked() {
                open_all = true;
            }
            ui.with_layout(Layout::right_to_left(Align::Center), |ui| {
                if missing > 0 && widgets::button(ui, Kind::Primary, Some(Icon::Download), "Clone missing", 26.0, true).tip("Clone the repositories that are not on this machine").clicked() {
                    clone_missing = true;
                }
            });
        });
        ui.add_space(8.0);
        let needle = query.trim().to_lowercase();
        let filtered: Vec<&WorkspaceRepo> = repos.iter().filter(|repo| {
            let text = format!("{} {} {}", repo.name, repo.remote, repo.path).to_lowercase();
            if !needle.is_empty() && !text.contains(&needle) {
                return false;
            }
            match filter {
                Filter::All => true,
                Filter::Changes => statuses.get(&repo.path).is_some_and(|status| status.fresh && (status.changes > 0 || status.conflicted)),
                Filter::Behind => statuses.get(&repo.path).is_some_and(|status| status.fresh && status.behind > 0),
                Filter::Missing => !repo.is_local(),
            }
        }).collect();
        let height = (ui.ctx().content_rect().height() * 0.46).max(180.0);
        egui::ScrollArea::vertical().max_height(height).auto_shrink([false, true]).show(ui, |ui| {
            ui.spacing_mut().item_spacing.y = 4.0;
            if filtered.is_empty() {
                let message = if repos.is_empty() {
                    "This workspace has no repositories yet. Add a folder or a remote URL."
                } else if needle.is_empty() && *filter == Filter::All {
                    "No repositories to show."
                } else {
                    "No repositories match this search or filter."
                };
                ui.add_space(24.0);
                ui.label(RichText::new(message).size(12.5).color(c.fg3));
                ui.add_space(24.0);
            }
            for repo in &filtered {
                if let Some(chosen) = workspace_row(ui, repo, statuses.get(&repo.path)) {
                    action = Some(chosen);
                }
            }
        });
        ui.add_space(4.0);
        ui.label(RichText::new(format!("{} of {} shown", filtered.len(), repos.len())).size(11.0).color(c.fg3));

        if export {
            self.pick_workspace_export(id);
        }
        if add {
            self.add_workspace_repos_dialog(id);
        }
        if clone_missing {
            self.pick_folder("Choose where to clone the missing repositories", Pick::WorkspaceClone(id.to_owned(), None));
        }
        if open_all {
            for path in &visible_paths {
                self.open_repo_checked(path);
            }
        }
        match action {
            Some(RowAction::Open(path)) => self.open_repo_checked(&path),
            Some(RowAction::Fetch(path)) => run = Some((vec![path], false)),
            Some(RowAction::Pull(path)) => run = Some((vec![path], true)),
            Some(RowAction::Folder(path)) => {
                if let Err(error) = gitcraft_core::shell::open_path(Path::new(&path)) {
                    self.toast(false, error);
                }
            }
            Some(RowAction::Remove(identity)) => {
                self.workspace_remove(id, &identity);
                self.toast(true, "Removed the repository from the workspace");
            }
            Some(RowAction::Clone(identity)) => self.pick_folder("Choose where to clone the repository", Pick::WorkspaceClone(id.to_owned(), Some(identity))),
            Some(RowAction::Locate(identity)) => self.pick_folder("Choose the repository folder", Pick::WorkspaceLocate(id.to_owned(), identity)),
            None => {}
        }
        if let Some((paths, pull)) = run {
            self.run_all(paths, pull, reads.clone());
        }
        false
    }

    pub(super) fn pick_workspace_export(&mut self, id: &str) {
        let Some(record) = self.workspace_record(id) else { return };
        let name: String = record["name"].as_str().unwrap_or("workspace").chars()
            .map(|character| if character.is_ascii_alphanumeric() { character } else { '-' }).collect();
        let name = name.trim_matches('-').to_lowercase();
        let name = if name.is_empty() { "workspace".to_owned() } else { name };
        let dialog = craft_dialogs::FileDialog::save().title("Export workspace")
            .file_name(format!("{name}.gitcraft-workspace.json")).filter("GitCraft workspace", &["json"]);
        self.pickers.ask(dialog, Pick::WorkspaceExport(id.to_owned()));
    }

    pub(super) fn export_workspace_file(&mut self, id: &str, file: &str) {
        let Some(record) = self.workspace_record(id) else { return };
        match workspace::export_text(&record).and_then(|text| {
            std::fs::write(file, text).map_err(|error| format!("Could not write the workspace: {error}"))
        }) {
            Ok(()) => {
                let label = Path::new(file).file_name().and_then(|name| name.to_str()).unwrap_or(file);
                self.toast(true, format!("Exported the workspace to {label}"));
            }
            Err(error) => self.toast(false, error),
        }
    }

    pub(super) fn pick_workspace_import(&mut self) {
        let dialog = craft_dialogs::FileDialog::open().title("Choose a GitCraft workspace file")
            .filter("GitCraft workspace", &["json", "gitcraft-workspace"]);
        self.pickers.ask(dialog, Pick::WorkspaceImport);
    }

    pub(super) fn import_workspace_file(&mut self, file: &str) {
        let (name, repos) = match workspace::read_file(Path::new(file)) {
            Ok(imported) => imported,
            Err(error) => return self.toast(false, error),
        };
        let mut list: Vec<serde_json::Value> = self.settings.get("workspaces").unwrap_or_default();
        let base = name;
        let mut name = base.clone();
        let mut copy = 2;
        while list.iter().any(|record| record["name"].as_str() == Some(name.as_str())) {
            name = format!("{base} ({copy})");
            copy += 1;
        }
        let mut id = format!("w{}", chrono::Local::now().timestamp_millis());
        let mut suffix = 1;
        while list.iter().any(|record| record["id"].as_str() == Some(id.as_str())) {
            id = format!("w{}-{suffix}", chrono::Local::now().timestamp_millis());
            suffix += 1;
        }
        let count = repos.len();
        list.push(workspace::record(&id, &name, &repos));
        self.settings.set("workspaces", list);
        self.toast(true, format!("Imported {count} {} into {name}", if count == 1 { "repository" } else { "repositories" }));
        self.workspace_dashboard(&id);
    }

    pub(super) fn add_workspace_repos_dialog(&mut self, id: &str) {
        let mut candidates: Vec<String> = self.tabs.iter().filter_map(|tab| tab.path().map(str::to_owned)).collect();
        for recent in self.settings.recents() {
            if !candidates.iter().any(|known| super::same_folder(known, &recent)) {
                candidates.push(recent);
            }
        }
        let saved = self.workspace_record(id).map(|record| workspace::paths(&record)).unwrap_or_default();
        candidates.retain(|path| !saved.iter().any(|known| super::same_folder(known, path)));
        let list = candidates.clone();
        let mut fields = vec![
            Field::new("url", "Remote URL", FieldKind::Text).placeholder("https://github.com/team/project.git"),
            Field::new("folder", "Local folder", FieldKind::Folder),
        ];
        for (index, path) in candidates.iter().enumerate() {
            fields.push(Field::new(&format!("repo{index}"), path, FieldKind::Check));
        }
        let id = id.to_owned();
        let checked = candidates.len();
        let body = Body::Form {
            intro: "Add a local folder, a remote URL to clone later, or repositories already open in GitCraft.".into(),
            fields,
            grid: false,
        };
        let dialog = Dialog::new("Add repositories", body).choice("Add", Kind::Primary, move |app, values| {
            let mut added = Vec::new();
            let url = values.text("url");
            let url = url.trim();
            if !url.is_empty() {
                if url.starts_with('-') || url.chars().any(char::is_control) {
                    return app.toast(false, "Enter a repository URL or path, without command options");
                }
                added.push(WorkspaceRepo { path: String::new(), remote: url.to_owned(), name: workspace::name_from_remote(url) });
            }
            let folder = values.text("folder");
            let folder = folder.trim();
            if !folder.is_empty() {
                let Some(root) = gitcraft_core::git::repo_root(Path::new(folder)) else {
                    return app.toast(false, format!("{folder} is not a Git repository"));
                };
                added.push(workspace::entry(&root.to_string_lossy()));
            }
            for index in 0..checked {
                if values.flag(&format!("repo{index}")) {
                    added.push(workspace::entry(&list[index]));
                }
            }
            if added.is_empty() {
                return app.toast(false, "Choose a folder, enter a remote, or select a repository");
            }
            app.workspace_add(&id, added);
            app.workspace_dashboard(&id);
        }).checked(move |values| {
            let empty = values.text("url").trim().is_empty() && values.text("folder").trim().is_empty()
                && !(0..checked).any(|index| values.flag(&format!("repo{index}")));
            empty.then(|| "Choose a repository to add".to_owned())
        }).width(620.0);
        self.dialog = Some(dialog);
    }

    /// Clone one repository or every missing one under `root`.
    pub(super) fn clone_workspace_repos(&mut self, id: &str, identity: Option<String>, root: &str) {
        let Some(record) = self.workspace_record(id) else { return };
        let targets: Vec<WorkspaceRepo> = workspace::repos(&record).into_iter()
            .filter(|repo| !repo.remote.is_empty())
            .filter(|repo| match &identity {
                Some(identity) => repo_matches(repo, identity),
                None => !repo.is_local(),
            })
            .collect();
        if targets.is_empty() {
            return self.toast(false, "Every repository in this workspace is already on this machine");
        }
        let total = targets.len();
        let id = id.to_owned();
        let root = root.to_owned();
        let engine = self.engine.clone();
        self.toast(true, format!("Cloning {total} {}…", if total == 1 { "repository" } else { "repositories" }));
        self.spawn(move || {
            let mut cloned = Vec::new();
            let mut errors = Vec::new();
            for repo in targets {
                let identity = if repo.remote.is_empty() { repo.path.clone() } else { repo.remote.clone() };
                let folder = if gitcraft_core::session::valid_clone_folder(&repo.name) {
                    repo.name.clone()
                } else {
                    workspace::name_from_remote(&repo.remote)
                };
                let candidate = Path::new(&root).join(&folder);
                let linked = gitcraft_core::git::repo_root(&candidate).filter(|candidate| {
                    let found = workspace::entry(&candidate.to_string_lossy()).remote;
                    found.is_empty() || workspace::same_remote(&found, &repo.remote)
                }).map(|candidate| candidate.to_string_lossy().into_owned());
                // A free folder keeps the workspace's name; a busy one gets Git's numbered suggestion.
                let options = (!candidate.exists()).then(|| gitcraft_core::session::CloneOptions {
                    folder_name: Some(folder.clone()),
                    ..Default::default()
                });
                let result = linked.map_or_else(
                    || gitcraft_core::session::clone_repo(&engine, &repo.remote, &root, options),
                    Ok,
                );
                match result {
                    Ok(path) => cloned.push((identity, path)),
                    Err(error) => errors.push(format!("{}: {error}", repo.name)),
                }
            }
            super::Msg::Apply(Box::new(move |app: &mut App| {
                for (identity, path) in &cloned {
                    app.workspace_link(&id, identity, path);
                }
                let count = cloned.len();
                if errors.is_empty() {
                    app.toast(true, format!("Cloned {count} of {total} {}", if total == 1 { "repository" } else { "repositories" }));
                } else {
                    app.toast(false, format!("Cloned {count} of {total} repositories. {}", errors.join(" · ")));
                }
            }))
        });
    }

    /// Point a workspace entry at an existing clone of the repository.
    pub(super) fn locate_workspace_repo(&mut self, id: &str, identity: &str, folder: &str) {
        let folder = folder.to_owned();
        let identity = identity.to_owned();
        let id = id.to_owned();
        self.spawn(move || {
            let Some(root) = gitcraft_core::git::repo_root(Path::new(&folder)) else {
                return super::Msg::Toast(false, format!("{folder} is not a Git repository"));
            };
            let root = root.to_string_lossy().into_owned();
            let found = workspace::entry(&root);
            super::Msg::Apply(Box::new(move |app: &mut App| {
                let saved = app.workspace_record(&id).map(|record| workspace::repos(&record)).unwrap_or_default();
                let Some(saved) = saved.into_iter().find(|repo| repo_matches(repo, &identity)) else { return };
                if !saved.remote.is_empty() && !found.remote.is_empty() && !workspace::same_remote(&saved.remote, &found.remote) {
                    return app.toast(false, format!("{} has a different origin ({})", root, found.remote));
                }
                app.workspace_link(&id, &identity, &root);
                app.toast(true, format!("Linked {}", found.name));
            }))
        });
    }
}

fn status_of(read: &CheckedRepository, generation: u64) -> Status {
    Status {
        branch: read.summary.branch.clone(),
        changes: read.summary.changes,
        conflicted: read.summary.conflicted,
        ahead: read.summary.ahead,
        behind: read.summary.behind,
        unavailable: read.summary.unavailable.clone(),
        fresh: read.generation == generation,
    }
}

fn workspace_row(ui: &mut Ui, repo: &WorkspaceRepo, status: Option<&Status>) -> Option<RowAction> {
    let c = p();
    let width = ui.available_width();
    let (rect, response) = ui.allocate_exact_size(vec2(width, 56.0), Sense::hover());
    let hovered = response.hovered() || ui.rect_contains_pointer(rect);
    if hovered {
        ui.painter().rect_filled(rect, CornerRadius::same(6), c.hoverrow);
    }
    let local = repo.is_local();
    let status_text = if repo.path.is_empty() {
        Some(("Not cloned".to_owned(), c.fg3))
    } else if !local {
        Some(("Folder not found".to_owned(), BAD))
    } else {
        match status {
            Some(status) if !status.fresh => Some(("Checking…".to_owned(), c.fg3)),
            Some(status) => Some(status_label(status)),
            None => Some(("Checking…".to_owned(), c.fg3)),
        }
    };
    let dot = match status_text.as_ref() {
        Some((_, color)) => *color,
        None => c.fg3,
    };
    ui.painter().circle_filled(pos2(rect.left() + 18.0, rect.center().y), 4.0, dot);

    let text_width = (width - 150.0 - 300.0).max(90.0);
    let name = if repo.name.is_empty() { workspace::name_from_remote(&repo.remote) } else { repo.name.clone() };
    let name_galley = widgets::fit(ui, &name, super::fonts::semibold(13.0), c.fg, text_width);
    ui.painter().galley(pos2(rect.left() + 32.0, rect.top() + 11.0), name_galley, c.fg);
    let subtitle = if repo.remote.is_empty() { repo.path.clone() } else { repo.remote.clone() };
    let subtitle_galley = widgets::fit_path(ui, &subtitle, FontId::proportional(11.0), c.fg3, text_width);
    ui.painter().galley(pos2(rect.left() + 32.0, rect.top() + 32.0), subtitle_galley, c.fg3);
    let name_rect = Rect::from_min_size(pos2(rect.left() + 32.0, rect.top() + 6.0), vec2(text_width, 42.0));
    let full = if !repo.remote.is_empty() && !repo.path.is_empty() { format!("{}\n{}", repo.remote, repo.path) } else { subtitle.clone() };
    ui.interact(name_rect, ui.scope_id().with(("workspace_repo", &repo.remote, &repo.path)), Sense::hover()).tip(full);

    let mut action = None;
    let mut right = rect.right() - 10.0;
    if local {
        let buttons = [
            (Icon::FolderOpen, "Open repository", 0_u8),
            (Icon::CloudDownload, "Fetch repository", 1),
            (Icon::Download, "Pull repository", 2),
            (Icon::Folder, "Open in file manager", 3),
            (Icon::Trash2, "Remove from workspace", 4),
        ];
        for (icon, tip, what) in buttons {
            let area = Rect::from_center_size(pos2(right - 11.0, rect.center().y), vec2(24.0, 24.0));
            let hit = ui.interact(area, ui.scope_id().with(("workspace_action", &repo.path, what)), Sense::click()).tip(tip);
            icons::paint(ui, area, icon, 14.0, if hit.hovered() { c.white(1.0) } else { c.fg2 });
            if hit.clicked() {
                action = Some(match what {
                    0 => RowAction::Open(repo.path.clone()),
                    1 => RowAction::Fetch(repo.path.clone()),
                    2 => RowAction::Pull(repo.path.clone()),
                    3 => RowAction::Folder(repo.path.clone()),
                    _ => RowAction::Remove(if repo.remote.is_empty() { repo.path.clone() } else { repo.remote.clone() }),
                });
            }
            right -= 26.0;
        }
    } else {
        let identity = if repo.remote.is_empty() { repo.path.clone() } else { repo.remote.clone() };
        if !repo.remote.is_empty() {
            let clone = Rect::from_min_size(pos2(right - 56.0, rect.center().y - 12.0), vec2(56.0, 24.0));
            let hit = ui.interact(clone, ui.scope_id().with(("workspace_clone", &identity)), Sense::click()).tip("Clone this repository");
            let fill = ACCENT.gamma_multiply(if hit.hovered() { 0.32 } else { 0.2 });
            ui.painter().rect(clone, CornerRadius::same(4), fill, Stroke::new(1.0, ACCENT), StrokeKind::Inside);
            ui.painter().text(clone.center(), egui::Align2::CENTER_CENTER, "Clone", FontId::proportional(11.5), c.white(1.0));
            if hit.clicked() {
                action = Some(RowAction::Clone(identity.clone()));
            }
            right -= 62.0;
        }
        let locate = Rect::from_min_size(pos2(right - 58.0, rect.center().y - 12.0), vec2(58.0, 24.0));
        let hit = ui.interact(locate, ui.scope_id().with(("workspace_locate", &identity)), Sense::click()).tip("Use a folder that already has this repository");
        ui.painter().text(locate.center(), egui::Align2::CENTER_CENTER, "Locate…", FontId::proportional(11.5), if hit.hovered() { c.white(1.0) } else { c.link });
        if hit.clicked() {
            action = Some(RowAction::Locate(identity));
        }
        right -= 64.0;
    }

    let stats = Rect::from_min_max(pos2(rect.left() + 32.0 + text_width, rect.top()), pos2(right, rect.bottom()));
    let painter = ui.painter().with_clip_rect(stats);
    let mut x = right;
    if let Some((label, color)) = &status_text {
        let galley = widgets::fit(ui, label, FontId::proportional(11.5), *color, 110.0);
        let area = Rect::from_min_size(pos2(x - galley.size().x, rect.center().y - galley.size().y / 2.0), galley.size());
        painter.galley(area.min, galley, *color);
        let tip = status.and_then(|status| status.unavailable.as_deref()).unwrap_or(label);
        ui.interact(area, ui.scope_id().with(("workspace_status", &repo.path, label)), Sense::hover()).tip(tip);
        x -= 118.0;
    }
    if local && let Some(status) = status.filter(|status| status.fresh) {
        if status.ahead > 0 || status.behind > 0 {
            let text = format!("↑{} ↓{}", status.ahead, status.behind);
            let galley = painter.layout_no_wrap(text, FontId::proportional(11.5), c.fg2);
            let width = galley.size().x;
            painter.galley(pos2(x - width, rect.center().y - galley.size().y / 2.0), galley, c.fg2);
            x -= width + 10.0;
        }
        if let Some(branch) = &status.branch {
            let galley = widgets::fit(ui, branch, FontId::proportional(11.0), c.white(0.85), 130.0);
            let chip = galley.size().x + 26.0;
            if x - chip > stats.left() {
                let area = Rect::from_min_size(pos2(x - chip, rect.center().y - 10.0), vec2(chip, 20.0));
                painter.rect_filled(area, CornerRadius::same(4), c.white(0.08));
                icons::paint(ui, Rect::from_center_size(pos2(area.left() + 11.0, area.center().y), vec2(11.0, 11.0)), Icon::GitBranch, 11.0, c.fg2);
                painter.galley(pos2(area.left() + 19.0, area.center().y - galley.size().y / 2.0), galley, c.white(0.85));
            }
        }
    }
    action
}

fn status_label(status: &Status) -> (String, egui::Color32) {
    if status.unavailable.is_some() {
        ("Unavailable".to_owned(), BAD)
    } else if status.conflicted {
        ("Conflicts".to_owned(), BAD)
    } else if status.changes > 0 {
        (format!("{} change{}", status.changes, if status.changes == 1 { "" } else { "s" }), WARN)
    } else {
        ("Clean".to_owned(), GOOD)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::app::StartOptions;

    #[test]
    fn status_labels_name_the_most_important_problem() {
        assert_eq!(status_label(&Status::default()).0, "Clean");
        assert_eq!(status_label(&Status { changes: 1, ..Default::default() }).0, "1 change");
        assert_eq!(status_label(&Status { changes: 3, ..Default::default() }).0, "3 changes");
        assert_eq!(status_label(&Status { changes: 2, conflicted: true, ..Default::default() }).0, "Conflicts");
        assert_eq!(status_label(&Status { unavailable: Some("gone".into()), ..Default::default() }).0, "Unavailable");
    }

    #[test]
    fn cloning_missing_repositories_fills_their_local_path() {
        let base = std::env::temp_dir().join(format!(
            "gitcraft-workspace-clone-{}-{}",
            std::process::id(),
            std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos(),
        ));
        let source = base.join("source");
        std::fs::create_dir_all(&source).unwrap();
        assert!(gitcraft_core::git::run(&source, &["init", "-b", "main"]).ok);
        assert!(gitcraft_core::git::run(&source, &["config", "user.name", "Test"]).ok);
        assert!(gitcraft_core::git::run(&source, &["config", "user.email", "test@example.test"]).ok);
        std::fs::write(source.join("README"), "hello\n").unwrap();
        assert!(gitcraft_core::git::run(&source, &["add", "README"]).ok);
        assert!(gitcraft_core::git::run(&source, &["commit", "-qm", "first"]).ok);
        let clones = base.join("clones");
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([{"id": "a", "name": "Alpha", "repos": [
            {"remote": source.to_string_lossy(), "name": "project"},
        ]}]));
        app.clone_workspace_repos("a", None, &clones.to_string_lossy());
        let mut waited = 0;
        while waited < 200 {
            let messages = app.inbox.take();
            if messages.is_empty() {
                std::thread::sleep(std::time::Duration::from_millis(50));
                waited += 1;
                continue;
            }
            for message in messages {
                app.handle(message);
            }
            break;
        }
        let workspaces: Vec<serde_json::Value> = app.settings.get("workspaces").unwrap();
        let repo = &workspace::repos(&workspaces[0])[0];
        assert_eq!(repo.path, clones.join("project").to_string_lossy());
        assert!(Path::new(&repo.path).join("README").is_file());
        let _ = std::fs::remove_dir_all(&base);
    }

    #[test]
    fn the_dashboard_offers_clone_and_locate_for_a_missing_repository() {
        let ctx = egui::Context::default();
        let cc = eframe::CreationContext::_new_kittest(ctx.clone());
        let mut app = App::new(&cc, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([{"id": "a", "name": "Alpha", "repos": [
            {"remote": "https://example.test/team/api.git", "name": "api"},
        ]}]));
        app.workspace_dashboard("a");
        let render = |app: &mut App| ctx.run_ui(egui::RawInput {
            screen_rect: Some(egui::Rect::from_min_size(egui::Pos2::ZERO, egui::vec2(1200.0, 900.0))),
            ..Default::default()
        }, |_| app.draw_dialog(&ctx));
        render(&mut app).textures_delta.clear();
        let mut output = render(&mut app);
        let texts: Vec<_> = output.shapes.iter().filter_map(|shape| match &shape.shape {
            egui::Shape::Text(text) => Some(text.galley.text().to_owned()),
            _ => None,
        }).collect();
        output.textures_delta.clear();
        assert!(texts.iter().any(|text| text == "1 repository"));
        assert!(texts.iter().any(|text| text == "1 missing"));
        assert!(texts.iter().any(|text| text == "Not cloned"));
        assert!(texts.iter().any(|text| text == "Clone"));
        assert!(texts.iter().any(|text| text == "Locate…"));
    }

    #[test]
    fn an_imported_workspace_keeps_remote_only_repositories() {
        let base = std::env::temp_dir().join(format!(
            "gitcraft-workspace-import-{}-{}",
            std::process::id(),
            std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos(),
        ));
        std::fs::create_dir_all(&base).unwrap();
        let file = base.join("Alpha.gitcraft-workspace.json");
        std::fs::write(&file, r#"{"format":"gitcraft-workspace","version":1,"name":"Alpha","repos":[{"remote":"https://example.test/team/api.git","name":"api"}]}"#).unwrap();
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        app.import_workspace_file(&file.to_string_lossy());
        let workspaces: Vec<serde_json::Value> = app.settings.get("workspaces").unwrap();
        assert_eq!(workspaces.len(), 1);
        assert_eq!(workspaces[0]["name"], "Alpha");
        let repos = workspace::repos(&workspaces[0]);
        assert_eq!(repos.len(), 1);
        assert_eq!(repos[0].remote, "https://example.test/team/api.git");
        assert!(repos[0].path.is_empty());
        assert_eq!(app.dialog.as_ref().map(|dialog| dialog.title.as_str()), Some("Workspace · Alpha"));
        let _ = std::fs::remove_dir_all(&base);
    }

    #[test]
    fn linking_a_clone_fills_the_remote_only_entry() {
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([{"id": "a", "name": "Alpha", "repos": [
            {"remote": "https://example.test/team/api.git", "name": "api"},
        ]}]));
        app.workspace_link("a", "https://example.test/team/api", "/dev/api");
        let workspaces: Vec<serde_json::Value> = app.settings.get("workspaces").unwrap();
        assert_eq!(workspace::repos(&workspaces[0])[0].path, "/dev/api");
    }

    #[test]
    fn adding_the_same_remote_twice_keeps_one_entry() {
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([{"id": "a", "name": "Alpha", "repos": []}]));
        let repo = WorkspaceRepo { path: String::new(), remote: "https://example.test/team/api.git".into(), name: "api".into() };
        app.workspace_add("a", vec![repo.clone()]);
        app.workspace_add("a", vec![WorkspaceRepo { remote: "https://example.test/team/api".into(), ..repo }]);
        let workspaces: Vec<serde_json::Value> = app.settings.get("workspaces").unwrap();
        assert_eq!(workspace::repos(&workspaces[0]).len(), 1);
    }
}
