//! The Workspaces tab: the list of workspaces, with creation, import, export and deletion,
//! and the selected workspace's repositories.

use super::dialogs::Pick;
use super::icons::{self, Icon};
use super::theme::{ACCENT, BAD, WARN, p};
use super::widgets::{self, Kind, Tip};
use super::{App, Tab, TabKind};
use egui::{CornerRadius, FontId, Layout, Rect, RichText, Sense, Stroke, Ui, pos2, vec2};
use gitcraft_core::workspace::{self, WorkspaceRepo};
use std::collections::HashSet;

#[derive(Default)]
pub(super) struct PageUi {
    query: String,
    pub(super) selected: Option<String>,
    creating: Option<Creating>,
    delete: Option<String>,
}

pub(super) struct Creating {
    name: String,
    candidates: Vec<String>,
    selected: HashSet<String>,
}

#[derive(Default)]
struct Actions {
    new: bool,
    import_editor: bool,
    import_gitcraft: bool,
    select: Option<String>,
    export: Option<String>,
    remove: Option<String>,
    create: bool,
    cancel_create: bool,
    confirm_delete: bool,
    cancel_delete: bool,
}

/// The colour that identifies a workspace on its repository tabs.
pub(super) fn color_of(record: &serde_json::Value) -> egui::Color32 {
    if let Some(index) = record["color"].as_u64() {
        return super::widgets::lane_color(index as usize);
    }
    use std::hash::{Hash, Hasher};
    let mut hasher = std::collections::hash_map::DefaultHasher::new();
    record["id"].as_str().unwrap_or("").hash(&mut hasher);
    super::widgets::lane_color(hasher.finish() as usize)
}

/// The first palette colour no workspace uses yet.
pub(super) fn next_color_index(list: &[serde_json::Value]) -> usize {
    let used: Vec<usize> = list.iter().filter_map(|record| record["color"].as_u64().map(|index| index as usize)).collect();
    (0..super::widgets::LANE_COLORS.len()).find(|index| !used.contains(index)).unwrap_or(list.len())
}

/// A new workspace id that no record in `list` uses.
pub(super) fn unique_workspace_id(list: &[serde_json::Value]) -> String {
    let mut id = format!("w{}", chrono::Local::now().timestamp_millis());
    let mut suffix = 1;
    while list.iter().any(|record| record["id"].as_str() == Some(id.as_str())) {
        id = format!("w{}-{suffix}", chrono::Local::now().timestamp_millis());
        suffix += 1;
    }
    id
}

impl App {
    pub(super) fn open_workspaces_tab(&mut self) {
        if let Some(tab) = self.tabs.iter().find(|tab| tab.kind == TabKind::Workspaces) {
            self.active = tab.id;
            return;
        }
        let tab = Tab { id: self.take_id(), kind: TabKind::Workspaces, title: "Workspaces".into() };
        let tab_id = tab.id;
        let active = self.active;
        match self.tabs.iter_mut().find(|tab| tab.id == active && tab.kind == TabKind::Start) {
            Some(start) => *start = tab,
            None => self.tabs.push(tab),
        }
        self.active = tab_id;
        self.remember_tabs();
    }

    pub(super) fn workspaces_page(&mut self, ui: &mut Ui) {
        let mut state = std::mem::take(&mut self.workspaces_page);
        egui::Frame::new().inner_margin(egui::Margin::symmetric(26, 16)).show(ui, |ui| {
            ui.set_width(ui.available_width());
            self.workspaces_body(ui, &mut state);
        });
        self.workspaces_page = state;
    }

    /// Every repository saved in a workspace, with its workspace name and colour.
    pub(super) fn workspace_memberships(&self) -> Vec<(String, String, egui::Color32)> {
        let list: Vec<serde_json::Value> = self.settings.get("workspaces").unwrap_or_default();
        list.iter().flat_map(|record| {
            let name = record["name"].as_str().unwrap_or("Workspace").to_owned();
            let color = color_of(record);
            workspace::repos(record).into_iter().filter(|repo| !repo.path.is_empty()).map(move |repo| (repo.path.clone(), name.clone(), color)).collect::<Vec<_>>()
        }).collect()
    }

    pub(super) fn set_workspace_color(&mut self, id: &str, index: usize) {
        let mut list: Vec<serde_json::Value> = self.settings.get("workspaces").unwrap_or_default();
        if let Some(record) = list.iter_mut().find(|record| record["id"].as_str() == Some(id)) {
            record["color"] = serde_json::json!(index);
            self.settings.set("workspaces", list);
        }
    }

    fn new_workspace_form(&self) -> Creating {
        let mut candidates: Vec<String> = self.tabs.iter().filter_map(|tab| tab.path().map(str::to_owned)).collect();
        for recent in self.settings.recents() {
            if !candidates.iter().any(|known| super::same_folder(known, &recent)) {
                candidates.push(recent);
            }
        }
        Creating { name: String::new(), candidates, selected: HashSet::new() }
    }

    /// Create a workspace from a name and local folders, returning its id.
    pub(super) fn create_workspace(&mut self, name: &str, paths: Vec<String>) -> Option<String> {
        let name = name.trim();
        if name.is_empty() {
            return None;
        }
        let mut list: Vec<serde_json::Value> = self.settings.get("workspaces").unwrap_or_default();
        let id = unique_workspace_id(&list);
        let color = next_color_index(&list);
        let mut seen: Vec<String> = Vec::new();
        let repos: Vec<WorkspaceRepo> = paths.into_iter().filter(|path| {
            if seen.iter().any(|known| super::same_folder(known, path)) {
                false
            } else {
                seen.push(path.clone());
                true
            }
        }).map(|path| workspace::entry(&path)).collect();
        let mut record = workspace::record(&id, name, &repos);
        record["color"] = serde_json::json!(color);
        list.push(record);
        self.settings.set("workspaces", list);
        Some(id)
    }

    fn delete_workspace(&mut self, id: &str) {
        let mut list: Vec<serde_json::Value> = self.settings.get("workspaces").unwrap_or_default();
        list.retain(|record| record["id"].as_str() != Some(id));
        self.settings.set("workspaces", list);
        if self.settings.value("activeWorkspace").and_then(|value| value.as_str()) == Some(id) {
            self.settings.set("activeWorkspace", serde_json::Value::Null);
        }
        self.workspace_ui.remove(id);
        self.toast(true, "Deleted the workspace");
    }

    fn workspaces_body(&mut self, ui: &mut Ui, state: &mut PageUi) {
        let c = p();
        let workspaces: Vec<serde_json::Value> = self.settings.get("workspaces").unwrap_or_default();
        if state.selected.as_ref().is_some_and(|id| !workspaces.iter().any(|record| record["id"].as_str() == Some(id.as_str()))) {
            state.selected = None;
        }
        let mut actions = Actions::default();

        ui.add_space(2.0);
        ui.horizontal(|ui| {
            ui.vertical(|ui| {
                ui.label(RichText::new("WORKSPACES").size(10.0).color(c.fg3));
                ui.label(RichText::new("Workspaces").size(22.0).color(c.fg));
            });
            ui.with_layout(Layout::right_to_left(egui::Align::Center), |ui| {
                if widgets::button(ui, Kind::Primary, Some(Icon::Plus), "New workspace", 28.0, true).clicked() {
                    actions.new = true;
                }
                let import = widgets::button(ui, Kind::Default, Some(Icon::FileDown), "Import", 28.0, true);
                egui::Popup::menu(&import).id(egui::Id::unique("workspaces_import")).show(|ui| {
                    if ui.button("Editor workspace file…").clicked() {
                        ui.close();
                        actions.import_editor = true;
                    }
                    if ui.button("GitCraft workspace file…").clicked() {
                        ui.close();
                        actions.import_gitcraft = true;
                    }
                });
            });
        });
        ui.add_space(10.0);

        let narrow = ui.available_width() < 780.0;
        let has_detail = state.creating.is_some() || state.delete.is_some() || state.selected.is_some();
        if narrow && has_detail {
            if widgets::link(ui, "← All workspaces", 12.0).clicked() {
                state.selected = None;
                state.creating = None;
                state.delete = None;
            }
            ui.add_space(6.0);
            let height = ui.available_height();
            ui.allocate_ui_with_layout(vec2(ui.available_width(), height), Layout::top_down(egui::Align::Min), |ui| {
                self.workspaces_detail_pane(ui, state, &workspaces, &mut actions);
            });
        } else {
            let height = ui.available_height();
            let list_width = if narrow { ui.available_width() } else { 270.0 };
            ui.horizontal_top(|ui| {
                ui.allocate_ui_with_layout(vec2(list_width, height), Layout::top_down(egui::Align::Min), |ui| {
                    self.workspaces_list_pane(ui, state, &workspaces, &mut actions);
                });
                if !narrow {
                    ui.add_space(12.0);
                    let width = ui.available_width();
                    ui.allocate_ui_with_layout(vec2(width, height), Layout::top_down(egui::Align::Min), |ui| {
                        self.workspaces_detail_pane(ui, state, &workspaces, &mut actions);
                    });
                }
            });
        }

        if actions.import_editor {
            let dialog = craft_dialogs::FileDialog::open().title("Choose a .code-workspace file").filter("Editor workspace", &["code-workspace"]);
            self.pickers.ask(dialog, Pick::ImportEditorWorkspace);
        }
        if actions.import_gitcraft {
            self.pick_workspace_import();
        }
        if let Some(id) = actions.select {
            state.selected = Some(id.clone());
            state.creating = None;
            state.delete = None;
            self.settings.set("activeWorkspace", &id);
        }
        if actions.new {
            state.creating = Some(self.new_workspace_form());
            state.delete = None;
        }
        if actions.cancel_create {
            state.creating = None;
        }
        if let Some(id) = actions.export {
            self.pick_workspace_export(&id);
        }
        if let Some(id) = actions.remove {
            state.delete = Some(id);
            state.creating = None;
        }
        if actions.cancel_delete {
            state.delete = None;
        }
        if actions.create {
            if let Some(form) = state.creating.take() {
                let name = form.name.trim().to_owned();
                let paths = form.candidates.iter().filter(|path| form.selected.contains(*path)).cloned().collect();
                if let Some(id) = self.create_workspace(&name, paths) {
                    self.select_workspace(&id);
                    state.selected = Some(id.clone());
                    self.toast(true, format!("Created the {name} workspace"));
                }
            }
        }
        if actions.confirm_delete && let Some(id) = state.delete.take() {
            let selected = state.selected.as_deref() == Some(id.as_str());
            self.delete_workspace(&id);
            if selected {
                state.selected = workspaces.iter()
                    .filter_map(|record| record["id"].as_str())
                    .find(|other| *other != id)
                    .map(str::to_owned);
                if let Some(next) = state.selected.clone() {
                    self.settings.set("activeWorkspace", next);
                }
            }
        }
    }

    fn workspaces_list_pane(&mut self, ui: &mut Ui, state: &mut PageUi, workspaces: &[serde_json::Value], actions: &mut Actions) {
        let c = p();
        let width = (ui.available_width() - 4.0).max(80.0);
        ui.horizontal(|ui| {
            widgets::field(ui, &mut state.query, "Search workspaces", width, 28.0, 12.5);
        });
        ui.add_space(6.0);
        let needle = state.query.trim().to_lowercase();
        let shown: Vec<&serde_json::Value> = workspaces.iter()
            .filter(|record| needle.is_empty() || record["name"].as_str().unwrap_or("").to_lowercase().contains(&needle))
            .collect();
        if shown.is_empty() {
            ui.add_space(6.0);
            let message = if workspaces.is_empty() {
                "No workspaces yet. Create one to group repositories."
            } else {
                "No workspaces match this search."
            };
            ui.label(RichText::new(message).size(12.0).color(c.fg3));
            return;
        }
        let height = (ui.available_height() - 4.0).max(100.0);
        egui::ScrollArea::vertical().id_salt("workspace_list").max_height(height).auto_shrink([false, true]).show(ui, |ui| {
            for record in shown {
                let Some(id) = record["id"].as_str() else { continue };
                let name = record["name"].as_str().unwrap_or("Workspace");
                let repos = workspace::repos(record);
                let missing = repos.iter().filter(|repo| !repo.is_local()).count();
                let selected = state.selected.as_deref() == Some(id);
                let (rect, response) = ui.allocate_exact_size(vec2(ui.available_width(), 46.0), Sense::click());
                response.widget_info(|| egui::WidgetInfo::selected(egui::Role::Button, true, selected, name));
                let hovered = response.hovered() || ui.rect_contains_pointer(rect);
                if selected {
                    ui.painter().rect_filled(rect, CornerRadius::same(5), c.selrow);
                    ui.painter().rect_filled(Rect::from_min_size(rect.min, vec2(3.0, rect.height())), CornerRadius::ZERO, ACCENT);
                } else if hovered {
                    ui.painter().rect_filled(rect, CornerRadius::same(5), c.hoverrow);
                }
                let glyph = Rect::from_center_size(pos2(rect.left() + 18.0, rect.center().y), vec2(14.0, 14.0));
                icons::paint(ui, glyph, Icon::Layers, 14.0, color_of(record));
                let room = (rect.width() - 72.0).max(60.0);
                let name_galley = widgets::fit(ui, name, super::fonts::semibold(12.5), c.fg, room);
                ui.painter().galley(pos2(rect.left() + 34.0, rect.center().y - 8.0 - name_galley.size().y / 2.0), name_galley, c.fg);
                let noun = if repos.len() == 1 { "repository" } else { "repositories" };
                let detail = if missing > 0 { format!("{} {noun} · {missing} missing", repos.len()) } else { format!("{} {noun}", repos.len()) };
                let detail_galley = widgets::fit(ui, &detail, FontId::proportional(11.0), if missing > 0 { WARN } else { c.fg3 }, room);
                ui.painter().galley(pos2(rect.left() + 34.0, rect.center().y + 8.0 - detail_galley.size().y / 2.0), detail_galley, if missing > 0 { WARN } else { c.fg3 });
                if hovered || selected {
                    let mut right = rect.right() - 8.0;
                    for (icon, tip, what) in [(Icon::Trash2, "Delete workspace", 1_u8), (Icon::Upload, "Export workspace", 0)] {
                        let area = Rect::from_center_size(pos2(right - 11.0, rect.center().y), vec2(24.0, 24.0));
                        let hit = ui.interact(area, ui.scope_id().with(("workspace_list_action", id, what)), Sense::click()).tip(tip);
                        icons::paint(ui, area, icon, 13.0, if hit.hovered() { c.white(1.0) } else { c.fg2 });
                        if hit.clicked() {
                            if what == 0 {
                                actions.export = Some(id.to_owned());
                            } else {
                                actions.remove = Some(id.to_owned());
                            }
                        }
                        right -= 24.0;
                    }
                }
                if response.clicked() {
                    actions.select = Some(id.to_owned());
                }
                ui.add_space(2.0);
            }
        });
    }

    fn workspaces_detail_pane(&mut self, ui: &mut Ui, state: &mut PageUi, workspaces: &[serde_json::Value], actions: &mut Actions) {
        let c = p();
        if let Some(form) = &mut state.creating {
            self.workspace_create_form(ui, form, actions);
            return;
        }
        if let Some(id) = state.delete.clone() {
            let name = workspaces.iter().find(|record| record["id"].as_str() == Some(id.as_str()))
                .and_then(|record| record["name"].as_str()).unwrap_or("this workspace").to_owned();
            egui::Frame::new().fill(BAD.gamma_multiply(0.12)).stroke(Stroke::new(1.0, BAD.gamma_multiply(0.5)))
                .corner_radius(CornerRadius::same(6)).inner_margin(14).show(ui, |ui| {
                    ui.set_width(ui.available_width().min(560.0));
                    ui.label(RichText::new(format!("Delete the {name} workspace?")).size(14.0).color(c.fg));
                    ui.add_space(4.0);
                    ui.label(RichText::new("Its repositories stay on disk. Only the workspace is removed.").size(12.0).color(c.fg3));
                    ui.add_space(10.0);
                    ui.horizontal(|ui| {
                        if widgets::button(ui, Kind::Danger, None, "Delete workspace", 28.0, true).clicked() {
                            actions.confirm_delete = true;
                        }
                        if widgets::button(ui, Kind::Default, None, "Cancel", 28.0, true).clicked() {
                            actions.cancel_delete = true;
                        }
                    });
                });
            return;
        }
        let Some(id) = state.selected.clone() else {
            ui.add_space(24.0);
            ui.label(RichText::new("Select a workspace to see its repositories and actions.").size(12.5).color(c.fg3));
            return;
        };
        self.workspace_detail(ui, &id);
    }

    fn workspace_create_form(&mut self, ui: &mut Ui, form: &mut Creating, actions: &mut Actions) {
        let c = p();
        egui::Frame::new().fill(c.white(0.03)).stroke(Stroke::new(1.0, c.white(0.08)))
            .corner_radius(CornerRadius::same(6)).inner_margin(14).show(ui, |ui| {
                ui.set_width(ui.available_width().min(620.0));
                ui.label(RichText::new("New workspace").size(14.0).color(c.fg));
                ui.add_space(6.0);
                widgets::field(ui, &mut form.name, "Workspace name", ui.available_width().min(380.0), 28.0, 12.5);
                ui.add_space(8.0);
                if form.candidates.is_empty() {
                    ui.label(RichText::new("Open or clone some repositories first, or add them from the workspace dashboard.").size(12.0).color(c.fg3));
                } else {
                    ui.horizontal(|ui| {
                        ui.label(RichText::new("Repositories").size(11.5).color(c.fg2));
                        ui.with_layout(Layout::right_to_left(egui::Align::Center), |ui| {
                            if widgets::link(ui, "Clear", 11.0).clicked() {
                                form.selected.clear();
                            }
                            if widgets::link(ui, "Select all", 11.0).clicked() {
                                form.selected.extend(form.candidates.iter().cloned());
                            }
                        });
                    });
                    let height = (ui.available_height() - 120.0).clamp(80.0, 220.0);
                    egui::ScrollArea::vertical().id_salt("workspace_create_repos").max_height(height).auto_shrink([false, true]).show(ui, |ui| {
                        for path in &form.candidates {
                            ui.horizontal(|ui| {
                                let mut on = form.selected.contains(path);
                                if widgets::checkbox(ui, &mut on, &super::folder_name(path), 12.0).clicked() {
                                    if on {
                                        form.selected.insert(path.clone());
                                    } else {
                                        form.selected.remove(path);
                                    }
                                }
                                ui.add(egui::Label::new(RichText::new(path).size(10.5).color(c.fg3)).truncate());
                            });
                        }
                    });
                }
                ui.add_space(10.0);
                ui.horizontal(|ui| {
                    if widgets::button(ui, Kind::Primary, None, "Create workspace", 28.0, !form.name.trim().is_empty()).clicked() {
                        actions.create = true;
                    }
                    if widgets::button(ui, Kind::Default, None, "Cancel", 28.0, true).clicked() {
                        actions.cancel_create = true;
                    }
                });
            });
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::app::StartOptions;

    #[test]
    fn creating_a_workspace_stores_each_repository_remote() {
        let base = std::env::temp_dir().join(format!(
            "gitcraft-workspace-create-{}-{}",
            std::process::id(),
            std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos(),
        ));
        let dir = base.join("project");
        std::fs::create_dir_all(&dir).unwrap();
        assert!(gitcraft_core::git::run(&dir, &["init", "-b", "main"]).ok);
        assert!(gitcraft_core::git::run(&dir, &["remote", "add", "origin", "https://example.test/team/project.git"]).ok);
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        let path = dir.to_string_lossy().into_owned();
        let id = app.create_workspace("Alpha", vec![path.clone(), path]).unwrap();
        let workspaces: Vec<serde_json::Value> = app.settings.get("workspaces").unwrap();
        let record = workspaces.iter().find(|record| record["id"].as_str() == Some(id.as_str())).unwrap();
        assert_eq!(record["name"], "Alpha");
        let repos = workspace::repos(record);
        assert_eq!(repos.len(), 1);
        assert_eq!(repos[0].remote, "https://example.test/team/project.git");
        let _ = std::fs::remove_dir_all(&base);
    }

    #[test]
    fn workspace_colours_are_stored_and_editable() {
        let list = vec![
            serde_json::json!({"id": "a", "color": 0}),
            serde_json::json!({"id": "b", "color": 2}),
        ];
        assert_eq!(next_color_index(&list), 1);
        assert_eq!(color_of(&list[0]), super::super::widgets::lane_color(0));
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([{"id": "a", "name": "Alpha", "repos": [], "color": 0}]));
        app.set_workspace_color("a", 4);
        let workspaces: Vec<serde_json::Value> = app.settings.get("workspaces").unwrap();
        assert_eq!(color_of(&workspaces[0]), super::super::widgets::lane_color(4));
    }

    #[test]
    fn reopening_a_closed_workspaces_tab_reuses_the_open_one() {
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        app.open_workspaces_tab();
        let first = app.active;
        app.close_tab(first);
        app.open_workspaces_tab();
        let second = app.active;
        assert_ne!(first, second);
        app.reopen_tab();
        assert_eq!(app.active, second);
        assert_eq!(app.tabs.iter().filter(|tab| tab.kind == TabKind::Workspaces).count(), 1);
    }

    #[test]
    fn deleting_a_workspace_keeps_the_repositories_and_clears_its_selection() {
        let ctx = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&ctx, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([
            {"id": "a", "name": "Alpha", "repos": ["/alpha"]},
            {"id": "b", "name": "Beta", "repos": ["/beta"]},
        ]));
        app.settings.set("activeWorkspace", "a");
        app.select_workspace("a");
        assert_eq!(app.workspaces_page.selected.as_deref(), Some("a"));
        app.delete_workspace("a");
        let workspaces: Vec<serde_json::Value> = app.settings.get("workspaces").unwrap();
        assert_eq!(workspaces.len(), 1);
        assert_eq!(workspaces[0]["id"], "b");
        assert_eq!(app.settings.value("activeWorkspace"), Some(&serde_json::Value::Null));
    }

    #[test]
    fn double_clicking_a_repository_opens_it() {
        let base = std::env::temp_dir().join(format!(
            "gitcraft-workspace-open-{}-{}",
            std::process::id(),
            std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos(),
        ));
        let dir = base.join("project");
        std::fs::create_dir_all(&dir).unwrap();
        assert!(gitcraft_core::git::run(&dir, &["init", "-b", "main"]).ok);
        // macOS /var and Windows extended paths are the same folder under another spelling.
        let dir = dir.canonicalize().unwrap();
        let ctx = egui::Context::default();
        let cc = eframe::CreationContext::_new_kittest(ctx.clone());
        let mut app = App::new(&cc, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([{"id": "a", "name": "Alpha", "repos": [
            {"path": dir.to_string_lossy(), "name": "project"},
        ]}]));
        app.select_workspace("a");
        let render = |app: &mut App, events, time| ctx.run_ui(egui::RawInput {
            screen_rect: Some(egui::Rect::from_min_size(egui::Pos2::ZERO, egui::vec2(1000.0, 700.0))),
            time: Some(time),
            events,
            ..Default::default()
        }, |ui| app.workspaces_page(ui));
        render(&mut app, vec![], 1.0).textures_delta.clear();
        let mut output = render(&mut app, vec![], 1.0);
        let pos = output.shapes.iter().find_map(|shape| match &shape.shape {
            egui::Shape::Text(text) if text.galley.text() == "project" => Some(text.visual_bounding_rect().center()),
            _ => None,
        }).expect("the repository row is shown");
        output.textures_delta.clear();
        let click = |pos, time| egui::RawInput {
            screen_rect: Some(egui::Rect::from_min_size(egui::Pos2::ZERO, egui::vec2(1000.0, 700.0))),
            time: Some(time),
            events: vec![
                egui::Event::PointerMoved(pos),
                egui::Event::PointerButton { pos, button: egui::PointerButton::Primary, pressed: true, modifiers: egui::Modifiers::NONE },
                egui::Event::PointerButton { pos, button: egui::PointerButton::Primary, pressed: false, modifiers: egui::Modifiers::NONE },
            ],
            ..Default::default()
        };
        ctx.run_ui(click(pos, 1.0), |ui| app.workspaces_page(ui)).textures_delta.clear();
        ctx.run_ui(click(pos, 1.1), |ui| app.workspaces_page(ui)).textures_delta.clear();
        let mut waited = 0;
        let mut opened = false;
        while waited < 200 {
            for message in app.inbox.take() {
                app.handle(message);
            }
            if app.tabs.iter().any(|tab| tab.path().is_some_and(|path| crate::app::same_folder(path, &dir.to_string_lossy()))) {
                opened = true;
                break;
            }
            std::thread::sleep(std::time::Duration::from_millis(20));
            waited += 1;
        }
        assert!(opened, "double-clicking the repository should open its tab");
        let _ = std::fs::remove_dir_all(&base);
    }

    #[test]
    fn selecting_a_workspace_shows_its_repositories_in_the_page() {
        let ctx = egui::Context::default();
        let cc = eframe::CreationContext::_new_kittest(ctx.clone());
        let mut app = App::new(&cc, StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("workspaces", serde_json::json!([{"id": "a", "name": "Alpha", "repos": ["/alpha", "/beta"]}]));
        app.open_workspaces_tab();
        let render = |app: &mut App| ctx.run_ui(egui::RawInput {
            screen_rect: Some(egui::Rect::from_min_size(egui::Pos2::ZERO, egui::vec2(1000.0, 700.0))),
            ..Default::default()
        }, |ui| app.workspaces_page(ui));
        render(&mut app).textures_delta.clear();
        let mut output = render(&mut app);
        let texts = |output: &egui::FullOutput| -> Vec<String> {
            output.shapes.iter().filter_map(|shape| match &shape.shape {
                egui::Shape::Text(text) => Some(text.galley.text().to_owned()),
                _ => None,
            }).collect()
        };
        let first = texts(&output);
        output.textures_delta.clear();
        assert!(first.iter().any(|text| text == "Alpha"));
        assert!(first.iter().any(|text| text.starts_with("2 repositories")));
        assert!(first.iter().any(|text| text == "New workspace"));
        assert!(first.iter().any(|text| text.contains("Select a workspace")));

        app.select_workspace("a");
        render(&mut app).textures_delta.clear();
        let mut output = render(&mut app);
        let selected = texts(&output);
        output.textures_delta.clear();
        assert!(selected.iter().any(|text| text == "alpha"));
        assert!(selected.iter().any(|text| text == "beta"));
        assert!(selected.iter().any(|text| text == "Add repositories"));
    }
}
