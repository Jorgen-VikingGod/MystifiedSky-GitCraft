//! The left panel: local and remote branches, worktrees, Gitflow, LFS, stashes, patches, pull
//! requests, issues, teams (conflict check), tags and submodules; and the strip of icons it
//! shrinks to while a file is open.

use super::widgets::Tip;
use super::App;
use super::ctxmenu::{self, BranchDrag, Entry, Later, item};
use super::icons::{self, Icon};
use super::repo::{DiffTarget, RepoTab, Selection};
use super::theme::{ACCENT, GOOD, WARN, p};
use super::widgets::{self, Kind};
use egui::{Align2, Color32, CornerRadius, FontId, Rect, Sense, Stroke, StrokeKind, Ui, Vec2, pos2, vec2};
use gitcraft_core::actions::Action;
use gitcraft_core::git::{DiffSource, GitRef, RefKind};
use gitcraft_core::session::RepoView;

/// What the side sections read besides the repository itself.
#[derive(Default)]
pub struct SideData {
    request: Option<SideRequest>,
    pub gitflow: Option<gitcraft_core::manage::GitflowConfig>,
    pub lfs: Option<gitcraft_core::manage::LfsInfo>,
    pub locks: Option<Result<Vec<gitcraft_core::manage::LfsLock>, String>>,
    /// A lock list is being read: no second request meanwhile.
    pub locks_loading: bool,
    pub submodules: Option<Vec<gitcraft_core::manage::Submodule>>,
    conflicts: Option<(gitcraft_core::extras::ConflictCheck, i64)>,
    pub issue_base: Option<String>,
    /// Each configured remote's fetch and push URLs, for its row icon.
    pub remotes: Vec<gitcraft_core::manage::Remote>,
}

#[derive(Clone, PartialEq, Eq)]
struct SideRequest {
    generation: u64,
    detect: bool,
    base: Vec<String>,
    excluded: Vec<String>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, serde::Serialize, serde::Deserialize)]
#[serde(rename_all = "snake_case")]
enum SidebarSection {
    Local, Remote, Worktrees, Gitflow, Lfs, Stashes, Patches, PullRequests, Issues, Teams, Tags, Submodules,
}

impl SidebarSection {
    const DEFAULTS: [Self; 12] = [
        Self::Local, Self::Remote, Self::Worktrees, Self::Gitflow, Self::Lfs, Self::Stashes,
        Self::Patches, Self::PullRequests, Self::Issues, Self::Teams, Self::Tags, Self::Submodules,
    ];

    fn label(self) -> &'static str {
        match self {
            Self::Local => tr!("panels-local-branches"),
            Self::Remote => tr!("panels-remotes"),
            Self::Worktrees => tr!("panels-worktrees"),
            Self::Gitflow => "Gitflow",
            Self::Lfs => "LFS",
            Self::Stashes => tr!("panels-stashes"),
            Self::Patches => tr!("panels-patches"),
            Self::PullRequests => tr!("panels-pull-requests"),
            Self::Issues => tr!("panels-issues"),
            Self::Teams => tr!("panels-teams-and-conflict-prevention"),
            Self::Tags => tr!("panels-tags"),
            Self::Submodules => tr!("panels-submodules"),
        }
    }

    fn focus(self) -> Option<FocusSection> {
        match self {
            Self::Local => Some(FocusSection::Local),
            Self::Remote => Some(FocusSection::Remote),
            Self::Worktrees => Some(FocusSection::Worktrees),
            _ => None,
        }
    }
}

#[derive(Default, serde::Serialize, serde::Deserialize)]
struct SidebarLayout {
    order: Vec<SidebarSection>,
    hidden: Vec<SidebarSection>,
}

impl SidebarLayout {
    fn read(settings: &crate::settings::Store) -> Self {
        let mut saved: Self = settings.get("sidebarSectionLayout").unwrap_or_default();
        let mut order = Vec::with_capacity(SidebarSection::DEFAULTS.len());
        for section in saved.order.into_iter().chain(SidebarSection::DEFAULTS) {
            if !order.contains(&section) {
                order.push(section);
            }
        }
        saved.order = order;
        saved
    }

    fn visible(self, required: impl Fn(SidebarSection) -> bool) -> Vec<SidebarSection> {
        self.order.into_iter().filter(|section| !self.hidden.contains(section) || required(*section)).collect()
    }
}

#[derive(Clone, Copy, Debug, Hash, PartialEq, Eq)]
enum FocusSection {
    Local,
    Remote,
    Worktrees,
}

impl FocusSection {
    fn key(self) -> &'static str {
        match self {
            Self::Local => "local",
            Self::Remote => "remote",
            Self::Worktrees => "worktrees",
        }
    }
}

fn section_contents(ui: &mut Ui, scope: FocusSection, focus: Option<FocusSection>, height: f32, add: impl FnOnce(&mut Ui)) {
    if focus == Some(scope) {
        egui::ScrollArea::vertical().id_salt(("focused-sidebar", scope)).max_height(height).auto_shrink([false, true]).show(ui, add);
    } else {
        add(ui);
    }
}

impl App {
    fn visible_sidebar_sections(&self, tab: Option<u64>, repo: Option<&RepoTab>) -> Vec<SidebarSection> {
        let hosted = tab.and_then(|tab| self.hosted.get(&tab));
        SidebarLayout::read(&self.settings).visible(|section| match section {
            SidebarSection::Teams => repo.and_then(|repo| repo.side.conflicts.as_ref()).is_some_and(|(check, _)| !check.files.is_empty()),
            SidebarSection::PullRequests => hosted.is_some_and(|hosted| hosted.prs.error.is_some()),
            SidebarSection::Issues => hosted.is_some_and(|hosted| hosted.issues.error.is_some()),
            _ => false,
        })
    }

    pub(super) fn sidebar_layout_dialog(&mut self) {
        use super::dialogs::{Body, Dialog};
        self.dialog = Some(Dialog::new(tr!("panels-sidebar-sections"), Body::Custom(Box::new(|app, ui| {
            let mut layout = SidebarLayout::read(&app.settings);
            let mut changed = false;
            let mut reorder = None;
            ui.label(egui::RichText::new(tr!("panels-choose-which-sections-appear-and-set")).size(12.0).color(p().fg2));
            ui.add_space(6.0);
            for (index, section) in layout.order.iter().copied().enumerate() {
                ui.horizontal(|ui| {
                    let mut visible = !layout.hidden.contains(&section);
                    if widgets::checkbox(ui, &mut visible, section.label(), 13.0).clicked() {
                        if visible { layout.hidden.retain(|entry| *entry != section); }
                        else { layout.hidden.push(section); }
                        changed = true;
                    }
                    ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                        for (icon, next, direction) in [
                            (Icon::ArrowDown, (index + 1 < layout.order.len()).then_some(index + 1), "down"),
                            (Icon::ArrowUp, index.checked_sub(1), "up"),
                        ] {
                            let label = tr!("panels-move-section", section = section.label(), direction = direction);
                            if ui.add_enabled_ui(next.is_some(), |ui| widgets::icon_button(ui, icon, 13.0, &label)).inner.clicked() {
                                reorder = next.map(|next| (index, next));
                            }
                        }
                    });
                });
                ui.separator();
            }
            if let Some((index, next)) = reorder {
                layout.order.swap(index, next);
                changed = true;
            }
            ui.add_space(8.0);
            if widgets::small(ui, Kind::Default, tr!("panels-reset-to-default")).clicked() {
                layout = SidebarLayout::default();
                changed = true;
            }
            if changed {
                app.settings.set("sidebarSectionLayout", layout);
            }
            false
        }))).width(450.0).cancel_label(tr!("panels-done")));
    }

    /// Read the side sections' data again after the repository changed.
    pub(crate) fn want_side(&mut self, tab: u64) {
        let detect = self.settings.flag("conflictDetection", true);
        let Some(r) = self.repo(tab) else { return };
        if r.view.is_none() {
            return;
        }
        let generation = r.generation;
        let path = r.path.clone();
        let detect = detect && self.repo_pref(&path, "conflictDetection").and_then(|v| v.as_bool()).unwrap_or(true);
        // Conflict Prevention's base branches and excluded branches for this repository, one pattern per line.
        let lines = |key: &str| -> Vec<String> { self.repo_pref(&path, key).and_then(|v| v.as_str().map(|s| s.lines().map(str::to_owned).collect())).unwrap_or_default() };
        let request = SideRequest { generation, detect, base: lines("baseBranches"), excluded: lines("excludedBranches") };
        let Some(r) = self.repo_mut(tab) else { return };
        if r.side.request.as_ref() == Some(&request) {
            return;
        }
        r.side.request = Some(request.clone());
        r.side.conflicts = None;
        self.spawn(move || {
            let dir = std::path::Path::new(&path);
            let conflicts = request.detect.then(|| {
                let check = gitcraft_core::extras::conflict_check_with(dir, &request.base, &request.excluded);
                (check, chrono::Local::now().timestamp())
            });
            let remotes = gitcraft_core::manage::remotes(dir);
            let issue_base = remotes.iter().find(|r| r.name == "origin").or_else(|| (remotes.len() == 1).then(|| &remotes[0]))
                .and_then(|remote| super::weblinks::issue_base(if remote.fetch_url.is_empty() { &remote.push_url } else { &remote.fetch_url }));
            let side = SideData {
                request: Some(request),
                issue_base,
                remotes,
                gitflow: Some(gitcraft_core::manage::gitflow_config(dir)),
                lfs: Some(gitcraft_core::manage::lfs_info(dir)),
                locks: None,
                locks_loading: false,
                submodules: Some(gitcraft_core::manage::submodules(dir)),
                conflicts,
            };
            super::Msg::Side { tab, side: Box::new(side) }
        });
    }

    pub(crate) fn side_loaded(&mut self, tab: u64, side: SideData) {
        if let Some(r) = self.repo_mut(tab)
            && side.request.as_ref().is_some_and(|request| request.generation == r.generation)
            && r.side.request == side.request
        {
            let (locks, loading) = (r.side.locks.take(), r.side.locks_loading);
            r.side = side;
            r.side.locks = locks;
            r.side.locks_loading = loading;
        }
    }

    pub(crate) fn left_panel(&self, ui: &mut Ui, tab: u64, r: &mut RepoTab, later: &mut Vec<Later>) {
        let c = p();
        let rect = ui.max_rect();
        ui.painter().rect_filled(rect, CornerRadius::ZERO, c.panel);
        let agents_on = self.settings.flag("showAgentsView", true);
        let view = self.settings.string("leftView", "list");
        // Collapse button and the List / Agents switch.
        ui.add_space(11.0);
        ui.horizontal(|ui| {
            ui.set_height(34.0);
            ui.add_space(11.0);
            let (b, resp) = ui.allocate_exact_size(Vec2::splat(17.0), Sense::click());
            ui.painter().circle_filled(b.center(), 8.5, if resp.hovered() { c.white(1.0) } else { c.white(0.85) });
            icons::paint(ui, b, Icon::ChevronLeft, 13.0, c.panel);
            if resp.tip(tr!("panels-collapse-panel-ctrl-j")).clicked() {
                later.push(Box::new(|app| app.settings.set("showLeft", false)));
            }
            ui.add_space(9.0);
            let w = ui.available_width() - 11.0;
            let (sw, _) = ui.allocate_exact_size(vec2(w, 24.0), Sense::hover());
            ui.painter().rect_stroke(sw, CornerRadius::same(3), Stroke::new(1.0, c.white(0.1)), StrokeKind::Inside);
            let parts: Vec<(&str, Icon, &str)> = if agents_on { vec![("list", Icon::List, tr!("panels-list")), ("agents", Icon::Bot, tr!("panels-agents"))] } else { vec![("list", Icon::List, tr!("panels-list"))] };
            let pw = sw.width() / parts.len() as f32;
            for (i, (id, icon, label)) in parts.iter().enumerate() {
                let pr = Rect::from_min_size(pos2(sw.left() + i as f32 * pw, sw.top()), vec2(pw, sw.height()));
                let on = view == *id || (!agents_on && *id == "list");
                let resp = ui.interact(pr, ui.scope_id().with(("leftview", id)), Sense::click());
                if on {
                    ui.painter().rect(pr, CornerRadius::same(3), ACCENT.gamma_multiply(0.25), Stroke::new(1.0, ACCENT.gamma_multiply(0.7)), StrokeKind::Inside);
                } else {
                    ui.painter().rect_filled(pr.shrink(1.0), CornerRadius::ZERO, c.white(0.05));
                }
                let ink = if on || resp.hovered() { c.white(1.0) } else { c.fg2 };
                let g = ui.painter().layout_no_wrap(label.to_string(), FontId::proportional(13.0), ink);
                let total = 14.0 + 6.0 + g.size().x;
                let x0 = pr.center().x - total / 2.0;
                icons::paint(ui, Rect::from_min_size(pos2(x0, pr.center().y - 7.0), Vec2::splat(14.0)), *icon, 14.0, ink);
                ui.painter().galley(pos2(x0 + 20.0, pr.center().y - g.size().y / 2.0), g, ink);
                if resp.clicked() {
                    let id = id.to_string();
                    later.push(Box::new(move |app| app.settings.set("leftView", id)));
                }
            }
        });
        if view == "agents" && agents_on {
            return self.agents_view(ui, tab, r, later);
        }
        let Some(v) = r.view.as_ref() else {
            ui.add_space(20.0);
            ui.label(egui::RichText::new(tr!("panels-loading")).size(12.0).color(c.fg3));
            return;
        };
        let path = v.path.clone();
        let remote_urls: std::collections::HashMap<String, String> = r.side.remotes.iter().map(|rem| {
            let url = if rem.fetch_url.is_empty() { rem.push_url.clone() } else { rem.fetch_url.clone() };
            (rem.name.clone(), url)
        }).collect();
        let avatars_on = !self.settings.flag("authorInitials", false);
        let gitlab_host = gitcraft_core::hosting::config().gitlab_host;
        let hidden = self.hidden_refs(&path);
        let solo = self.solo_refs(&path);
        let viewing = if solo.is_empty() { v.data.refs.iter().filter(|r| r.kind != RefKind::Tag && !hidden.contains(&r.full)).count() } else { solo.len() };
        ui.add_space(6.0);
        ui.horizontal(|ui| {
            ui.add_space(14.0);
            ui.label(egui::RichText::new(tr!("panels-viewing")).size(13.0).color(c.fg));
            ui.label(egui::RichText::new(viewing.to_string()).size(13.0).strong().color(c.link));
            ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                ui.add_space(8.0);
                if widgets::icon_button(ui, Icon::Settings2, 14.0, tr!("panels-customize-sidebar-sections")).clicked() {
                    later.push(Box::new(App::sidebar_layout_dialog));
                }
            });
        });
        ui.add_space(6.0);
        // Filter (Ctrl+Alt+F).
        let filter_id = ui.scope_id().with(("left_filter", tab));
        let mut filter: String = ui.data(|d| d.get_temp(filter_id)).unwrap_or_default();
        ui.horizontal(|ui| {
            ui.add_space(9.0);
            let w = ui.available_width() - 9.0;
            let (fr, _) = ui.allocate_exact_size(vec2(w, 22.0), Sense::hover());
            let id = ui.scope_id().with(("left_filter_edit", tab));
            let focused = ui.memory(|m| m.has_focus(id));
            ui.painter().rect(fr, CornerRadius::same(3), c.field, Stroke::new(1.0, if focused { ACCENT } else { c.white(0.1) }), StrokeKind::Inside);
            icons::paint(ui, Rect::from_min_size(pos2(fr.right() - 19.0, fr.center().y - 7.0), Vec2::splat(14.0)), Icon::Search, 14.0, c.white(0.7));
            let resp = ui.put(
                Rect::from_min_max(fr.min + vec2(5.0, 0.0), pos2(fr.right() - 22.0, fr.bottom())),
                egui::TextEdit::singleline(&mut filter).id(id).frame(egui::Frame::NONE).font(FontId::proportional(12.5)).hint_text(egui::RichText::new(tr!("panels-filter-ctrl-alt-f")).color(c.fg3)).align(Align2::LEFT_CENTER),
            );
            if self.focus_left_filter.get() {
                resp.request_focus();
                self.focus_left_filter.set(false);
            }
            if resp.has_focus() && ui.input(|i| i.key_pressed(egui::Key::Escape)) {
                filter.clear();
                resp.surrender_focus();
            }
        });
        ui.data_mut(|d| d.insert_temp(filter_id, filter.clone()));
        ui.add_space(12.0);
        let f = filter.trim().to_lowercase();
        let matches = |n: &str| f.is_empty() || n.to_lowercase().contains(&f);
        let open_id = ui.scope_id().with(("left_open", tab));
        let focus_id = ui.scope_id().with(("left_focus", tab));
        let selection_id = ui.scope_id().with(("left_selection", tab));
        // Read outside the scrolling sections, whose scope changes when one of them is focused.
        let remote_open_id = ui.scope_id().with(("remote_open", tab));
        let mut selected_row: Option<egui::Id> = ui.data(|data| data.get_temp(selection_id));
        let sections = self.visible_sidebar_sections(Some(tab), Some(r));
        let focus: Option<FocusSection> = ui.data(|d| d.get_temp(focus_id))
            .filter(|focus| sections.iter().any(|section| section.focus() == Some(*focus)));
        let mut next_focus = focus;
        let mut open: std::collections::HashMap<String, bool> = ui.data(|d| d.get_temp(open_id)).unwrap_or_default();
        let is_open = |k: &str, open: &std::collections::HashMap<String, bool>| {
            focus.map_or_else(|| !f.is_empty() || open.get(k).copied().unwrap_or(false), |section| section.key() == k)
        };
        let mut toggled: Option<String> = None;
        let locals: Vec<&GitRef> = v.data.refs.iter().filter(|r| r.kind == RefKind::Local && matches(&r.name)).collect();
        let remotes: Vec<&GitRef> = v.data.refs.iter().filter(|r| r.kind == RefKind::Remote && matches(&r.name)).collect();
        let mut tags: Vec<&GitRef> = v.data.refs.iter().filter(|r| r.kind == RefKind::Tag && matches(&r.name)).collect();
        tags.sort_by(|a, b| natural_cmp(&b.name, &a.name));
        let stashes: Vec<_> = v.data.stashes.iter().filter(|s| matches(&s.message)).collect();
        let worktrees: Vec<_> = v.data.worktrees.iter().filter(|w| matches(&w.path) || matches(&w.branch)).collect();
        let mut by_remote: Vec<(String, Vec<&GitRef>)> = Vec::new();
        for rr in &remotes {
            let (name, _) = ctxmenu::split_remote(v, &rr.name).unwrap_or_else(|| (rr.name.split('/').next().unwrap_or("").to_owned(), String::new()));
            match by_remote.iter_mut().find(|(n, _)| *n == name) {
                Some((_, list)) => list.push(rr),
                None => by_remote.push((name, vec![rr])),
            }
        }
        if f.is_empty() {
            for rem in &v.data.remotes {
                if !by_remote.iter().any(|(n, _)| n == rem) {
                    by_remote.push((rem.clone(), Vec::new()));
                }
            }
        }
        let mut select_sha: Option<String> = None;
        let header_count = sections.iter().filter(|section| match section {
            SidebarSection::Gitflow => r.side.gitflow.as_ref().is_some_and(|g| g.initialized),
            SidebarSection::Lfs => r.side.lfs.as_ref().is_some_and(|l| l.available && (l.enabled || !l.patterns.is_empty())),
            SidebarSection::Stashes => !v.data.stashes.is_empty(),
            SidebarSection::Tags => !tags.is_empty(),
            SidebarSection::Submodules => !v.data.submodules.is_empty(),
            _ => true,
        }).count();
        let focus_height = (ui.available_height() - header_count as f32 * 30.0 - 20.0).max(64.0);
        egui::ScrollArea::vertical().id_salt(("left", tab, focus)).auto_shrink([false, false]).show(ui, |ui| {
            ui.spacing_mut().item_spacing = Vec2::ZERO;
            let head = v.data.head_branch.clone();
            for sidebar in sections {
                match sidebar {
                    SidebarSection::Local => {
                        let local_full: Vec<GitRef> = locals.iter().map(|r| (*r).clone()).collect();
                        let resp = section_inner(ui, tr!("panels-local-heading"), Icon::Laptop, Some(locals.len()), is_open("local", &open), Some((Icon::Brush, tr!("panels-clean-up-local-branches"))), &mut |_| later.push(Box::new(move |app| app.cleanup_dialog(tab))), Some(focus == Some(FocusSection::Local)));
                        if resp.2 {
                            next_focus = (focus != Some(FocusSection::Local)).then_some(FocusSection::Local);
                        }
                        if resp.0 {
                            toggled = Some("local".into());
                        }
                        self.hide_all_menu(&resp.1, tab, v, &local_full, "local", later);
                        if is_open("local", &open) {
                            let tree = BranchFolder::from_refs(locals.iter().map(|r| (r.name.as_str(), *r)));
                            section_contents(ui, FocusSection::Local, focus, focus_height, |ui| {
                                ui.push_id("local_branches", |ui| {
                                    tree.draw(ui, 1, !f.is_empty(), &mut |ui, depth, label, branch| {
                                        self.branch_row(ui, tab, v, branch, depth, label, &hidden, &solo, head.as_deref(), later, &mut select_sha, &mut selected_row);
                                    });
                                });
                            });
                            ui.add_space(4.0);
                        }
                    }
                    SidebarSection::Remote => {
                        let remote_full: Vec<GitRef> = by_remote.iter().flat_map(|(_, l)| l.iter().map(|r| (*r).clone())).collect();
                        let resp = section_inner(ui, tr!("panels-remote-heading"), Icon::Cloud, Some(remotes.len()), is_open("remote", &open), Some((Icon::Plus, tr!("panels-add-a-remote"))), &mut |_| later.push(Box::new(move |app| app.add_remote(tab))), Some(focus == Some(FocusSection::Remote)));
                        if resp.2 {
                            next_focus = (focus != Some(FocusSection::Remote)).then_some(FocusSection::Remote);
                        }
                        if resp.0 {
                            toggled = Some("remote".into());
                        }
                        self.hide_all_menu(&resp.1, tab, v, &remote_full, "remote", later);
                        if is_open("remote", &open) {
                            section_contents(ui, FocusSection::Remote, focus, focus_height, |ui| for (rem, refs) in &by_remote {
                                let id = remote_open_id.with(rem);
                                let expanded = ui.data(|d| d.get_temp::<bool>(id)).unwrap_or(true);
                                let open = expanded || !f.is_empty();
                                let remote_url = remote_urls.get(rem).map(String::as_str).unwrap_or("");
                                let parsed = gitcraft_core::hosting::parse_remote(remote_url, &gitlab_host);
                                let icon = match parsed.as_ref().map(|r| &r.provider) {
                                    Some(gitcraft_core::hosting::Provider::Github) => Icon::Github,
                                    Some(gitcraft_core::hosting::Provider::Gitlab) => Icon::Gitlab,
                                    _ => Icon::Cloud,
                                };
                                let picture = if avatars_on { parsed.as_ref().and_then(|remote| super::avatars::repository_texture(ui.ctx(), remote)) } else { None };
                                let rr = remote_row(ui, 1, open, rem, icon, picture.as_ref());
                                if rr.clicked() && f.is_empty() {
                                    ui.data_mut(|d| d.insert_temp(id, !expanded));
                                }
                                let (rem2, refs2): (String, Vec<GitRef>) = (rem.clone(), refs.iter().map(|r| (*r).clone()).collect());
                                ctxmenu::attach_row(ui, &rr, false, later, || {
                                    let mut items = vec![
                                        item(tr!("panels-fetch", remote = rem2), ctxmenu::act(tab, Action::FetchRemote { remote: rem2.clone() })),
                                        {
                                            let r = rem2.clone();
                                            item(tr!("panels-remote-details-for", remote = rem2), move |app| app.open_remote_details(tab, r))
                                        },
                                        {
                                            let r = rem2.clone();
                                            item(tr!("panels-open-remote", remote = rem2), move |app| app.open_web_link(tab, &r, &super::weblinks::Target::Repo))
                                        },
                                        Entry::Separator,
                                    ];
                                    items.extend(self.hide_all_entries(tab, v, &refs2, (tr!("panels-hide-all-remote-branches", remote = rem2), tr!("panels-show-all-remote-branches", remote = rem2))));
                                    items.push(Entry::Separator);
                                    let r = rem2.clone();
                                    items.push(ctxmenu::danger(tr!("panels-remove", remote = rem2), move |app| app.remove_remote(tab, &r)));
                                    items
                                });
                                if open {
                                    let prefix = format!("{rem}/");
                                    let tree = BranchFolder::from_refs(refs.iter().map(|r| (r.name.strip_prefix(&prefix).unwrap_or(&r.name), *r)));
                                    ui.push_id(("remote_branches", rem), |ui| {
                                        tree.draw(ui, 2, !f.is_empty(), &mut |ui, depth, label, branch| {
                                            self.branch_row(ui, tab, v, branch, depth, label, &hidden, &solo, head.as_deref(), later, &mut select_sha, &mut selected_row);
                                        });
                                    });
                                }
                            });
                            ui.add_space(4.0);
                        }
                    }
                    SidebarSection::Worktrees => {
                        let resp = section_inner(ui, tr!("panels-worktrees-heading"), Icon::Network, Some(worktrees.len()), is_open("worktrees", &open), Some((Icon::Plus, tr!("panels-add-a-new-worktree"))), &mut |_| later.push(Box::new(move |app| app.add_worktree(tab, None))), Some(focus == Some(FocusSection::Worktrees)));
                        if resp.2 {
                            next_focus = (focus != Some(FocusSection::Worktrees)).then_some(FocusSection::Worktrees);
                        }
                        if resp.0 {
                            toggled = Some("worktrees".into());
                        }
                        if is_open("worktrees", &open) {
                            let main = v.data.worktrees.first().map(|w| w.path.clone());
                            section_contents(ui, FocusSection::Worktrees, focus, focus_height, |ui| for w in &worktrees {
                                let is_main = Some(&w.path) == main.as_ref();
                                let label = if w.branch.is_empty() { w.path.clone() } else { w.branch.clone() };
                                let note = if is_main { tr!("panels-main-worktree").to_owned() } else { w.path.clone() };
                                let id = egui::Id::unique(("worktree", &w.path));
                                let selected = selected_row == Some(id);
                                let rr = selectable_row(ui, 1, if is_main { Icon::Check } else { Icon::Folder }, &label, Some(&note), false, is_main.then_some(GOOD), selected).tip(&w.path);
                                if rr.clicked() {
                                    selected_row = Some(id);
                                }
                                if rr.double_clicked() {
                                    let p2 = w.path.clone();
                                    later.push(Box::new(move |app| app.open_repo(&p2)));
                                }
                                let (wp, locked, wb) = (w.path.clone(), w.locked, w.branch.clone());
                                ctxmenu::attach_row(ui, &rr, is_main || selected, later, || {
                                    let p1 = wp.clone();
                                    let mut items = vec![item(tr!("panels-open-worktree"), move |app| app.open_repo(&p1))];
                                    if !is_main {
                                        let p2 = wp.clone();
                                        items.push(if locked { item(tr!("panels-unlock-worktree"), ctxmenu::act(tab, Action::WorktreeUnlock { path: p2 })) } else { item(tr!("panels-lock-worktree"), move |app| app.lock_worktree(tab, &p2)) });
                                        items.push(Entry::Separator);
                                        let p3 = wp.clone();
                                        items.push(ctxmenu::off(ctxmenu::danger(tr!("panels-remove-worktree"), move |app| app.remove_worktree(tab, &p3)), !locked));
                                        if !wb.is_empty() {
                                            let (p4, b4) = (wp.clone(), wb.clone());
                                            items.push(ctxmenu::off(ctxmenu::danger(tr!("panels-remove-worktree-and-delete-branch"), move |app| app.remove_worktree_and_branch(tab, &p4, &b4)), !locked));
                                        }
                                    }
                                    items
                                });
                            });
                            ui.add_space(4.0);
                        }
                    }
                    SidebarSection::Gitflow => {
                        if let Some(gf) = r.side.gitflow.as_ref().filter(|g| g.initialized) {
                            let resp = section(ui, "GITFLOW", Icon::GitFork, None, is_open("gitflow", &open), Some((Icon::Plus, tr!("panels-gitflow-settings"))), &mut |_| later.push(Box::new(move |app| app.init_gitflow(tab))));
                            if resp.0 {
                                toggled = Some("gitflow".into());
                            }
                            if is_open("gitflow", &open) {
                                ui.horizontal(|ui| {
                                    ui.add_space(28.0);
                                    ui.spacing_mut().item_spacing.x = 6.0;
                                    for (kind, label) in [("feature", tr!("panels-start-feature")), ("release", tr!("panels-start-release")), ("hotfix", tr!("panels-start-hotfix"))] {
                                        if widgets::button(ui, Kind::Default, None, label, 22.0, true).clicked() {
                                            later.push(Box::new(move |app| app.start_gitflow(tab, kind)));
                                        }
                                    }
                                });
                                ui.add_space(4.0);
                                for (kind, prefix) in [("feature", gf.feature.clone()), ("release", gf.release.clone()), ("hotfix", gf.hotfix.clone())] {
                                    if prefix.is_empty() {
                                        continue;
                                    }
                                    for rr in v.data.refs.iter().filter(|r| r.kind == RefKind::Local && r.name.starts_with(&prefix)) {
                                        let resp = row(ui, 1, Icon::GitFork, &rr.name, None, false, None).tip(tr!("panels-right-click-to-finish-gitflow", kind = kind));
                                        let name = rr.name[prefix.len()..].to_owned();
                                        let full = rr.name.clone();
                                        ctxmenu::attach_row(ui, &resp, false, later, || vec![item(tr!("panels-finish", branch = full), move |app| app.finish_gitflow(tab, kind, &name))]);
                                    }
                                }
                            }
                        }
                    }
                    SidebarSection::Lfs => {
                        if let Some(lfs) = r.side.lfs.as_ref().filter(|l| l.available && (l.enabled || !l.patterns.is_empty())) {
                            let resp = section(ui, "LFS", Icon::Package, Some(lfs.patterns.len()), is_open("lfs", &open), None, &mut |_| {});
                            if resp.0 {
                                toggled = Some("lfs".into());
                                if !is_open("lfs", &open) {
                                    later.push(Box::new(move |app| app.want_lfs_locks(tab)));
                                }
                            }
                            if is_open("lfs", &open) {
                                for pat in &lfs.patterns {
                                    let resp = row(ui, 1, Icon::Package, pat, None, false, None);
                                    let p2 = pat.clone();
                                    ctxmenu::attach_row(ui, &resp, false, later, || vec![item(tr!("panels-stop-tracking", pattern = p2), ctxmenu::act(tab, Action::LfsUntrack { pattern: p2.clone() }))]);
                                }
                                match &r.side.locks {
                                    Some(Ok(locks)) => {
                                        for l in locks {
                                            let who = if l.ours { tr!("panels-you").to_owned() } else if l.owner.is_empty() { tr!("panels-another-user").into() } else { l.owner.clone() };
                                            let resp = row(ui, 1, Icon::Lock, &l.path, Some(&who), false, Some(WARN)).tip(tr!("panels-locked-by", owner = l.owner));
                                            let (lp, ours) = (l.path.clone(), l.ours);
                                            ctxmenu::attach_row(ui, &resp, false, later, || {
                                                if ours {
                                                    vec![item(tr!("panels-unlock", file = lp), ctxmenu::act(tab, Action::LfsUnlock { path: lp.clone(), force: false }))]
                                                } else {
                                                    let lp2 = lp.clone();
                                                    vec![ctxmenu::danger(tr!("panels-force-unlock"), move |app| app.confirm_act(tab, tr!("panels-force-unlock-this-file"), &tr!("panels-remove-the-git-lfs-lock-on", file = lp2), tr!("panels-force-unlock-2"), Action::LfsUnlock { path: lp2.clone(), force: true }))]
                                                }
                                            });
                                        }
                                    }
                                    Some(Err(_)) => note(ui, tr!("panels-could-not-verify-git-lfs-locks")),
                                    None => {}
                                }
                                if lfs.patterns.is_empty() {
                                    note(ui, tr!("panels-no-patterns-tracked-yet-right-click"));
                                }
                            }
                        }
                    }
                    SidebarSection::Stashes => {
                        if !v.data.stashes.is_empty() {
                            let resp = section(ui, tr!("panels-stashes-heading"), Icon::Archive, Some(stashes.len()), is_open("stashes", &open), None, &mut |_| {});
                            if resp.0 {
                                toggled = Some("stashes".into());
                            }
                            if is_open("stashes", &open) {
                                for st in &stashes {
                                    let id = egui::Id::unique(("stash", &st.sha, st.index));
                                    let selected = selected_row == Some(id);
                                    let resp = selectable_row(ui, 1, Icon::Archive, st.display_message(), None, false, None, selected).tip(&st.message);
                                    if resp.clicked() {
                                        selected_row = Some(id);
                                        select_sha = Some(st.sha.clone());
                                    }
                                    if resp.double_clicked() {
                                        let (i, s) = (st.index, st.sha.clone());
                                        later.push(Box::new(move |app| app.act(tab, Action::StashApply { index: i, expected: Some(s), without_index: false })));
                                    }
                                    let st2 = (*st).clone();
                                    ctxmenu::attach_row(ui, &resp, selected, later, || self.stash_menu(tab, &st2));
                                }
                            }
                        }
                    }
                    SidebarSection::Patches => {
                        let resp = section(ui, tr!("panels-patches-heading"), Icon::CloudCog, None, is_open("patches", &open), None, &mut |_| {});
                        if resp.0 {
                            toggled = Some("patches".into());
                        }
                        if is_open("patches", &open) {
                            ui.horizontal(|ui| {
                                ui.add_space(44.0);
                                ui.spacing_mut().item_spacing.x = 10.0;
                                if widgets::link(ui, tr!("panels-save-uncommitted-changes-as-a-patch"), 12.0).clicked() {
                                    let name = super::patches::patch_name(v.data.head_branch.as_deref().unwrap_or("changes"));
                                    later.push(Box::new(move |app| app.save_patch(tab, Vec::new(), &name)));
                                }
                            });
                            ui.horizontal(|ui| {
                                ui.add_space(44.0);
                                if widgets::link(ui, tr!("panels-apply-a-patch-file"), 12.0).clicked() {
                                    later.push(Box::new(move |app| app.apply_patch(tab)));
                                }
                            });
                            ui.horizontal(|ui| {
                                ui.add_space(44.0);
                                if widgets::link(ui, tr!("panels-share-a-private-patch"), 12.0).clicked() {
                                    let name = super::patches::patch_name(v.data.head_branch.as_deref().unwrap_or("changes"));
                                    later.push(Box::new(move |app| app.share_private_patch(tab, Vec::new(), &name)));
                                }
                            });
                            ui.add_space(4.0);
                        }
                    }
                    SidebarSection::PullRequests | SidebarSection::Issues => {
                        if focus.is_some() {
                            let mut headers = std::collections::HashMap::new();
                            self.hosted_section(sidebar == SidebarSection::Issues, ui, tab, &*r, &mut headers, "", later);
                            if let Some((section, _)) = headers.into_iter().find(|(_, is_open)| *is_open) {
                                toggled = Some(section);
                            }
                        } else {
                            self.hosted_section(sidebar == SidebarSection::Issues, ui, tab, &*r, &mut open, &f, later);
                        }
                    }
                    SidebarSection::Teams => {
                        let conflicts = r.side.conflicts.as_ref();
                        let n = conflicts.map_or(0, |(check, _)| check.files.len());
                        let teams_open = focus.is_none() && (is_open("teams", &open) || (n > 0 && !open.contains_key("teams")));
                        let resp = section(ui, tr!("panels-teams-heading"), Icon::Users, (n > 0).then_some(n), teams_open, None, &mut |_| {});
                        if resp.0 {
                            if focus.is_some() {
                                toggled = Some("teams".into());
                            } else {
                                open.insert("teams".into(), !teams_open);
                            }
                        }
                        if teams_open {
                            match conflicts {
                                None => {
                                    // Off for this repository, or the check hasn't finished yet.
                                    let detecting = self.settings.flag("conflictDetection", true) && self.repo_pref(&r.path, "conflictDetection").and_then(|v| v.as_bool()).unwrap_or(true);
                                    note(ui, if detecting { tr!("panels-checking-for-conflicts") } else { tr!("panels-conflict-prevention-is-off-for-this") });
                                }
                                Some((check, checked_at)) => {
                                    if !check.target.is_empty() {
                                        note(ui, &tr!("panels-merge-target", target = check.target));
                                        let date_format = self.settings.string("dateTimeFormat", "MM/DD/YYYY @ h:mm A");
                                        note(ui, &tr!("panels-last-checked", time = widgets::format_date(*checked_at, &date_format)));
                                    }
                                    if let Some(reason) = check.note.as_deref() {
                                        note(ui, reason);
                                    } else if check.files.is_empty() {
                                        note(ui, tr!("panels-no-conflicts-in-the-committed-changes"));
                                    } else {
                                        note(ui, tr!("panels-potential-conflicts-in-committed-changes-pick"));
                                        if let Some([head, target]) = &check.revisions {
                                            for file in &check.files {
                                                let resp = row(ui, 1, Icon::TriangleAlert, file, Some(tr!("panels-compare")), false, Some(WARN))
                                                    .tip(tr!("panels-compare-with", file = file, target = check.target));
                                                resp.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Button, true, tr!("panels-compare-2", file = file)));
                                                if resp.clicked() {
                                                    let diff = DiffTarget { source: DiffSource::Range(head.clone(), target.clone()), file: file.clone(), untracked: false, parent: None };
                                                    later.push(Box::new(move |app| {
                                                        if let Some(repo) = app.repo_mut(tab) {
                                                            repo.ui.history = None;
                                                            repo.ui.pr = None;
                                                            repo.ui.issue = None;
                                                            repo.ui.conflict = None;
                                                            repo.ui.diff = Some(diff.clone());
                                                        }
                                                    }));
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    SidebarSection::Tags => {
                        if !tags.is_empty() {
                            let tag_full: Vec<GitRef> = tags.iter().map(|r| (*r).clone()).collect();
                            let resp = section(ui, tr!("panels-tags-heading"), Icon::Tag, Some(tags.len()), is_open("tags", &open), None, &mut |_| {});
                            if resp.0 {
                                toggled = Some("tags".into());
                            }
                            self.hide_all_menu(&resp.1, tab, v, &tag_full, "tag", later);
                            if is_open("tags", &open) {
                                for t in &tags {
                                    let id = egui::Id::unique(("ref", &t.full));
                                    let selected = selected_row == Some(id);
                                    let resp = selectable_row(ui, 1, Icon::Tag, &t.name, None, false, None, selected);
                                    // An annotated tag shows its message under the pointer.
                                    let resp = if resp.hovered() && let Some(note) = tag_annotation(ui.ctx(), &v.path, &t.full) { resp.on_hover_text(note) } else { resp };
                                    if resp.clicked() {
                                        selected_row = Some(id);
                                        select_sha = Some(t.sha.clone());
                                    }
                                    let t2 = (*t).clone();
                                    ctxmenu::attach_row(ui, &resp, selected, later, || self.branch_menu(tab, v, &t2));
                                }
                            }
                        }
                    }
                    SidebarSection::Submodules => {
                        if !v.data.submodules.is_empty() {
                            let resp = section(ui, tr!("panels-submodules-heading"), Icon::Package, Some(v.data.submodules.len()), is_open("submodules", &open), Some((Icon::Plus, tr!("panels-add-submodule"))), &mut |_| later.push(Box::new(move |app| app.add_submodule(tab))));
                            if resp.0 {
                                toggled = Some("submodules".into());
                            }
                            if is_open("submodules", &open) {
                                let list: Vec<gitcraft_core::manage::Submodule> = r.side.submodules.clone().unwrap_or_else(|| v.data.submodules.iter().map(|p| gitcraft_core::manage::Submodule { path: p.clone(), sha: String::new(), state: "in-sync".into(), url: String::new() }).collect());
                                for s in list {
                                    let (color, tip) = match s.state.as_str() {
                                        "in-sync" => (GOOD, tr!("panels-this-submodule-is-in-sync-with")),
                                        "out-of-sync" => (WARN, tr!("panels-this-submodule-is-out-of-sync")),
                                        "uninitialized" => (Color32::from_gray(0x88), tr!("panels-your-submodule-directory-has-not-been")),
                                        _ => (super::theme::BAD, tr!("panels-this-submodule-has-a-conflict")),
                                    };
                                    let short: String = s.sha.chars().take(7).collect();
                                    let resp = row(ui, 1, Icon::Package, &s.path, (!short.is_empty()).then_some(short.as_str()), false, Some(color)).tip(format!("{}\n{tip}", s.url));
                                    let sub_path = join_sub(&v.path, &s.path);
                                    let uninit = s.state == "uninitialized";
                                    if resp.double_clicked() && !uninit {
                                        let sp = sub_path.clone();
                                        later.push(Box::new(move |app| app.open_repo(&sp)));
                                    }
                                    let p2 = s.path.clone();
                                    ctxmenu::attach_row(ui, &resp, false, later, || {
                                        let sp = sub_path.clone();
                                        let (p3, p4) = (p2.clone(), p2.clone());
                                        vec![
                                            {
                                                let path = p2.clone();
                                                item(tr!("panels-inspect-submodule"), move |app| app.inspect_submodule(tab, &path))
                                            },
                                            ctxmenu::off(item(tr!("panels-open-submodule", path = p2), move |app| app.open_repo(&sp)), !uninit),
                                            item(if uninit { tr!("panels-initialize", path = p2) } else { tr!("panels-update", path = p2) }, ctxmenu::act(tab, Action::SubmoduleUpdate { paths: vec![p3] })),
                                            Entry::Separator,
                                            ctxmenu::danger(tr!("panels-delete-this-submodule"), move |app| app.confirm_act(tab, tr!("panels-remove-this-submodule"), &tr!("panels-remove-local-changes-must-be-committed", path = p4), tr!("panels-remove-2"), Action::SubmoduleRemove { path: p4.clone() })),
                                        ]
                                    });
                                }
                            }
                        }
                    }
                }
            }
            ui.add_space(16.0);
        });
        if let Some(k) = toggled {
            if let Some(section) = focus {
                next_focus = None;
                if section.key() != k {
                    open.insert(k, true);
                }
            } else {
                let now = open.get(&k).copied().unwrap_or(false);
                open.insert(k, !now);
            }
        }
        ui.data_mut(|d| {
            d.insert_temp(open_id, open);
            if let Some(row) = selected_row {
                d.insert_temp(selection_id, row);
            }
            if let Some(next) = next_focus {
                d.insert_temp(focus_id, next);
            } else {
                d.remove::<FocusSection>(focus_id);
            }
        });
        if let Some(sha) = select_sha {
            r.ui.select(Selection::Commit(sha.clone()));
            r.ui.reveal_center = true;
            r.ui.reveal_more = r.ui.history_filter.is_none() && solo.is_empty()
                && (v.data.refs.iter().any(|reference| reference.sha == sha && !hidden.contains(&reference.full))
                    || v.data.stashes.iter().any(|stash| stash.sha == sha));
        }
    }

    #[allow(clippy::too_many_arguments)]
    fn branch_row(&self, ui: &mut Ui, tab: u64, v: &RepoView, r: &GitRef, indent: usize, label: &str, hidden: &[String], solo: &[String], head: Option<&str>, later: &mut Vec<Later>, select: &mut Option<String>, selected_row: &mut Option<egui::Id>) {
        let c = p();
        let is_head = r.kind == RefKind::Local && Some(r.name.as_str()) == head;
        let id = egui::Id::unique(("ref", &r.full));
        let selected = *selected_row == Some(id);
        let is_hidden = hidden.contains(&r.full);
        let width = ui.available_width();
        // Branches drag onto each other, or onto branch labels in the graph, for the same actions as there (see
        // `ref_dropped`): merge, rebase, fast-forward, push or start a pull request.
        let (rect, resp) = ui.allocate_exact_size(vec2(width, 24.0), Sense::click_and_drag());
        if resp.drag_started() {
            resp.dnd_set_drag_payload(BranchDrag::new(tab, r));
        }
        if is_head {
            ui.painter().rect_filled(rect, CornerRadius::ZERO, GOOD.gamma_multiply(0.2));
        } else if selected {
            ui.painter().rect_filled(rect, CornerRadius::ZERO, c.selrow);
        } else if resp.hovered() {
            ui.painter().rect_filled(rect, CornerRadius::ZERO, c.hoverrow);
        }
        if resp.dnd_hover_payload::<BranchDrag>().is_some_and(|source| source.accepts(tab, r)) {
            ui.painter().rect_stroke(rect, CornerRadius::ZERO, Stroke::new(2.0, ACCENT), StrokeKind::Inside);
        }
        if let Some(source) = resp.dnd_release_payload::<BranchDrag>().filter(|source| source.accepts(tab, r)) {
            let target = r.clone();
            later.push(Box::new(move |app| app.branch_dragged(tab, &source, target)));
        }
        let mut x = rect.left() + 12.0 + indent as f32 * 16.0;
        let icon = if is_head { Icon::Check } else if r.kind == RefKind::Local { Icon::Laptop } else { Icon::Cloud };
        icons::paint(ui, Rect::from_min_size(pos2(x, rect.center().y - 6.5), Vec2::splat(13.0)), icon, 13.0, if is_head { GOOD } else { c.fg.gamma_multiply(0.6) });
        x += 20.0;
        let mut badges: Vec<String> = Vec::new();
        if solo.contains(&r.full) {
            badges.push("solo".into());
        }
        if r.ahead > 0 {
            badges.push(format!("{}↑", r.ahead));
        }
        if r.behind > 0 {
            badges.push(format!("{}↓", r.behind));
        }
        let badges_w: f32 = badges.iter().map(|b| b.chars().count() as f32 * 6.5 + 10.0).sum();
        // Leave the eye and menu in place even when hovering reveals the eye.
        let available = rect.right() - x - 46.0 - 12.0 - badges_w;
        let gone = r.upstream_gone.then(|| {
            ui.painter().layout_no_wrap(tr!("panels-upstream-gone").into(), FontId::proportional(10.5), c.fg2)
        });
        let compact = gone.as_ref().is_some_and(|g| compact_upstream_badge(available, g.size().x));
        let gone_w = gone.as_ref().map_or(0.0, |g| if compact { 16.0 } else { g.size().x + BADGE_PADDING });
        let font = if is_head { super::fonts::semibold(13.0) } else { FontId::proportional(13.0) };
        let g = widgets::fit(ui, label, font, if is_head { c.white(1.0) } else { c.fg }, available - gone_w);
        ui.painter().galley(pos2(x, rect.center().y - g.size().y / 2.0), g.clone(), c.fg);
        x += g.size().x + 6.0;
        if let Some(gone) = gone {
            let br = Rect::from_center_size(pos2(x + gone_w / 2.0, rect.center().y), vec2(gone_w, 15.0));
            if compact {
                icons::paint(ui, br, Icon::TriangleAlert, 14.0, WARN);
            } else {
                ui.painter().rect_filled(br, CornerRadius::same(3), c.white(0.1));
                ui.painter().galley(br.center() - gone.size() / 2.0, gone, c.fg2);
            }
            x += gone_w + 4.0;
        }
        for b in &badges {
            let w = b.chars().count() as f32 * 6.5 + 6.0;
            let br = Rect::from_min_size(pos2(x, rect.center().y - 7.5), vec2(w, 15.0));
            ui.painter().rect_filled(br, CornerRadius::same(3), c.white(0.1));
            ui.painter().text(br.center(), Align2::CENTER_CENTER, b, FontId::proportional(10.5), c.fg2);
            x += w + 4.0;
        }
        // Hide / show in the graph, kept left of the actions button.
        let eye = Rect::from_min_size(pos2(rect.right() - 46.0, rect.center().y - 8.0), Vec2::splat(16.0));
        let eye_resp = ui.interact(eye, ui.scope_id().with(("eye", &r.full)), Sense::click());
        if is_hidden || resp.hovered() || eye_resp.hovered() {
            icons::paint(ui, eye, if is_hidden { Icon::EyeOff } else { Icon::Eye }, 13.0, if is_hidden { WARN } else if eye_resp.hovered() { c.white(1.0) } else { c.fg2 });
        }
        if eye_resp.tip(if is_hidden { tr!("panels-show-in-the-graph") } else { tr!("panels-hide-in-the-graph") }).clicked() {
            let full = r.full.clone();
            later.push(Box::new(move |app| app.toggle_ref_list(tab, "hidden", &full)));
        } else if resp.clicked() {
            *selected_row = Some(id);
            *select = Some(r.sha.clone());
        }
        let resp = if r.upstream_gone {
            resp.tip(tr!("panels-the-upstream-branch-no-longer-exists", upstream = r.upstream))
        } else { resp.tip(if is_head {
            tr!("panels-checked-out")
        } else if r.kind == RefKind::Local && super::repo::other_worktree(v, &r.name).is_some() {
            tr!("panels-double-click-to-open-its-worktree")
        } else if r.kind == RefKind::Remote {
            tr!("panels-double-click-to-check-out-and")
        } else {
            tr!("panels-double-click-to-checkout")
        }) };
        if resp.double_clicked() && !is_head {
            let target = r.clone();
            later.push(Box::new(move |app| app.checkout_ref(tab, &target)));
        }
        let r2 = r.clone();
        ctxmenu::attach_row(ui, &resp, is_head || selected, later, || self.branch_menu(tab, v, &r2));
    }

    /// "Hide all …" and "Show all …" for `refs`, with those two labels.
    fn hide_all_entries(&self, tab: u64, v: &RepoView, refs: &[GitRef], (hide, show): (String, String)) -> Vec<Entry> {
        if refs.is_empty() {
            return Vec::new();
        }
        let hidden = self.hidden_refs(&v.path);
        let hideable: Vec<String> = refs.iter().filter(|r| !(r.kind == RefKind::Local && Some(&r.name) == v.data.head_branch.as_ref())).map(|r| r.full.clone()).collect();
        let fulls: Vec<String> = refs.iter().map(|r| r.full.clone()).collect();
        let all_hidden = hideable.iter().all(|f| hidden.contains(f));
        let any_hidden = fulls.iter().any(|f| hidden.contains(f));
        vec![
            ctxmenu::off(item(hide, move |app| app.set_hidden_many(tab, hideable, true)), !all_hidden),
            ctxmenu::off(item(show, move |app| app.set_hidden_many(tab, fulls, false)), any_hidden),
        ]
    }

    fn hide_all_menu(&self, resp: &egui::Response, tab: u64, v: &RepoView, refs: &[GitRef], what: &str, later: &mut Vec<Later>) {
        if refs.is_empty() {
            return;
        }
        ctxmenu::attach(resp, later, || self.hide_all_entries(tab, v, refs, (tr!("panels-hide-all", what = what), tr!("panels-show-all", what = what))));
    }

    pub(crate) fn want_lfs_locks(&mut self, tab: u64) {
        let Some(r) = self.repo_mut(tab) else { return };
        if r.side.locks_loading {
            return;
        }
        r.side.locks_loading = true;
        let path = r.path.clone();
        self.spawn(move || super::Msg::Locks { tab, result: gitcraft_core::manage::lfs_locks(std::path::Path::new(&path)) });
    }

    /// The left panel shrunk to icons with counts.
    pub(crate) fn left_strip(&self, ui: &mut Ui, tab: Option<u64>, r: Option<&RepoTab>, later: &mut Vec<Later>) {
        let c = p();
        let rect = ui.max_rect();
        ui.painter().rect_filled(rect, CornerRadius::ZERO, c.panel);
        ui.painter().line_segment([rect.right_top(), rect.right_bottom()], Stroke::new(1.0, c.black(0.3)));
        let v = r.and_then(|r| r.view.as_ref());
        let locals = v.map_or(0, |v| v.data.refs.iter().filter(|r| r.kind == RefKind::Local).count());
        let items = [
            (SidebarSection::Local, Icon::Laptop, tr!("panels-local"), Some(locals)),
            (SidebarSection::Remote, Icon::Cloud, tr!("panels-remote"), Some(v.map_or(0, |v| v.data.refs.iter().filter(|r| r.kind == RefKind::Remote).count()))),
            (SidebarSection::Worktrees, Icon::Network, tr!("panels-worktrees"), Some(v.map_or(0, |v| v.data.worktrees.len()))),
            // Patch files (export and apply), the full panel's PATCHES section; it has no count.
            (SidebarSection::Patches, Icon::CloudCog, tr!("panels-patches"), None),
            // The loaded pull requests, as the full panel counts them; none before they load.
            (SidebarSection::PullRequests, Icon::GitPullRequest, tr!("panels-pull-requests-2"), tab.and_then(|t| self.hosted.get(&t)).filter(|h| h.prs.started && !h.prs.loading).map(|h| h.prs.items.len())),
            (SidebarSection::Issues, Icon::CircleDot, tr!("panels-issues"), None),
            (SidebarSection::Teams, Icon::Users, tr!("panels-teams"), None),
        ];
        let mut y = rect.top() + 9.0;
        let b = Rect::from_center_size(pos2(rect.center().x, y + 8.5), Vec2::splat(17.0));
        let resp = ui.interact(b, ui.scope_id().with("strip_expand"), Sense::click());
        ui.painter().circle_filled(b.center(), 8.5, if resp.hovered() { c.white(1.0) } else { c.white(0.85) });
        icons::paint(ui, b, Icon::ChevronsRight, 12.0, c.panel);
        let mut expand = resp.tip(tr!("panels-expand-panel-ctrl-j")).clicked();
        y += 17.0 + 8.0 + 3.0;
        for section in self.visible_sidebar_sections(tab, r) {
            let Some((_, icon, label, n)) = items.iter().copied().find(|item| item.0 == section) else { continue };
            let h = if n.is_some() { 32.0 } else { 23.0 };
            let ir = Rect::from_min_size(pos2(rect.left(), y), vec2(rect.width(), h));
            let resp = ui.interact(ir, ui.scope_id().with(("strip", label)), Sense::click());
            let ink = if resp.hovered() { c.white(1.0) } else { c.white(0.7) };
            icons::paint(ui, Rect::from_center_size(pos2(ir.center().x, y + 4.0 + 7.5), Vec2::splat(15.0)), icon, 15.0, ink);
            if let Some(n) = n {
                ui.painter().text(pos2(ir.center().x, y + 4.0 + 15.0 + 6.0), Align2::CENTER_CENTER, n.to_string(), FontId::proportional(9.5), c.fg2);
            }
            if resp.tip(label).clicked() {
                expand = true;
            }
            y += h + 3.0;
        }
        if expand {
            later.push(Box::new(|app| {
                if app.settings.flag("showLeft", true) {
                    app.left_peek = true;
                } else {
                    app.settings.set("showLeft", true);
                }
            }));
        }
    }
}

/// The message of an annotated tag (`refs/tags/…`), read once in the background; `None` while it is read and for a
/// lightweight tag.
pub(crate) fn tag_annotation(ctx: &egui::Context, repo: &str, full: &str) -> Option<String> {
    use std::collections::HashMap;
    use std::sync::{LazyLock, Mutex};
    type Notes = Mutex<HashMap<(String, String), Option<Option<String>>>>;
    static NOTES: LazyLock<Notes> = LazyLock::new(Default::default);
    let key = (repo.to_owned(), full.to_owned());
    let mut notes = NOTES.lock().unwrap_or_else(|e| e.into_inner());
    match notes.get(&key) {
        Some(Some(note)) => return note.clone(),
        Some(None) => return None,
        None => {}
    }
    notes.insert(key.clone(), None);
    let ctx = ctx.clone();
    std::thread::spawn(move || {
        let note = read_tag_annotation(&key.0, &key.1);
        NOTES.lock().unwrap_or_else(|e| e.into_inner()).insert(key, Some(note));
        ctx.request_repaint();
    });
    None
}

pub(super) fn read_tag_annotation(repo: &str, full: &str) -> Option<String> {
    let out = gitcraft_core::git::run(std::path::Path::new(repo), &["for-each-ref", "--format=%(objecttype)%00%(contents)", full]);
    out.stdout.split_once('\0').filter(|(kind, _)| *kind == "tag").map(|(_, text)| text.trim().to_owned()).filter(|text| !text.is_empty())
}

#[derive(Default)]
struct BranchFolder<'a> {
    children: std::collections::BTreeMap<&'a str, BranchFolder<'a>>,
    branches: Vec<(&'a str, &'a GitRef)>,
}

impl<'a> BranchFolder<'a> {
    fn from_refs(refs: impl IntoIterator<Item = (&'a str, &'a GitRef)>) -> Self {
        let mut root = Self::default();
        for (path, branch) in refs {
            let mut parts = path.rsplitn(2, '/');
            let leaf = parts.next().unwrap_or(path);
            let mut folder = &mut root;
            for segment in parts.flat_map(|prefix| prefix.split('/')) {
                folder = folder.children.entry(segment).or_default();
            }
            folder.branches.push((leaf, branch));
        }
        root
    }

    fn draw(&self, ui: &mut Ui, indent: usize, filtering: bool, leaf: &mut impl FnMut(&mut Ui, usize, &str, &GitRef)) {
        for (&name, folder) in &self.children {
            ui.push_id(name, |ui| {
                let id = ui.scope_id().with("expanded");
                let expanded = ui.data(|d| d.get_temp::<bool>(id)).unwrap_or(true);
                let open = filtering || expanded;
                let icon = if open { Icon::ChevronDown } else { Icon::ChevronRight };
                if row(ui, indent, icon, name, None, false, None).clicked() && !filtering {
                    ui.data_mut(|d| d.insert_temp(id, !expanded));
                }
                if open {
                    folder.draw(ui, indent + 1, filtering, leaf);
                }
            });
        }
        for (name, branch) in &self.branches {
            leaf(ui, indent, name, branch);
        }
    }
}

fn join_sub(repo: &str, sub: &str) -> String {
    if cfg!(windows) { format!("{repo}\\{}", sub.replace('/', "\\")) } else { format!("{repo}/{sub}") }
}

/// Version-aware ordering (v1.10 after v1.9).
pub fn natural_cmp(a: &str, b: &str) -> std::cmp::Ordering {
    let (mut x, mut y) = (a.chars().peekable(), b.chars().peekable());
    loop {
        match (x.peek().copied(), y.peek().copied()) {
            (None, None) => return std::cmp::Ordering::Equal,
            (None, _) => return std::cmp::Ordering::Less,
            (_, None) => return std::cmp::Ordering::Greater,
            (Some(p), Some(q)) if p.is_ascii_digit() && q.is_ascii_digit() => {
                let mut n1 = String::new();
                while let Some(d) = x.peek().copied().filter(char::is_ascii_digit) {
                    n1.push(d);
                    x.next();
                }
                let mut n2 = String::new();
                while let Some(d) = y.peek().copied().filter(char::is_ascii_digit) {
                    n2.push(d);
                    y.next();
                }
                let (t1, t2) = (n1.trim_start_matches('0'), n2.trim_start_matches('0'));
                let o = t1.len().cmp(&t2.len()).then_with(|| t1.cmp(t2));
                if o != std::cmp::Ordering::Equal {
                    return o;
                }
            }
            (Some(p), Some(q)) => {
                let o = p.to_lowercase().cmp(q.to_lowercase());
                if o != std::cmp::Ordering::Equal {
                    return o;
                }
                x.next();
                y.next();
            }
        }
    }
}

/// A section header (30 px): chevron, icon, title, an action shown under the pointer, a count.
/// Returns whether the title was clicked, and the header's response (for its menu).
fn section(ui: &mut Ui, title: &str, icon: Icon, count: Option<usize>, open: bool, action: Option<(Icon, &str)>, on_action: &mut dyn FnMut(&mut Ui)) -> (bool, egui::Response) {
    let (clicked, response, _) = section_inner(ui, title, icon, count, open, action, on_action, None);
    (clicked, response)
}

#[allow(clippy::too_many_arguments)]
fn section_inner(ui: &mut Ui, title: &str, icon: Icon, count: Option<usize>, open: bool, action: Option<(Icon, &str)>, on_action: &mut dyn FnMut(&mut Ui), focus: Option<bool>) -> (bool, egui::Response, bool) {
    let c = p();
    let width = ui.available_width();
    let (rect, resp) = ui.allocate_exact_size(vec2(width, 30.0), Sense::click());
    let hovered = ui.rect_contains_pointer(rect);
    if hovered {
        ui.painter().rect_filled(rect, CornerRadius::ZERO, c.white(0.05));
    }
    let mut x = rect.left() + 8.0;
    widgets::chevron(ui, Rect::from_min_size(pos2(x, rect.center().y - 7.0), Vec2::splat(14.0)), open, 14.0, c.white(0.7));
    x += 21.0;
    icons::paint(ui, Rect::from_min_size(pos2(x, rect.center().y - 7.0), Vec2::splat(14.0)), icon, 14.0, c.white(0.75));
    x += 20.0;
    ui.painter().text(pos2(x, rect.center().y), Align2::LEFT_CENTER, title, super::fonts::semibold(12.5), c.fg);
    let mut right = rect.right() - 14.0;
    if let Some(n) = count {
        let g = ui.painter().layout_no_wrap(n.to_string(), FontId::proportional(12.5), c.fg);
        right -= g.size().x;
        ui.painter().galley(pos2(right, rect.center().y - g.size().y / 2.0), g, c.fg);
        right -= 8.0;
    }
    let mut action_clicked = false;
    if let Some((icon, tip)) = action {
        // Always there for the keyboard; the icon is drawn only while the header is hovered or the action focused.
        let ar = Rect::from_min_size(pos2(right - 18.0, rect.center().y - 9.0), Vec2::splat(18.0));
        let aresp = ui.interact(ar, ui.scope_id().with(("section_action", title)), Sense::click());
        if hovered || aresp.has_focus() {
            if aresp.hovered() {
                ui.painter().rect_filled(ar, CornerRadius::same(3), c.white(0.1));
            }
            if aresp.has_focus() {
                ui.painter().rect_stroke(ar, CornerRadius::same(3), Stroke::new(1.0, ACCENT), StrokeKind::Inside);
            }
            icons::paint(ui, ar, icon, 13.0, if aresp.hovered() { c.white(1.0) } else { c.white(0.7) });
        }
        if aresp.tip(tip).clicked() {
            action_clicked = true;
            on_action(ui);
        }
        right -= 24.0;
    }
    let focus_clicked = focus.is_some_and(|focused| {
        let rect = Rect::from_min_size(pos2(right - 18.0, rect.center().y - 9.0), Vec2::splat(18.0));
        let button = ui.interact(rect, ui.scope_id().with(("section-focus", title)), Sense::click());
        let label = if focused { tr!("panels-restore-sidebar-sections").into() } else { tr!("panels-focus-section", section = title.to_lowercase()) };
        button.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Button, true, &label));
        if focused || hovered || button.has_focus() {
            if button.hovered() || focused {
                ui.painter().rect_filled(rect, CornerRadius::same(3), if focused { ACCENT.gamma_multiply(0.22) } else { c.white(0.1) });
            }
            if button.has_focus() {
                ui.painter().rect_stroke(rect, CornerRadius::same(3), Stroke::new(1.0, ACCENT), StrokeKind::Inside);
            }
            icons::paint(ui, rect, if focused { Icon::X } else { Icon::ScanLine }, 13.0, if focused { c.white(1.0) } else { c.white(0.7) });
        }
        button.tip(label).clicked()
    });
    (resp.clicked() && !action_clicked && !focus_clicked, resp, focus_clicked)
}

/// A 24 px row in a section.
fn row(ui: &mut Ui, indent: usize, icon: Icon, label: &str, note: Option<&str>, bold: bool, icon_color: Option<Color32>) -> egui::Response {
    selectable_row(ui, indent, icon, label, note, bold, icon_color, false)
}

/// A remote's group row: a chevron that folds its branches, its owner picture or service icon, then its name.
fn remote_row(ui: &mut Ui, indent: usize, open: bool, label: &str, icon: Icon, avatar: Option<&egui::TextureHandle>) -> egui::Response {
    let c = p();
    let width = ui.available_width();
    let (rect, resp) = ui.allocate_exact_size(vec2(width, 24.0), Sense::click());
    resp.widget_info(|| egui::WidgetInfo::labeled(egui::Role::DisclosureTriangle, true, label));
    ui.ctx().accesskit_node_builder(resp.id, |node| node.set_expanded(open));
    if resp.hovered() || resp.has_focus() {
        ui.painter().rect_filled(rect, CornerRadius::ZERO, c.hoverrow);
    }
    if resp.has_focus() {
        ui.painter().rect_stroke(rect, CornerRadius::ZERO, Stroke::new(1.0, ACCENT), StrokeKind::Inside);
    }
    let ink = c.fg.gamma_multiply(0.6);
    let mut x = rect.left() + 12.0 + indent as f32 * 16.0;
    widgets::chevron(ui, Rect::from_min_size(pos2(x, rect.center().y - 6.5), Vec2::splat(13.0)), open, 13.0, ink);
    x += 16.0;
    if let Some(picture) = avatar {
        super::avatars::paint(ui.painter(), picture, pos2(x + 6.5, rect.center().y), 14.0, 1.0);
    } else {
        icons::paint(ui, Rect::from_min_size(pos2(x, rect.center().y - 6.5), Vec2::splat(13.0)), icon, 13.0, ink);
    }
    x += 20.0;
    let right = rect.right() - 12.0 - ctxmenu::ROW_ACTIONS_W;
    let g = widgets::fit(ui, label, super::fonts::semibold(13.0), c.white(1.0), right - x);
    ui.painter().galley(pos2(x, rect.center().y - g.size().y / 2.0), g, c.white(1.0));
    resp
}

#[allow(clippy::too_many_arguments)]
fn selectable_row(ui: &mut Ui, indent: usize, icon: Icon, label: &str, note: Option<&str>, bold: bool, icon_color: Option<Color32>, selected: bool) -> egui::Response {
    let c = p();
    let width = ui.available_width();
    let (rect, resp) = ui.allocate_exact_size(vec2(width, 24.0), Sense::click());
    if selected || resp.hovered() {
        ui.painter().rect_filled(rect, CornerRadius::ZERO, if selected { c.selrow } else { c.hoverrow });
    }
    let mut x = rect.left() + 12.0 + indent as f32 * 16.0;
    icons::paint(ui, Rect::from_min_size(pos2(x, rect.center().y - 6.5), Vec2::splat(13.0)), icon, 13.0, icon_color.unwrap_or(c.fg.gamma_multiply(0.6)));
    x += 20.0;
    // Keep the right end free for the row's actions button.
    let right = rect.right() - 12.0 - ctxmenu::ROW_ACTIONS_W;
    let note_w = note.map_or(0.0, |_| (rect.right() - x) * 0.4);
    let font = if bold { super::fonts::semibold(13.0) } else { FontId::proportional(13.0) };
    let g = widgets::fit(ui, label, font, if bold { c.white(1.0) } else { c.fg }, right - x - note_w - if note.is_some() { 7.0 } else { 0.0 });
    ui.painter().galley(pos2(x, rect.center().y - g.size().y / 2.0), g.clone(), c.fg);
    if let Some(n) = note {
        let ng = widgets::fit(ui, n, FontId::proportional(11.0), c.fg3, note_w);
        ui.painter().galley(pos2(x + g.size().x + 7.0, rect.center().y - ng.size().y / 2.0), ng, c.fg3);
    }
    resp
}

fn note(ui: &mut Ui, text: &str) {
    let c = p();
    ui.horizontal(|ui| {
        ui.add_space(44.0);
        ui.add(egui::Label::new(egui::RichText::new(text).size(12.0).color(c.fg3)).wrap());
    });
    ui.add_space(4.0);
}

pub(crate) fn section_row(ui: &mut Ui, indent: usize, icon: Icon, label: &str, note_text: Option<&str>, icon_color: Option<Color32>) -> egui::Response {
    row(ui, indent, icon, label, note_text, false, icon_color)
}

pub(crate) fn section_head(ui: &mut Ui, title: &str, icon: Icon, count: Option<usize>, open: bool, action: Option<(Icon, &str)>, on_action: &mut dyn FnMut(&mut Ui)) -> (bool, egui::Response) {
    section(ui, title, icon, count, open, action, on_action)
}

pub(crate) fn section_note(ui: &mut Ui, text: &str) {
    note(ui, text);
}

const BADGE_PADDING: f32 = 6.0;

fn compact_upstream_badge(available: f32, text_width: f32) -> bool {
    const MIN_BRANCH_WIDTH: f32 = 64.0;
    available - text_width - BADGE_PADDING < MIN_BRANCH_WIDTH
}

#[cfg(test)]
mod tests {
    #[test]
    fn missing_upstream_leaves_room_for_the_branch_name() {
        use super::compact_upstream_badge;
        assert!(compact_upstream_badge(110.0, 85.0));
        assert!(!compact_upstream_badge(200.0, 85.0));
        assert!(compact_upstream_badge(200.0, 160.0));
    }

    #[test]
    fn tags_sort_by_version() {
        let mut v = vec!["v1.9", "v1.10", "v1.2"];
        v.sort_by(|a, b| super::natural_cmp(b, a));
        assert_eq!(v, ["v1.10", "v1.9", "v1.2"]);
    }

    #[test]
    fn required_sidebar_sections_remain_visible_and_saved_order_is_preserved() {
        use super::{SidebarLayout, SidebarSection};
        let mut settings = crate::settings::Store::in_memory();
        settings.set("sidebarSectionLayout", SidebarLayout {
            order: vec![SidebarSection::Remote, SidebarSection::Remote, SidebarSection::Local],
            hidden: vec![SidebarSection::Teams, SidebarSection::Issues, SidebarSection::Patches],
        });
        let rows = SidebarLayout::read(&settings).visible(|section| section == SidebarSection::Teams);
        assert_eq!(&rows[..2], &[SidebarSection::Remote, SidebarSection::Local]);
        assert!(rows.contains(&SidebarSection::Teams));
        assert!(!rows.contains(&SidebarSection::Issues));
        assert!(!rows.contains(&SidebarSection::Patches));
        assert_eq!(rows.len(), 10);
    }
}
