//! The right panel: staging and committing (or stashing, or saving a patch) for the working
//! changes, and the details of a selected commit, a comparison of two commits, or what can be
//! done with several picked commits.

use super::widgets::Tip;
use super::App;
use super::ctxmenu::{self, Later};
use super::icons::{self, Icon};
use super::repo::{DiffTarget, Draft, Loaded, RepoTab, Selection};
use super::theme::{ACCENT, AI, BAD, GOOD, p};
use super::widgets::{self, Kind, MODIFIED, REMOVED, SELECTED_BRANCH};
use egui::{Align2, CornerRadius, FontId, Rect, Sense, Stroke, StrokeKind, Ui, Vec2, pos2, vec2};
use gitcraft_core::actions::{Action, StashRecovery, StashRecoveryKind};
use gitcraft_core::git::{DiffSource, FileChange, WORKDIR, WorkStatus};
use gitcraft_core::session::{TreeEntry, TreeKind};
use std::collections::{BTreeMap, BTreeSet};

mod spelling;

#[derive(Default)]
pub(super) struct CommitTree {
    sha: String,
    browsing: bool,
    search: String,
    expanded: BTreeSet<String>,
    directories: BTreeMap<String, Loaded<Vec<TreeEntry>>>,
}

enum CommitTreeRow<'a> {
    Entry(&'a TreeEntry, String),
    Note(&'a str),
    Failed { folder: String, error: &'a str },
}

impl CommitTree {
    fn visible_rows<'a>(&'a self, folder: &str, depth: usize, search: &str, rows: &mut Vec<(usize, CommitTreeRow<'a>)>, missing: &mut Vec<String>) {
        match self.directories.get(folder) {
            Some(Loaded::Ready(entries)) => {
                let start = rows.len();
                for entry in entries {
                    let directory = entry.kind == TreeKind::Directory;
                    let path = if folder.is_empty() { entry.name.clone() } else { format!("{folder}/{}", entry.name) };
                    if !directory && !search.is_empty() && !path.to_lowercase().contains(search) {
                        continue;
                    }
                    rows.push((depth, CommitTreeRow::Entry(entry, path.clone())));
                    if directory && self.expanded.contains(&path) {
                        self.visible_rows(&path, depth + 1, search, rows, missing);
                    }
                }
                if rows.len() == start {
                    rows.push((depth, CommitTreeRow::Note(if search.is_empty() { "This folder is empty." } else { "No matching files." })));
                }
            }
            Some(Loaded::Failed(error)) => rows.push((depth, CommitTreeRow::Failed { folder: folder.to_owned(), error })),
            state => {
                rows.push((depth, CommitTreeRow::Note("Loading files…")));
                if state.is_none() {
                    missing.push(folder.to_owned());
                }
            }
        }
    }


}

/// The working-changes panel's own state.
#[derive(Default)]
pub struct WorkUi {
    pub tab: WorkTab,
    pub options_open: bool,
    pub(super) commit_identity: Option<(u64, Loaded<gitcraft_core::accounts::CommitIdentity>)>,
    pub unstaged_closed: bool,
    pub staged_closed: bool,
    file_filter: String,
    pub stash_message: String,
    stash_scope: StashScope,
    pub skip_hooks: Option<bool>,
    pub sign_off: bool,
    pub coauthors: String,
    /// The commit running now: the draft and co-authors it was made from, and whether to push
    /// once it succeeds.
    pub submitted: Option<Submitted>,
    /// Folders closed in the tree view.
    pub closed: std::collections::HashSet<String>,
    pub template_applied: bool,
    pub abort_merge_prefill: Option<Draft>,
    pub commit_ai_error: Option<String>,
    summary_spelling: spelling::State,
    description_spelling: spelling::State,
}

#[derive(Default, Clone, Copy, PartialEq, Eq)]
pub enum WorkTab {
    #[default]
    Commit,
    Stash,
    Patch,
}

#[derive(Default, Clone, Copy, PartialEq, Eq)]
enum StashScope {
    #[default]
    All,
    Tracked,
    KeepStaged,
    Untracked,
}

impl StashScope {
    const CHOICES: [Self; 4] = [Self::All, Self::Tracked, Self::KeepStaged, Self::Untracked];

    fn label(self) -> &'static str {
        match self {
            Self::All => "All changes",
            Self::Tracked => "Tracked changes only",
            Self::KeepStaged => "Keep staged changes",
            Self::Untracked => "Untracked files only",
        }
    }

    fn hint(self) -> &'static str {
        match self {
            Self::All => "Include staged, unstaged, and untracked files.",
            Self::Tracked => "New untracked files stay in the working folder.",
            Self::KeepStaged => "Stash changes and new files while keeping staged changes in place.",
            Self::Untracked => "Leave tracked edits and the index in place.",
        }
    }

    fn action(self, message: String) -> Action {
        match self {
            Self::All => Action::Stash { message },
            Self::Tracked => Action::StashTracked { message },
            Self::KeepStaged => Action::StashKeepIndex { message },
            Self::Untracked => Action::StashUntracked { message },
        }
    }
}

/// The heights the work form can take, leaving the file lists at least 60 px.
const WORK_FORM_MIN: f32 = 120.0;
const WORK_FORM_MAX: f32 = 800.0;
const WORK_FORM_DEFAULT: f32 = 300.0;
const WORK_FORM_HEIGHT: &str = "workFormHeight";

/// Files changed in the index and the working folder, counted once.
pub fn working_changes(s: &WorkStatus) -> (usize, usize, usize, usize) {
    let mut files: BTreeMap<&str, &FileChange> = s.staged.iter().map(|f| (f.path.as_str(), f)).collect();
    for f in &s.unstaged {
        let staged = files.get(f.path.as_str()).copied();
        files.insert(f.path.as_str(), if staged.is_some_and(|x| x.status == 'A' || x.status == 'R') { staged.expect("checked") } else { f });
    }
    let total = files.len();
    let added = files.values().filter(|f| f.status == 'A' || f.status == '?').count();
    let deleted = files.values().filter(|f| f.status == 'D').count();
    (total, added, deleted, total - added - deleted)
}

fn discard_summary(status: &WorkStatus) -> String {
    let untracked = status.unstaged.iter().filter(|f| f.status == '?').count();
    let staged = status.staged.len();
    let unstaged = status.unstaged.len() - untracked;
    let (total, ..) = working_changes(status);
    let overlap = if total < staged + unstaged + untracked {
        "\nA file with staged and unstaged changes appears in both counts."
    } else {
        ""
    };
    format!("{total} file{} affected\n\nStaged  {staged}\nUnstaged  {unstaged}\nUntracked  {untracked}{overlap}\n\nUse Undo or the discard backup in Actions to recover the files.", if total == 1 { "" } else { "s" })
}

fn file_matches(file: &FileChange, search: &str) -> bool {
    search.is_empty() || file.path.to_lowercase().contains(search)
        || file.original_path.as_ref().is_some_and(|path| path.to_lowercase().contains(search))
}

fn stash_recovery_counts(recovery: &StashRecovery, status: &WorkStatus) -> (usize, usize, usize) {
    let paths: std::collections::HashSet<_> = recovery.paths.iter().chain(&recovery.stash_paths).map(String::as_str).collect();
    let affected = |file: &&FileChange| paths.contains(file.path.as_str());
    let staged = status.staged.iter().filter(affected).count();
    let (unresolved, unstaged) = status.unstaged.iter().filter(affected)
        .fold((0, 0), |(conflicts, working), file| {
            if file.status == 'U' { (conflicts + 1, working) } else { (conflicts, working + 1) }
        });
    (unresolved, staged, unstaged)
}

fn stash_recovery_panel(ui: &mut Ui, recovery: &StashRecovery, view: &gitcraft_core::session::RepoView, tab_ui: &mut super::repo::TabUi) -> bool {
    let c = p();
    let (unresolved, staged, unstaged) = stash_recovery_counts(recovery, &view.data.status);
    let stash = recovery.stash_sha.as_ref().and_then(|sha| view.data.stashes.iter().find(|stash| &stash.sha == sha));
    let (title, instruction) = match recovery.kind {
        StashRecoveryKind::Pop => ("Stash pop stopped on conflicts", "Resolve the files to keep the reapplied changes."),
        StashRecoveryKind::Apply => ("Stash apply stopped on conflicts", "Resolve the files to keep the reapplied changes."),
        StashRecoveryKind::Branch => ("Stash branch stopped on conflicts", "Resolve the files on the new branch."),
        StashRecoveryKind::Pull => ("Pull completed with autostash conflicts", "The upstream changes are on the branch. Resolve the local changes that Git reapplied."),
    };
    let other_conflicts = view.data.status.unstaged.iter().any(|file| file.status == 'U' && !recovery.paths.contains(&file.path));
    let tone = if unresolved > 0 || other_conflicts { MODIFIED } else { GOOD };
    let mut review = false;
    let mut dismiss = false;
    egui::Frame::new().fill(tone.gamma_multiply(0.10)).stroke(Stroke::new(1.0, tone.gamma_multiply(0.5)))
        .corner_radius(CornerRadius::same(4)).outer_margin(egui::Margin::symmetric(8, 4))
        .inner_margin(egui::Margin::symmetric(9, 7)).show(ui, |ui| {
            ui.spacing_mut().item_spacing = vec2(6.0, 4.0);
            ui.label(egui::RichText::new(if unresolved > 0 { title } else if other_conflicts { "Other conflicts remain" } else { "Stash conflicts resolved" }).strong().color(c.fg));
            let paths = recovery.paths.len();
            let scope = if recovery.stash_paths.is_empty() { "Conflict paths" } else { "Stash paths" };
            ui.label(egui::RichText::new(format!("{scope} · {unresolved} unresolved · {staged} staged · {unstaged} unstaged")).size(12.0).color(c.fg2));
            if let Some(stash) = stash {
                let sha: String = stash.sha.chars().take(7).collect();
                ui.add(egui::Label::new(egui::RichText::new(format!("Retained stash · {sha} · {}", stash.display_message())).size(12.0).color(c.fg)).truncate())
                    .tip(stash.display_message());
            } else if recovery.stash_sha.is_none() {
                ui.label(egui::RichText::new("Check Stashes for the copy Git saved after the conflict.").size(12.0).color(c.fg2));
            } else {
                ui.label(egui::RichText::new("The original stash is absent from the current stash list.").size(12.0).color(c.fg2));
            }
            ui.label(egui::RichText::new(if unresolved > 0 { instruction.to_owned() } else {
                format!("Review {paths} resolved {} and any other reapplied changes before committing or deleting the stash.", if paths == 1 { "path" } else { "paths" })
            }).size(12.0).color(c.fg2));
            ui.horizontal_wrapped(|ui| {
                if stash.is_some() {
                    review = widgets::small(ui, Kind::Default, "Review Stash").clicked();
                }
                if unresolved == 0 {
                    dismiss = widgets::small(ui, Kind::Default, "Dismiss").clicked();
                }
            });
        });
    if review && let Some(stash) = stash {
        tab_ui.select(Selection::Commit(stash.sha.clone()));
        tab_ui.conflict = None;
    }
    dismiss
}

/// Add Co-authored-by trailers for each `Name <email>` in the comma-separated list.
/// What a commit was made from, kept until its result arrives.
#[derive(Clone, Default)]
pub struct Submitted {
    pub draft: super::repo::Draft,
    pub coauthors: String,
    pub push: bool,
}

pub fn with_coauthors(description: &str, list: &str) -> String {
    let people: Vec<&str> = list.split(',').map(str::trim).filter(|p| {
        let Some((name, rest)) = p.split_once('<') else { return false };
        let Some(email) = rest.strip_suffix('>') else { return false };
        !name.trim().is_empty() && email.contains('@') && !email.contains(char::is_whitespace) && !email.contains(['<', '>'])
    }).collect();
    if people.is_empty() {
        return description.to_owned();
    }
    let trailers: Vec<String> = people.iter().map(|p| format!("Co-authored-by: {p}")).collect();
    if description.trim().is_empty() { trailers.join("\n") } else { format!("{}\n\n{}", description.trim_end(), trailers.join("\n")) }
}

struct TreeNode<'a> {
    name: String,
    path: String,
    dirs: BTreeMap<String, TreeNode<'a>>,
    files: Vec<&'a FileChange>,
    counts: [usize; 3],
}

fn build_tree<'a>(files: &[&'a FileChange]) -> TreeNode<'a> {
    let mut root = TreeNode { name: String::new(), path: String::new(), dirs: BTreeMap::new(), files: Vec::new(), counts: [0; 3] };
    for f in files {
        let parts: Vec<&str> = f.path.split('/').collect();
        let mut node = &mut root;
        for part in &parts[..parts.len() - 1] {
            let path = if node.path.is_empty() { part.to_string() } else { format!("{}/{part}", node.path) };
            node = node.dirs.entry(part.to_string()).or_insert_with(|| TreeNode { name: part.to_string(), path, dirs: BTreeMap::new(), files: Vec::new(), counts: [0; 3] });
        }
        node.files.push(f);
    }
    fn rollup(n: &mut TreeNode) {
        for f in &n.files {
            match f.status {
                'A' | '?' => n.counts[1] += 1,
                'D' => n.counts[2] += 1,
                _ => n.counts[0] += 1,
            }
        }
        let mut add = [0; 3];
        for d in n.dirs.values_mut() {
            rollup(d);
            for i in 0..3 {
                add[i] += d.counts[i];
            }
        }
        for i in 0..3 {
            n.counts[i] += add[i];
        }
    }
    rollup(&mut root);
    root
}

/// What a file row does.
pub struct FileRows<'a> {
    pub files: &'a [FileChange],
    pub active: Option<&'a str>,
    /// The hover button: (label, kind).
    pub button: Option<(&'a str, Kind)>,
    pub partially_staged: Option<&'a BTreeSet<&'a str>>,
}

pub enum FileEvent {
    Open(FileChange),
    Button(FileChange),
}

impl App {
    pub(super) fn invalidate_commit_identities(&mut self) {
        for repo in self.repos.values_mut() {
            repo.work.commit_identity = None;
        }
    }

    fn want_commit_identity(&mut self, tab: u64) {
        let Some(repo) = self.repo_mut(tab).filter(|repo| repo.work.commit_identity.is_none()) else { return };
        let request = super::unique_id();
        let path = repo.path.clone();
        repo.work.commit_identity = Some((request, Loaded::Loading));
        self.spawn(move || {
            let identity = gitcraft_core::accounts::commit_identity(std::path::Path::new(&path));
            super::Msg::Apply(Box::new(move |app: &mut App| {
                if let Some(repo) = app.repo_mut(tab)
                    && repo.work.commit_identity.as_ref().is_some_and(|(current, _)| *current == request)
                {
                    repo.work.commit_identity = Some((request, Loaded::Ready(identity)));
                }
            }))
        });
    }

    /// Draw a file list in path or tree view; returns what was clicked.
    fn file_list(&self, ui: &mut Ui, id: egui::Id, rows: FileRows, closed: &mut std::collections::HashSet<String>, menu: &dyn Fn(&FileChange) -> Vec<ctxmenu::Entry>, later: &mut Vec<Later>) -> Option<FileEvent> {
        let c = p();
        let tree = self.settings.string("fileView", "tree") == "tree";
        let by_status = self.settings.string("fileSort", "path") == "status";
        let mut sorted: Vec<&FileChange> = rows.files.iter().collect();
        sorted.sort_by(|a, b| if by_status { a.status.cmp(&b.status).then(a.path.cmp(&b.path)) } else { a.path.cmp(&b.path) });
        let mut event = None;
        let file_row = |ui: &mut Ui, f: &FileChange, indent: usize, label: &str, event: &mut Option<FileEvent>, later: &mut Vec<Later>| {
            let w = ui.available_width();
            let (rect, resp) = ui.allocate_exact_size(vec2(w, 24.0), Sense::click());
            if rows.active == Some(f.path.as_str()) {
                ui.painter().rect_filled(rect, CornerRadius::ZERO, c.selrow);
            } else if resp.hovered() {
                ui.painter().rect_filled(rect, CornerRadius::ZERO, c.hoverrow);
            }
            let x = rect.left() + 12.0 + indent as f32 * 14.0;
            widgets::status_mark(ui, Rect::from_min_size(pos2(x, rect.center().y - 7.0), Vec2::splat(14.0)), f.status);
            let partial = rows.partially_staged.is_some_and(|paths| paths.contains(f.path.as_str()));
            let mut right = rect.right() - 8.0;
            let mut button_hit = false;
            if let Some((label, kind)) = rows.button
                && (ui.rect_contains_pointer(rect) || rows.active == Some(f.path.as_str()))
            {
                let galley = ui.painter().layout_no_wrap(label.to_owned(), FontId::proportional(11.0), c.fg);
                let bw = galley.size().x + 12.0;
                if right - bw - x >= 46.0 {
                    let br = Rect::from_min_size(pos2(right - bw, rect.center().y - 10.0), vec2(bw, 20.0));
                    let mut child = ui.new_child(egui::UiBuilder::new().max_rect(br));
                    if widgets::button(&mut child, kind, None, label, 20.0, true).clicked() {
                        button_hit = true;
                        *event = Some(FileEvent::Button(f.clone()));
                    }
                    right -= bw + 6.0;
                }
            }
            if partial && right - x > 55.0 {
                let font = FontId::proportional(10.5);
                let label = ui.painter().layout_no_wrap("Partially staged".into(), font, c.fg2);
                let width = label.size().x;
                if right - x - width > 88.0 {
                    let badge = Rect::from_center_size(pos2(right - width / 2.0 - 5.0, rect.center().y), vec2(width + 10.0, 16.0));
                    ui.painter().rect_stroke(badge, 4.0, Stroke::new(1.0, c.fg3), StrokeKind::Inside);
                    ui.painter().galley(badge.center() - label.size() / 2.0, label, c.fg2);
                    right = badge.left() - 6.0;
                } else {
                    let mark = Rect::from_center_size(pos2(right - 6.0, rect.center().y), Vec2::splat(12.0));
                    icons::paint(ui, mark, Icon::CircleDot, 12.0, c.fg2);
                    right -= 17.0;
                }
            }
            let g = widgets::fit(ui, label, FontId::proportional(12.5), c.white(0.85), right - x - 20.0);
            ui.painter().galley(pos2(x + 20.0, rect.center().y - g.size().y / 2.0), g, c.fg);
            let mut tip = match &f.original_path {
                Some(old) => format!("{old} → {}", f.path),
                None => f.path.clone(),
            };
            if partial {
                resp.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Button, true, format!("{} (partially staged)", f.path)));
                tip.push_str("\nPartially staged · This file has staged and unstaged changes.");
            }
            let resp = resp.tip(tip);
            if resp.clicked() && !button_hit {
                *event = Some(FileEvent::Open(f.clone()));
            }
            let f2 = f.clone();
            ctxmenu::attach(&resp, later, || menu(&f2));
        };
        if !tree {
            for f in &sorted {
                file_row(ui, f, 0, &f.path, &mut event, later);
            }
            return event;
        }
        let root = build_tree(&sorted);
        let mut all_dirs = Vec::new();
        fn collect(n: &TreeNode, out: &mut Vec<String>) {
            for d in n.dirs.values() {
                out.push(d.path.clone());
                collect(d, out);
            }
        }
        collect(&root, &mut all_dirs);
        if !all_dirs.is_empty() {
            let any_open = all_dirs.iter().any(|d| !closed.contains(d));
            ui.horizontal(|ui| {
                ui.add_space(12.0);
                let resp = ui.add(egui::Label::new(egui::RichText::new(if any_open { "Collapse All" } else { "Expand All" }).size(11.5).color(c.fg2)).sense(Sense::click()));
                if resp.clicked() {
                    if any_open {
                        closed.extend(all_dirs.iter().cloned());
                    } else {
                        closed.clear();
                    }
                }
            });
        }
        let mut stack: Vec<(&TreeNode, usize)> = vec![(&root, 0)];
        // Depth-first: folders first (by name), then files.
        fn walk<'a>(n: &'a TreeNode<'a>, depth: usize, out: &mut Vec<(Option<&'a TreeNode<'a>>, Option<&'a FileChange>, usize)>, closed: &std::collections::HashSet<String>) {
            for d in n.dirs.values() {
                out.push((Some(d), None, depth));
                if !closed.contains(&d.path) {
                    walk(d, depth + 1, out, closed);
                }
            }
            for f in &n.files {
                out.push((None, Some(f), depth));
            }
        }
        stack.clear();
        let mut flat = Vec::new();
        walk(&root, 0, &mut flat, closed);
        let mut toggle: Option<String> = None;
        for (dir, file, depth) in flat {
            if let Some(d) = dir {
                let w = ui.available_width();
                let (rect, resp) = ui.allocate_exact_size(vec2(w, 24.0), Sense::click());
                if resp.hovered() {
                    ui.painter().rect_filled(rect, CornerRadius::ZERO, c.hoverrow);
                }
                let x = rect.left() + 10.0 + depth as f32 * 14.0;
                let is_closed = closed.contains(&d.path);
                widgets::chevron(ui, Rect::from_min_size(pos2(x, rect.center().y - 6.0), Vec2::splat(12.0)), !is_closed, 12.0, c.fg2);
                icons::paint(ui, Rect::from_min_size(pos2(x + 18.0, rect.center().y - 6.5), Vec2::splat(13.0)), Icon::Folder, 13.0, c.fg2);
                let g = ui.painter().layout_no_wrap(d.name.clone(), FontId::proportional(12.5), c.fg2);
                let gw = g.size().x;
                ui.painter().galley(pos2(x + 37.0, rect.center().y - g.size().y / 2.0), g, c.fg2);
                if is_closed {
                    widgets::counts(ui, ui.painter(), x + 37.0 + gw + 6.0, rect.center().y, d.counts, 11.5);
                }
                if resp.clicked() {
                    toggle = Some(d.path.clone());
                }
            } else if let Some(f) = file {
                let name = f.path.rsplit('/').next().unwrap_or(&f.path).to_owned();
                file_row(ui, f, depth, &name, &mut event, later);
            }
        }
        if let Some(t) = toggle
            && !closed.remove(&t)
        {
            closed.insert(t);
        }
        let _ = id;
        event
    }

    pub(crate) fn right_panel(&self, ui: &mut Ui, tab: u64, r: &mut RepoTab, later: &mut Vec<Later>) {
        let c = p();
        let rect = ui.max_rect();
        ui.painter().rect_filled(rect, CornerRadius::ZERO, c.panel);
        let Some(v) = r.view.as_ref() else { return };
        let (total, ..) = working_changes(&v.data.status);
        let inspecting = matches!(r.ui.selection(), Selection::Commit(_)) || r.ui.multi.len() > 1
            || r.ui.compare_workdir.is_some() || r.ui.history.as_ref().is_some_and(|view| view.sha.is_some())
            || r.ui.diff.as_ref().is_some_and(|diff| matches!(diff.source, DiffSource::Commit(_) | DiffSource::Range(_, _)));
        ui.spacing_mut().item_spacing = Vec2::ZERO;
        if inspecting && total > 0 {
            let w = ui.available_width();
            let (bar, _) = ui.allocate_exact_size(vec2(w, 36.0), Sense::hover());
            ui.painter().rect_filled(bar, CornerRadius::ZERO, ACCENT.gamma_multiply(0.4));
            let text = format!("{total} file change{} in working directory", if total == 1 { "" } else { "s" });
            let bw = 100.0;
            let g = widgets::fit(ui, &text, FontId::proportional(12.0), c.white(1.0), (w - bw - 28.0).max(0.0));
            let x0 = bar.center().x - (g.size().x + 8.0 + bw) / 2.0;
            ui.painter().galley(pos2(x0, bar.center().y - g.size().y / 2.0), g.clone(), c.white(1.0));
            let br = Rect::from_min_size(pos2(x0 + g.size().x + 8.0, bar.center().y - 10.0), vec2(bw, 20.0));
            let resp = ui.interact(br, ui.scope_id().with("view_changes"), Sense::click()).tip(&text);
            resp.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Button, true, "View Changes"));
            ui.painter().rect(br, CornerRadius::same(2), if resp.hovered() { c.white(0.15) } else { egui::Color32::TRANSPARENT }, Stroke::new(1.0, c.white(0.4)), StrokeKind::Inside);
            ui.painter().text(br.center(), Align2::CENTER_CENTER, "View Changes", FontId::proportional(12.0), c.white(1.0));
            if resp.clicked() {
                r.ui.show_working_changes();
            }
        } else if r.ui.can_return_from_working_changes() {
            ui.horizontal(|ui| {
                ui.add_space(8.0);
                if widgets::button(ui, Kind::Default, Some(Icon::ArrowLeft), "Back to History", 24.0, true).clicked() {
                    r.ui.return_from_working_changes();
                }
            });
        }
        let bottom = self.settings.flag("rightPanelBottom", false);
        let tip = self.locale().text(if bottom { "Move to right" } else { "Move to bottom" });
        let button = Rect::from_min_size(pos2(rect.right() - 30.0, ui.cursor().top() + 3.0), Vec2::splat(22.0));
        let response = ui.interact(button, ui.scope_id().with("move_right_panel"), Sense::click());
        response.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Button, true, tip));
        let ink = if response.hovered() { c.white(1.0) } else { c.fg2 };
        ui.painter().rect(button, CornerRadius::same(3), c.white(if response.hovered() { 0.15 } else { 0.05 }), Stroke::new(1.0, c.white(0.4)), StrokeKind::Inside);
        icons::paint(ui, button, if bottom { Icon::ArrowBigRight } else { Icon::ArrowBigDown }, 13.0, ink);
        if response.tip(tip).clicked() {
            later.push(Box::new(move |app| app.settings.set("rightPanelBottom", !bottom)));
        }
        if let Some(from) = r.ui.compare_workdir.clone() {
            return self.compare_panel(ui, tab, r, &from, WORKDIR, later);
        }
        if let Some(comparison) = r.ui.upstream_comparison.clone() {
            let (from, to) = r.ui.comparison_order.clone().map_or((comparison.upstream.1, comparison.local.1), |[from, to]| (from, to));
            return self.compare_panel(ui, tab, r, &from, &to, later);
        }
        if r.ui.multi.len() == 2 {
            let pos = |x: &str| r.index.get(x).copied().unwrap_or(0);
            let mut pair = r.ui.multi.clone();
            pair.sort_by_key(|x| std::cmp::Reverse(pos(x)));
            if r.ui.comparison_order.as_ref().is_some_and(|order| order[0] == pair[1] && order[1] == pair[0]) {
                pair.swap(0, 1);
            }
            return self.compare_panel(ui, tab, r, &pair[0], &pair[1], later);
        }
        if r.ui.multi.len() > 2 {
            // A run of consecutive commits: their combined changes below the actions for the selection.
            if let Some((from, to)) = consecutive_range(r) {
                let full = ui.available_rect_before_wrap();
                let selection_height = 48.0 + 30.0 * r.ui.multi.len() as f32;
                let top_h = selection_height.min((full.height() * 0.4).clamp(150.0, 320.0)).min(full.height());
                let mut top = ui.new_child(egui::UiBuilder::new().max_rect(Rect::from_min_size(full.min, vec2(full.width(), top_h))).layout(egui::Layout::top_down(egui::Align::Min)));
                top.set_clip_rect(Rect::from_min_size(full.min, vec2(full.width(), top_h)));
                self.multi_panel(&mut top, tab, r, true, later);
                let mut bottom = ui.new_child(egui::UiBuilder::new().max_rect(Rect::from_min_max(pos2(full.left(), full.top() + top_h), full.max)).layout(egui::Layout::top_down(egui::Align::Min)));
                return self.compare_panel(&mut bottom, tab, r, &from, &to, later);
            }
            return self.multi_panel(ui, tab, r, false, later);
        }
        match r.ui.selection() {
            Selection::Commit(sha) => self.commit_details(ui, tab, r, &sha, later),
            Selection::Wip => self.work_panel(ui, tab, r, later),
        }
    }

    fn panel_header(ui: &mut Ui, add: impl FnOnce(&mut Ui)) {
        let c = p();
        let w = ui.available_width();
        let (rect, _) = ui.allocate_exact_size(vec2(w, 30.0), Sense::hover());
        ui.painter().line_segment([rect.left_bottom(), rect.right_bottom()], Stroke::new(1.0, c.black(0.2)));
        let content = Rect::from_min_max(pos2(rect.left() + 8.0, rect.top()), pos2((rect.right() - 38.0).max(rect.left() + 8.0), rect.bottom()));
        let mut child = ui.new_child(egui::UiBuilder::new().max_rect(content).layout(egui::Layout::left_to_right(egui::Align::Center)));
        child.spacing_mut().item_spacing.x = 8.0;
        add(&mut child);
    }

    fn ai_button(ui: &mut Ui, tip: &str) -> egui::Response {
        let c = p();
        let (rect, resp) = ui.allocate_exact_size(vec2(26.0, 24.0), Sense::click());
        ui.painter().rect(rect, CornerRadius::same(3), AI.gamma_multiply(if resp.hovered() { 0.25 } else { 0.15 }), Stroke::new(1.0, AI.gamma_multiply(0.8)), StrokeKind::Inside);
        icons::paint(ui, rect, Icon::Sparkles, 13.0, c.white(0.8));
        resp.tip(tip)
    }

    fn recompose_button(ui: &mut Ui, tab: u64, base: String, count: usize, later: &mut Vec<Later>) {
        let button = Self::ai_button(ui, "Recompose with AI");
        button.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Button, true, "Recompose with AI"));
        if button.clicked() {
            later.push(Box::new(move |app| app.recompose_commits(tab, base, count)));
        }
    }

    /// Path / Tree switch and the sort button.
    fn view_switch(&self, ui: &mut Ui, later: &mut Vec<Later>) {
        let c = p();
        let w = ui.available_width();
        let (rect, _) = ui.allocate_exact_size(vec2(w, 38.0), Sense::hover());
        let by_status = self.settings.string("fileSort", "path") == "status";
        let sort = Rect::from_min_size(pos2(rect.left() + 8.0, rect.center().y - 8.0), Vec2::splat(16.0));
        let resp = ui.interact(sort, ui.scope_id().with("sort"), Sense::click());
        icons::paint(ui, sort, Icon::ArrowDownAZ, 16.0, if resp.hovered() { c.white(1.0) } else { c.white(0.75) });
        if resp.tip(if by_status { "Sorted by status (click to sort by path)" } else { "Sorted by path (click to sort by status)" }).clicked() {
            later.push(Box::new(move |app| app.settings.set("fileSort", if by_status { "path" } else { "status" })));
        }
        let tree = self.settings.string("fileView", "tree") == "tree";
        let sw = Rect::from_center_size(rect.center(), vec2(150.0, 24.0));
        ui.painter().rect_stroke(sw, CornerRadius::same(3), Stroke::new(1.0, c.white(0.1)), StrokeKind::Inside);
        for (i, (id, icon, label)) in [("path", Icon::List, "Path"), ("tree", Icon::FolderTree, "Tree")].into_iter().enumerate() {
            let pr = Rect::from_min_size(pos2(sw.left() + i as f32 * 75.0, sw.top()), vec2(75.0, 24.0));
            let on = (id == "tree") == tree;
            let resp = ui.interact(pr, ui.scope_id().with(("fileview", id)), Sense::click());
            ui.painter().rect_filled(pr.shrink(1.0), CornerRadius::ZERO, if on { c.white(0.15) } else { c.white(0.05) });
            let ink = if on || resp.hovered() { c.white(1.0) } else { c.fg2 };
            icons::paint(ui, Rect::from_min_size(pos2(pr.left() + 12.0, pr.center().y - 7.0), Vec2::splat(14.0)), icon, 14.0, ink);
            ui.painter().text(pos2(pr.left() + 32.0, pr.center().y), Align2::LEFT_CENTER, label, FontId::proportional(13.0), ink);
            if resp.clicked() {
                later.push(Box::new(move |app| app.settings.set("fileView", id)));
            }
        }
    }

    pub(super) fn confirm_discard_all(&mut self, tab: u64) {
        let Some(view) = self.repo(tab).and_then(|r| r.view.as_ref()) else { return };
        let status = &view.data.status;
        if status.conflicted {
            self.toast(false, "Resolve the conflicts or abort the operation before discarding changes.");
        } else if !status.staged.is_empty() || !status.unstaged.is_empty() {
            let head = if matches!(view.data.head_sha.len(), 40 | 64) { view.data.head_sha.clone() } else { String::new() };
            let branch = view.data.head_branch.as_ref().map_or_else(String::new, |name| format!("refs/heads/{name}"));
            let summary = discard_summary(status);
            let action = Action::DiscardReviewed { head, branch, status: status.clone() };
            #[cfg(windows)]
            {
                let path = view.path.clone();
                let dialog = super::dialogs::Dialog::new("Review discard", super::dialogs::Body::Text("Checking whether changed files are in use…".into()));
                let token = dialog.token;
                self.dialog = Some(dialog);
                let engine = self.engine.clone();
                self.spawn(move || {
                    let result = engine.review_discard_locks(std::path::Path::new(&path));
                    super::Msg::Apply(Box::new(move |app| {
                        if !app.dialog.as_ref().is_some_and(|dialog| dialog.token == token) { return }
                        app.dialog = None;
                        if !app.repo(tab).is_some_and(|repo| repo.path == path) { return }
                        match result {
                            Ok(()) => app.confirm_act(tab, "Discard all changes?", &summary, "Discard All", action),
                            Err(message) => {
                                app.dialog = Some(super::dialogs::Dialog::confirm_with(
                                    "Cannot preview discard", &message, "Check Again", false,
                                    move |app, _| app.confirm_discard_all(tab),
                                ).cancel_label("Close"));
                            }
                        }
                    }))
                });
            }
            #[cfg(not(windows))]
            self.confirm_act(tab, "Discard all changes?", &summary, "Discard All", action);
        }
    }

    fn work_panel(&self, ui: &mut Ui, tab: u64, r: &mut RepoTab, later: &mut Vec<Later>) {
        let c = p();
        let v = r.view.as_ref().expect("view");
        let path = v.path.clone();
        let mut draft = self.draft(&path);
        let mut draft_changed = false;
        let status = &v.data.status;
        let conflicted: Vec<&FileChange> = status.unstaged.iter().filter(|f| f.status == 'U').collect();
        let mut unstaged: Vec<FileChange> = status.unstaged.iter().filter(|f| f.status != 'U').cloned().collect();
        let mut staged = status.staged.clone();
        let (unstaged_count, staged_count) = (unstaged.len(), staged.len());
        let staged_paths: BTreeSet<_> = status.staged.iter().map(|file| file.path.as_str()).collect();
        let partially_staged: BTreeSet<_> = status.unstaged.iter().filter(|file| file.status != 'U')
            .map(|file| file.path.as_str()).filter(|path| staged_paths.contains(path)).collect();
        let (total, ..) = working_changes(status);
        let merging = v.data.state_note.as_deref() == Some("merging");
        let recovery = r.stash_recovery.as_ref().filter(|recovery| recovery.head == v.data.head_sha && v.data.state_note.is_none());
        let (cur, inc) = match recovery.map(|recovery| recovery.kind) {
            Some(StashRecoveryKind::Pull) => ("Pulled branch".into(), "Stashed local changes".into()),
            Some(_) => ("Current changes".into(), "Stashed changes".into()),
            None => v.data.conflict_labels.clone().unwrap_or_else(|| (v.data.head_branch.clone().unwrap_or_else(|| "HEAD".into()), "incoming".into())),
        };
        let branch = v.data.head_branch.clone().unwrap_or_else(|| v.data.head_sha.chars().take(6).collect());
        let wu = &mut r.work;
        // Prefill: the merge message, or the commit template.
        if merging {
            // Git owns the generated message. Only user edits become a stored draft.
            draft.prefill_merge(v.data.merge_msg.as_deref());
        }
        if !wu.template_applied && self.settings.flag("useCommitTemplate", true) && !merging && !draft.amend && draft.summary.is_empty() && draft.description.is_empty() {
            wu.template_applied = true;
            let (ts, td) = (self.settings.string("templateSummary", ""), self.settings.string("templateDescription", ""));
            if !ts.is_empty() || !td.is_empty() {
                draft.summary = ts;
                draft.description = td;
                draft_changed = true;
            } else if let Ok(Some((s, d))) = gitcraft_core::extras::commit_template(std::path::Path::new(&path)) {
                draft.summary = s;
                draft.description = d;
                draft_changed = true;
            }
        }
        Self::panel_header(ui, |ui| {
            let (rect, resp) = ui.allocate_exact_size(vec2(22.0, 20.0), if total > 0 { Sense::click() } else { Sense::hover() });
            let fade = if total == 0 { 0.3 } else { 1.0 };
            ui.painter().rect(rect, CornerRadius::same(3), if resp.hovered() { BAD.gamma_multiply(0.15) } else { egui::Color32::TRANSPARENT }, Stroke::new(1.0, BAD.gamma_multiply(fade)), StrokeKind::Inside);
            icons::paint(ui, rect, Icon::Trash2, 12.0, REMOVED.gamma_multiply(fade));
            if resp.tip("Discard all changes").clicked() {
                later.push(Box::new(move |app| app.confirm_discard_all(tab)));
            }
            let right_w = 26.0;
            let mid = ui.available_width() - right_w - 8.0;
            let text = format!("{total} file change{} on", if total == 1 { "" } else { "s" });
            let g = ui.painter().layout_no_wrap(text, FontId::proportional(13.0), c.white(0.9));
            let bg = widgets::fit(ui, &branch, FontId::proportional(13.0), c.white(1.0), (mid - g.size().x - 30.0).max(30.0));
            let (area, _) = ui.allocate_exact_size(vec2(mid, 24.0), Sense::hover());
            let all = g.size().x + 6.0 + bg.size().x + 12.0;
            let x0 = area.center().x - all / 2.0;
            ui.painter().galley(pos2(x0, area.center().y - g.size().y / 2.0), g.clone(), c.white(0.9));
            let pill = Rect::from_min_size(pos2(x0 + g.size().x + 6.0, area.center().y - 10.0), vec2(bg.size().x + 12.0, 20.0));
            ui.painter().rect_filled(pill, CornerRadius::same(3), widgets::mix(SELECTED_BRANCH, 0.45));
            ui.painter().galley(pos2(pill.left() + 6.0, pill.center().y - bg.size().y / 2.0), bg, c.white(1.0));
            if Self::ai_button(ui, "Compose commits with AI").clicked() {
                later.push(Box::new(move |app| app.compose_commits(tab)));
            }
        });
        self.view_switch(ui, later);
        // The lists, above the commit box.
        let options_extra = if wu.tab == WorkTab::Commit && wu.options_open { 110.0 } else { 0.0 };
        let line_h = ui.fonts_mut(|f| f.row_height(&FontId::proportional(13.5))) + ui.spacing().extra_text_line_spacing;
        let min_h = min_form_height(wu.tab, wu.options_open, line_h);
        let base_min = (min_h - options_extra).max(WORK_FORM_MIN);
        let base_h = (self.settings.num(WORK_FORM_HEIGHT, WORK_FORM_DEFAULT as f64) as f32).clamp(base_min, WORK_FORM_MAX);
        let box_h = base_h + options_extra;
        let default_h = WORK_FORM_DEFAULT + options_extra;
        const FILE_SECTION_HEIGHT: f32 = 30.0;
        let form_min = 50.0 + bottom_fixed_height(wu.tab, wu.options_open);
        let lists_h = work_list_height(ui.available_height(), box_h, form_min);
        let mut events: Vec<(bool, FileEvent)> = Vec::new();
        let active_unstaged = r.ui.diff.as_ref().filter(|d| d.source == DiffSource::Unstaged).map(|d| d.file.clone());
        let active_staged = r.ui.diff.as_ref().filter(|d| d.source == DiffSource::Staged).map(|d| d.file.clone());
        egui::ScrollArea::vertical().id_salt(("work_lists", tab)).max_height(lists_h).min_scrolled_height(lists_h).auto_shrink([false, false]).show(ui, |ui| {
            ui.spacing_mut().item_spacing = Vec2::ZERO;
            let recovery = r.stash_recovery.as_ref().filter(|recovery| recovery.head == v.data.head_sha && v.data.state_note.is_none());
            let showing_recovery = recovery.is_some_and(|recovery| conflicted.iter().all(|file| recovery.paths.contains(&file.path)));
            if recovery.is_some_and(|recovery| stash_recovery_panel(ui, recovery, v, &mut r.ui)) {
                r.stash_recovery = None;
            }
            if !conflicted.is_empty() || v.data.state_note.is_some() {
                egui::Frame::new().fill(BAD.gamma_multiply(0.1)).stroke(Stroke::new(1.0, BAD.gamma_multiply(0.5))).corner_radius(CornerRadius::same(3)).outer_margin(egui::Margin { left: 8, right: 8, top: 4, bottom: 8 }).show(ui, |ui| {
                    ui.spacing_mut().item_spacing = Vec2::ZERO;
                    if !showing_recovery {
                        egui::Frame::new().inner_margin(egui::Margin::symmetric(8, 6)).show(ui, |ui| {
                            let title = match v.data.state_note.as_deref() {
                                Some("rebasing") => format!("Rebasing {inc} onto {cur}"),
                                _ if merging => format!("Merging {inc} into {cur}"),
                                Some(n) => format!("{n} in progress"),
                                None => "Conflicts in progress".into(),
                            };
                            ui.label(egui::RichText::new(title).size(12.0).color(c.white(0.9)));
                            if !conflicted.is_empty() {
                                let t = if conflicted.len() == 1 { "A file conflict was found".to_owned() } else { format!("{} file conflicts were found", conflicted.len()) };
                                ui.label(egui::RichText::new(t).size(11.5).color(REMOVED));
                            }
                        });
                    }
                    if !conflicted.is_empty() {
                        ui.horizontal(|ui| {
                            ui.add_space(8.0);
                            ui.label(egui::RichText::new(format!("Conflicted Files ({})", conflicted.len())).size(12.5).color(c.white(0.9)));
                            ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                                ui.add_space(8.0);
                                if widgets::button(ui, Kind::Default, None, "Mark All Resolved", 20.0, true).clicked() {
                                    let paths: Vec<String> = conflicted.iter().map(|f| f.path.clone()).collect();
                                    later.push(Box::new(move |app| app.act(tab, Action::MarkResolved { paths })));
                                }
                            });
                        });
                        ui.add_space(4.0);
                        for f in &conflicted {
                            let w = ui.available_width();
                            let (rect, resp) = ui.allocate_exact_size(vec2(w, 24.0), Sense::click());
                            if r.ui.conflict.as_deref() == Some(f.path.as_str()) {
                                ui.painter().rect_filled(rect, CornerRadius::ZERO, c.selrow);
                            } else if resp.hovered() {
                                ui.painter().rect_filled(rect, CornerRadius::ZERO, c.hoverrow);
                            }
                            widgets::status_mark(ui, Rect::from_min_size(pos2(rect.left() + 8.0, rect.center().y - 7.0), Vec2::splat(14.0)), 'U');
                            let mut right = rect.right() - 8.0;
                            let mut hit = false;
                            if ui.rect_contains_pointer(rect) {
                                for (label, side) in [("Incoming", "theirs"), ("Current", "ours")] {
                                    let bw = 62.0;
                                    let br = Rect::from_min_size(pos2(right - bw, rect.center().y - 10.0), vec2(bw, 20.0));
                                    let mut child = ui.new_child(egui::UiBuilder::new().max_rect(br));
                                    let tip = if side == "ours" { format!("Take current ({cur})") } else { format!("Take incoming ({inc})") };
                                    if widgets::button(&mut child, Kind::Default, None, label, 20.0, true).tip(tip).clicked() {
                                        hit = true;
                                        let path = f.path.clone();
                                        later.push(Box::new(move |app| app.act(tab, Action::TakeSide { paths: vec![path], side: side.into() })));
                                    }
                                    right -= bw + 4.0;
                                }
                            }
                            let g = widgets::fit(ui, &f.path, FontId::proportional(12.5), c.white(0.85), right - rect.left() - 34.0);
                            ui.painter().galley(pos2(rect.left() + 28.0, rect.center().y - g.size().y / 2.0), g, c.fg);
                            let resp = resp.tip("Open in the merge tool");
                            if resp.clicked() && !hit {
                                r.ui.conflict = Some(f.path.clone());
                                r.ui.diff = None;
                            }
                            let (fp, cur2, inc2) = (f.path.clone(), cur.clone(), inc.clone());
                            ctxmenu::attach(&resp, later, || {
                                let (a, b, d, e) = (fp.clone(), fp.clone(), fp.clone(), fp.clone());
                                vec![
                                    ctxmenu::item("Open in the merge tool", move |app| {
                                        if let Some(r) = app.repo_mut(tab) {
                                            r.ui.conflict = Some(a);
                                            r.ui.diff = None;
                                        }
                                    }),
                                    ctxmenu::item(format!("Take current ({cur2})"), ctxmenu::act(tab, Action::TakeSide { paths: vec![b], side: "ours".into() })),
                                    ctxmenu::item(format!("Take incoming ({inc2})"), ctxmenu::act(tab, Action::TakeSide { paths: vec![d], side: "theirs".into() })),
                                    ctxmenu::Entry::Separator,
                                    ctxmenu::item("Mark resolved", ctxmenu::act(tab, Action::MarkResolved { paths: vec![e] })),
                                ]
                            });
                        }
                        ui.add_space(4.0);
                    }
                });
            }
            if total > 1 || !wu.file_filter.is_empty() {
                egui::Frame::new().inner_margin(egui::Margin::symmetric(8, 5)).show(ui, |ui| {
                    ui.horizontal(|ui| {
                        ui.add(egui::TextEdit::singleline(&mut wu.file_filter).hint_text("Filter changed files").desired_width((ui.available_width() - 52.0).max(30.0)));
                        if !wu.file_filter.is_empty() && widgets::link(ui, "Clear", 12.0).clicked() {
                            wu.file_filter.clear();
                        }
                    });
                });
            }
            let search = wu.file_filter.trim().to_lowercase();
            let filtered = !search.is_empty();
            if filtered {
                unstaged.retain(|f| file_matches(f, &search));
                staged.retain(|f| file_matches(f, &search));
            }
            let title = |label: &str, shown, count| if filtered { format!("{label} ({shown} of {count})") } else { format!("{label} ({count})") };
            let compact = ui.available_width() < 290.0;
            let resp = widgets::section_head(ui, !wu.unstaged_closed, FILE_SECTION_HEIGHT, &title("Unstaged Files", unstaged.len(), unstaged_count), |ui| {
                let tip = if filtered { "Stage all changes, including files hidden by the filter".into() } else { format!("{}+Shift+S", super::menu::MOD) };
                if unstaged_count > 0 && widgets::small(ui, Kind::Success, if compact { "Stage All" } else { "Stage All Changes" }).tip(tip).clicked() {
                    later.push(Box::new(move |app| app.act_quiet(tab, Action::StageAll, true)));
                }
            });
            if resp.clicked() {
                wu.unstaged_closed = !wu.unstaged_closed;
            }
            if !wu.unstaged_closed {
                if unstaged.is_empty() {
                    ui.horizontal(|ui| {
                        ui.add_space(12.0);
                        ui.label(egui::RichText::new(if filtered && unstaged_count > 0 { "No unstaged files match the filter" } else if total == 0 { "Working directory clean" } else { "No unstaged changes" }).size(12.0).color(c.fg3));
                    });
                    ui.add_space(8.0);
                }
                let menu = |f: &FileChange| self.file_menu(tab, v, &f.path, false, false, None, None);
                if let Some(e) = self.file_list(ui, ui.scope_id().with("unstaged"), FileRows { files: &unstaged, active: active_unstaged.as_deref(), button: Some(("Stage File", Kind::Success)), partially_staged: Some(&partially_staged) }, &mut wu.closed, &menu, later) {
                    events.push((false, e));
                }
            }
            let resp = widgets::section_head(ui, !wu.staged_closed, FILE_SECTION_HEIGHT, &title("Staged Files", staged.len(), staged_count), |ui| {
                let tip = if filtered { "Unstage all changes, including files hidden by the filter".into() } else { format!("{}+Shift+U", super::menu::MOD) };
                if staged_count > 0 && widgets::small(ui, Kind::Danger, if compact { "Unstage All" } else { "Unstage All Changes" }).tip(tip).clicked() {
                    later.push(Box::new(move |app| app.act_quiet(tab, Action::UnstageAll, true)));
                }
            });
            if resp.clicked() {
                wu.staged_closed = !wu.staged_closed;
            }
            if !wu.staged_closed && !staged.is_empty() {
                let menu = |f: &FileChange| self.file_menu(tab, v, &f.path, true, false, None, None);
                if let Some(e) = self.file_list(ui, ui.scope_id().with("staged"), FileRows { files: &staged, active: active_staged.as_deref(), button: Some(("Unstage File", Kind::Danger)), partially_staged: Some(&partially_staged) }, &mut wu.closed, &menu, later) {
                    events.push((true, e));
                }
            } else if !wu.staged_closed && filtered && staged_count > 0 {
                ui.horizontal(|ui| {
                    ui.add_space(12.0);
                    ui.label(egui::RichText::new("No staged files match the filter").size(12.0).color(c.fg3));
                });
            }
        });
        for (is_staged, e) in events {
            match e {
                FileEvent::Open(f) => {
                    // The picked file shows in the centre, in place of an open conflict.
                    r.ui.conflict = None;
                    r.ui.diff = Some(DiffTarget { source: if is_staged { DiffSource::Staged } else { DiffSource::Unstaged }, untracked: f.status == '?', file: f.path, parent: None });
                }
                FileEvent::Button(f) => {
                    let action = if is_staged { Action::Unstage { paths: vec![f.path] } } else { Action::Stage { paths: vec![f.path] } };
                    later.push(Box::new(move |app| app.act_quiet(tab, action, true)));
                }
            }
        }
        // Grip, then the Commit / Stash / Patch tabs.
        let form_top = ui.cursor().top();
        let form_h = ui.available_height().min((ui.clip_rect().bottom() - form_top).max(0.0));
        let grip_w = ui.available_width();
        let (grip, _) = ui.allocate_exact_size(vec2(grip_w, 20.0), Sense::hover());
        let response = ui.interact(grip, egui::Id::NULL.with(("work_form_split", tab)), Sense::drag());
        let lit = response.hovered() || response.dragged();
        let bar = Rect::from_center_size(grip.center(), vec2(100.0, 4.0));
        ui.painter().rect_filled(bar, CornerRadius::same(2), if lit { ACCENT } else { c.white(0.1) });
        if lit {
            ui.ctx().set_cursor_icon(egui::CursorIcon::ResizeVertical);
        }
        if let Some(height) = super::screen::dragged_details_size(&response, box_h, false) {
            let base = clamped_base_height(height, min_h, options_extra);
            later.push(Box::new(move |app| app.settings.set(WORK_FORM_HEIGHT, base.round())));
        }
        let push = self.settings.flag("pushAfterCommit", false);
        let mut commit_now: Option<bool> = None;
        // The tabs and the bottom controls stay visible; only the form between them scrolls.
        let w = ui.available_width();
        let (tabs, _) = ui.allocate_exact_size(vec2(w, 30.0), Sense::hover());
        ui.painter().line_segment([tabs.left_bottom(), tabs.right_bottom()], Stroke::new(1.0, c.white(0.1)));
        let mut tx = tabs.left() + 8.0;
        for (t, icon, label) in [(WorkTab::Commit, Icon::GitCommitHorizontal, "Commit"), (WorkTab::Stash, Icon::Download, "Stash"), (WorkTab::Patch, Icon::FileDown, "Patch")] {
            let on = wu.tab == t;
            let show_label = on || t == WorkTab::Commit;
            let g = ui.painter().layout_no_wrap(label.to_owned(), FontId::proportional(14.0), c.white(1.0));
            let tw = 20.0 + 15.0 + if show_label { 6.0 + g.size().x } else { 0.0 };
            let tr = Rect::from_min_size(pos2(tx, tabs.top()), vec2(tw, 30.0));
            let resp = ui.interact(tr, ui.scope_id().with(("worktab", label)), Sense::click());
            if on {
                ui.painter().rect(tr, CornerRadius { nw: 3, ne: 3, sw: 0, se: 0 }, c.field, Stroke::new(1.0, c.white(0.1)), StrokeKind::Inside);
                ui.painter().line_segment([tr.left_bottom() + vec2(1.0, 0.0), tr.right_bottom() - vec2(1.0, 0.0)], Stroke::new(1.0, c.field));
            }
            let ink = if on || resp.hovered() { c.white(1.0) } else { c.white(0.7) };
            icons::paint(ui, Rect::from_min_size(pos2(tr.left() + 10.0, tr.center().y - 7.5), Vec2::splat(15.0)), icon, 15.0, ink);
            if show_label {
                ui.painter().text(pos2(tr.left() + 31.0, tr.center().y), Align2::LEFT_CENTER, label, FontId::proportional(14.0), ink);
            }
            if resp.tip(label).clicked() {
                wu.tab = t;
            }
            tx += tw + 2.0;
        }
        // The bottom controls keep their place; their height is known from the last frame.
        let bottom_id = egui::Id::NULL.with(("work_bottom_h", tab, work_tab_id(wu.tab), wu.tab == WorkTab::Commit && wu.options_open));
        let bottom_estimate = if wu.tab == WorkTab::Commit && wu.options_open {
            220.0
        } else {
            bottom_fixed_height(wu.tab, wu.options_open)
        };
        let bottom_h = ui.data(|d| d.get_temp::<f32>(bottom_id)).unwrap_or(bottom_estimate).min((form_h - 50.0).max(0.0));
        let middle_h = (form_h - 20.0 - 30.0 - bottom_h).max(0.0);
        work_form_scroll(tab, middle_h).show(ui, |ui| {
            egui::Frame::new().inner_margin(egui::Margin { left: 8, right: 8, top: 10, bottom: 0 }).show(ui, |ui| {
                ui.spacing_mut().item_spacing = vec2(8.0, 8.0);
                match wu.tab {
                    WorkTab::Commit => {
                        let mut amend = draft.amend;
                        if widgets::checkbox(ui, &mut amend, "Amend previous commit", 13.5).clicked() {
                            if amend {
                                let (s, d) = gitcraft_core::git::last_commit_message(std::path::Path::new(&path));
                                draft = Draft { summary: s, description: d, amend: true };
                            } else {
                                draft = Draft::default();
                            }
                            draft_changed = true;
                        }
                        let left = m_counter() as i64 - draft.summary.chars().count() as i64;
                        // The box takes the accent colour while either field has the focus.
                        let (summary_id, description_id) = (egui::Id::NULL.with(("summary", tab)), egui::Id::NULL.with(("description", tab)));
                        let focused = ui.memory(|m| m.has_focus(summary_id) || m.has_focus(description_id));
                        let language = self.settings.flag("spellcheck", true).then(|| {
                            if self.settings.string("language", "en") == "es" {
                                spelling::Language::Spanish
                            } else {
                                spelling::Language::English
                            }
                        });
                        let border = if focused { ACCENT.gamma_multiply(0.7) } else { c.white(0.1) };
                        egui::Frame::new().fill(c.field).stroke(Stroke::new(1.0, border)).corner_radius(CornerRadius::same(3)).show(ui, |ui| {
                            ui.spacing_mut().item_spacing = Vec2::ZERO;
                            ui.horizontal(|ui| {
                                ui.add_space(10.0);
                                let w = ui.available_width() - 26.0 - 6.0 - 40.0;
                                let sresp = spelling::edit(ui, &mut draft.summary, summary_id, spelling::Field::Summary(w), language, &mut wu.summary_spelling);
                                if sresp.changed() {
                                    draft_changed = true;
                                }
                                if sresp.has_focus() && ui.input(|i| i.key_pressed(egui::Key::Enter) && i.modifiers.command) {
                                    commit_now = Some(ui.input(|i| i.modifiers.shift));
                                }
                                ui.add_sized([40.0, 30.0], egui::Label::new(egui::RichText::new(left.to_string()).size(14.0).color(if left < 0 { REMOVED } else { c.white(0.6) })));
                                let ai = Self::ai_button(ui, "Generate a commit message with AI");
                                if ai.clicked() {
                                    later.push(Box::new(move |app| app.ai_commit_message(tab)));
                                }
                                ai.context_menu(|ui| {
                                    if ui.button("Review AI Context…").clicked() {
                                        later.push(Box::new(move |app| app.preview_commit_ai_context(tab)));
                                        ui.close();
                                    }
                                });
                            });
                            let rows = description_rows(form_h, default_h, line_h);
                            let dresp = spelling::edit(ui, &mut draft.description, description_id, spelling::Field::Description(rows), language, &mut wu.description_spelling);
                            if dresp.changed() {
                                draft_changed = true;
                            }
                            if dresp.has_focus() && ui.input(|i| i.key_pressed(egui::Key::Enter) && i.modifiers.command) {
                                commit_now = Some(ui.input(|i| i.modifiers.shift));
                            }
                        });
                        if let Some(error) = wu.commit_ai_error.as_ref() {
                            ui.add(egui::Label::new(egui::RichText::new(format!("Could not generate a commit message. {error}")).size(12.5).color(REMOVED)).wrap());
                            let mut dismiss = false;
                            ui.horizontal_wrapped(|ui| {
                                if widgets::button(ui, Kind::Default, Some(Icon::Copy), "Copy error", 22.0, true).clicked() {
                                    ui.ctx().copy_text(error.clone());
                                }
                                if error.contains("Preferences > AI")
                                    && widgets::button(ui, Kind::Default, None, "AI Settings", 22.0, true).clicked()
                                {
                                    later.push(Box::new(|app| app.open_prefs(Some("ai"))));
                                }
                                dismiss = widgets::button(ui, Kind::Default, None, "Dismiss", 22.0, true).clicked();
                            });
                            if dismiss {
                                wu.commit_ai_error = None;
                            }
                        }
                    }
                    WorkTab::Patch => {
                        egui::Frame::new().fill(c.field).stroke(Stroke::new(1.0, c.white(0.1))).corner_radius(CornerRadius::same(3)).inner_margin(egui::Margin::symmetric(10, 8)).show(ui, |ui| {
                            ui.set_width(ui.available_width());
                            ui.set_min_height(ui.available_height());
                            ui.add(egui::Label::new(egui::RichText::new("Share your uncommitted changes as a .patch file, without pushing a branch. Untracked files must be staged first. Anyone can apply it with GitCraft or git apply.").size(12.5).color(c.fg2)).wrap());
                            ui.add_space(6.0);
                            if widgets::link(ui, "Apply a patch file…", 12.5).clicked() {
                                later.push(Box::new(move |app| app.apply_patch(tab)));
                            }
                        });
                    }
                    WorkTab::Stash => {
                        egui::Frame::new().fill(c.field).stroke(Stroke::new(1.0, c.white(0.1))).corner_radius(CornerRadius::same(3)).show(ui, |ui| {
                            ui.spacing_mut().item_spacing = Vec2::ZERO;
                            ui.set_min_height(ui.available_height());
                            ui.horizontal(|ui| {
                                ui.add_space(10.0);
                                let w = ui.available_width() - 26.0 - 8.0;
                                ui.add_sized([w, 34.0], egui::TextEdit::singleline(&mut wu.stash_message).frame(egui::Frame::NONE).font(FontId::proportional(15.0)).hint_text(egui::RichText::new("Stash title").color(c.white(0.7))).align(Align2::LEFT_CENTER));
                                if Self::ai_button(ui, "Name the stash with AI").clicked() {
                                    later.push(Box::new(move |app| app.ai_stash_title(tab)));
                                }
                            });
                            ui.add_space(8.0);
                        });
                    }
                }
            });
        });
        // The options and the big green button keep their place at the bottom of the form.
        let bottom = egui::Frame::new().inner_margin(egui::Margin { left: 8, right: 8, top: 8, bottom: 8 }).show(ui, |ui| {
            ui.spacing_mut().item_spacing = vec2(8.0, 8.0);
            if wu.tab == WorkTab::Commit {
                ui.horizontal(|ui| {
                    let (cr, cresp) = ui.allocate_exact_size(vec2(14.0, 20.0), Sense::click());
                    widgets::chevron(ui, cr, wu.options_open, 14.0, c.white(0.7));
                    let resp = ui.add(egui::Label::new(egui::RichText::new("Commit options").size(13.5).color(c.white(0.7))).sense(Sense::click()));
                    if resp.clicked() || cresp.clicked() {
                        wu.options_open = !wu.options_open;
                        wu.commit_identity = None;
                    }
                    ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                        if widgets::button(ui, Kind::Ai, Some(Icon::Sparkles), "Compose with AI", 24.0, true).tip("Split your changes into focused commits with AI").clicked() {
                            later.push(Box::new(move |app| app.compose_commits(tab)));
                        }
                        if Self::ai_button(ui, "Explain the working changes with AI").clicked() {
                            later.push(Box::new(move |app| app.explain_working(tab)));
                        }
                    });
                });
                if wu.options_open {
                    if wu.commit_identity.is_none() && self.prefs.is_none() {
                        later.push(Box::new(move |app| app.want_commit_identity(tab)));
                    }
                    let options_h = (form_h - 50.0 - bottom_fixed_height(WorkTab::Commit, true)).max(0.0);
                    let mut rows = |ui: &mut Ui| {
                        if let Some((_, Loaded::Ready(identity))) = &wu.commit_identity {
                            let author = if draft.amend { &identity.previous_author } else { &identity.author };
                            let author = author.as_deref().unwrap_or("Unavailable");
                            let signing = if identity.sign_commits {
                                let key = if identity.signing_key.is_empty() { "Git default key" } else { &identity.signing_key };
                                format!("{} · {key}", identity.signing_format.to_ascii_uppercase())
                            } else {
                                "Off".into()
                            };
                            ui.horizontal(|ui| {
                                ui.add_space(20.0);
                                ui.add(egui::Label::new(egui::RichText::new(format!("Author · {author}")).size(12.0).color(c.fg2)).truncate())
                                    .tip(if draft.amend { format!("This amend keeps {author} as the author.") } else { author.to_owned() });
                            });
                            ui.horizontal(|ui| {
                                ui.add_space(20.0);
                                ui.add(egui::Label::new(egui::RichText::new(format!("Signing · {signing}")).size(12.0).color(c.fg2)).truncate())
                                    .tip(format!("Effective Git signing configuration for this worktree\n{signing}"));
                            });
                        } else {
                            ui.horizontal(|ui| {
                                ui.add_space(20.0);
                                ui.label(egui::RichText::new("Reading Git identity…").size(12.0).color(c.fg3));
                            });
                        }
                        ui.horizontal(|ui| {
                            ui.add_space(20.0);
                            let mut push = push;
                            if widgets::checkbox(ui, &mut push, "Push after committing", 12.5).clicked() {
                                later.push(Box::new(move |app| app.settings.set("pushAfterCommit", push)));
                            }
                        });
                        ui.horizontal(|ui| {
                            ui.add_space(20.0);
                            ui.label(egui::RichText::new("Co-authors:").size(12.5).color(c.white(0.8)));
                            let w = ui.available_width();
                            widgets::field(ui, &mut wu.coauthors, "Name <email>, …", w, 22.0, 12.0).tip("Adds a Co-authored-by line for each person (separate several with commas)");
                        });
                        ui.horizontal(|ui| {
                            ui.add_space(20.0);
                            let mut skip = wu.skip_hooks.unwrap_or_else(|| self.settings.flag("skipHooks", false));
                            if widgets::checkbox(ui, &mut skip, "Skip Git hooks", 12.5).clicked() {
                                wu.skip_hooks = Some(skip);
                            }
                        });
                        ui.horizontal(|ui| {
                            ui.add_space(20.0);
                            widgets::checkbox(ui, &mut wu.sign_off, "Sign off (DCO)", 12.5).tip("Add a Signed-off-by trailer using your Git identity");
                        });
                    };
                    if options_h > 0.0 {
                        egui::ScrollArea::vertical().id_salt(("work_options", tab)).max_height(options_h).auto_shrink([false, true]).show(ui, |ui| rows(ui));
                    }
                }
                let caption = if draft.amend && staged_count == 0 {
                    "Amend message only".to_owned()
                } else {
                    format!("{staged_count} staged · {unstaged_count} unstaged stay")
                };
                ui.add(egui::Label::new(egui::RichText::new(caption).size(11.5).color(c.fg3)).truncate())
                    .tip("Commit includes the staged changes. Unstaged edits and untracked files stay in the working folder.");
            }
            if wu.tab == WorkTab::Stash {
                ui.horizontal(|ui| {
                    ui.label(egui::RichText::new("Scope").size(11.5).color(c.fg3));
                    let current = wu.stash_scope;
                    egui::ComboBox::from_id_salt(("stash_scope", tab)).selected_text(current.label()).width(164.0)
                        .show_ui(ui, |ui| {
                            for scope in StashScope::CHOICES {
                                ui.selectable_value(&mut wu.stash_scope, scope, scope.label()).tip(scope.hint());
                            }
                        }).response.tip(current.hint());
                });
            }
            let tracked_count = || status.staged.iter().chain(status.unstaged.iter().filter(|file| file.status != '?'))
                .map(|file| &file.path).collect::<BTreeSet<_>>().len();
            let (label, enabled) = match wu.tab {
                _ if r.running.is_some() => ("Waiting for Git".to_owned(), false),
                WorkTab::Patch if tracked_count() == 0 => ("No Tracked Changes for a Patch".to_owned(), false),
                WorkTab::Patch => ("Save Patch".to_owned(), true),
                WorkTab::Stash => {
                    let count = match wu.stash_scope {
                        StashScope::All | StashScope::KeepStaged => total,
                        StashScope::Tracked => tracked_count(),
                        StashScope::Untracked => status.unstaged.iter().filter(|file| file.status == '?').count(),
                    };
                    if count == 0 {
                        ("No Changes in This Scope".to_owned(), false)
                    } else {
                        (format!("Stash Changes to {count} File{}", if count == 1 { "" } else { "s" }), true)
                    }
                }
                _ if !conflicted.is_empty() => (format!("Resolve {} Conflict{} to Commit", conflicted.len(), if conflicted.len() == 1 { "" } else { "s" }), false),
                _ if merging && !draft.summary.trim().is_empty() => ("Commit and Merge".to_owned(), true),
                _ if total == 0 && !draft.amend => ("No Changes to Commit".to_owned(), false),
                _ if staged_count == 0 && !draft.amend => ("Stage Files to Commit".to_owned(), false),
                _ if draft.summary.trim().is_empty() => ("Type a Message to Commit".to_owned(), false),
                _ if draft.amend => (format!("Amend Previous Commit{}", if push { " and Push" } else { "" }), true),
                _ => (format!("Commit Changes to {staged_count} File{}{}", if staged_count == 1 { "" } else { "s" }, if push { " and Push" } else { "" }), true),
            };
            let w = ui.available_width();
            let (rect, resp) = ui.allocate_exact_size(vec2(w, 40.0), if enabled { Sense::click() } else { Sense::hover() });
            let (fill, stroke, ink) = if enabled {
                (GOOD.gamma_multiply(if resp.hovered() { 0.35 } else { 0.25 }), GOOD, c.white(1.0))
            } else {
                (GOOD.gamma_multiply(0.1), GOOD.gamma_multiply(0.25), c.white(0.45))
            };
            ui.painter().rect(rect, CornerRadius::same(3), fill, Stroke::new(1.0, stroke), StrokeKind::Inside);
            let resp = resp.tip(&label);
            let g = widgets::fit(ui, &label, super::fonts::semibold(13.5), ink, (w - 36.0).max(0.0));
            let x0 = rect.center().x - (g.size().x + 23.0) / 2.0;
            icons::paint(ui, Rect::from_min_size(pos2(x0, rect.center().y - 7.5), Vec2::splat(15.0)), Icon::GitCommitHorizontal, 15.0, ink);
            ui.painter().galley(pos2(x0 + 23.0, rect.center().y - g.size().y / 2.0), g, ink);
            if resp.clicked() {
                match wu.tab {
                    WorkTab::Patch => {
                        let name = super::patches::patch_name(if draft.summary.is_empty() { &branch } else { &draft.summary });
                        later.push(Box::new(move |app| app.save_patch(tab, Vec::new(), &name)));
                    }
                    WorkTab::Stash => {
                        // The title stays while Git runs and if it fails; it is cleared once the stash is made.
                        let action = wu.stash_scope.action(wu.stash_message.clone());
                        later.push(Box::new(move |app| app.act(tab, action)));
                    }
                    WorkTab::Commit => commit_now = Some(false),
                }
            }
            if let Some(all) = commit_now
                && wu.tab == WorkTab::Commit
                && (all || enabled)
            {
                // The summary typed this frame is stored first, so the commit uses what was submitted rather than the
                // draft as it was before the last key press.
                let (stored_path, typed) = (path.clone(), draft_changed.then(|| draft.clone()));
                later.push(Box::new(move |app| {
                    if let Some(typed) = typed {
                        app.set_draft(&stored_path, typed);
                    }
                    app.commit_from_wip(tab, all);
                }));
            }
        });
        ui.data_mut(|d| d.insert_temp(bottom_id, bottom.response.rect.height()));
        if draft_changed {
            later.push(Box::new(move |app| app.set_draft(&path, draft)));
        }
    }

    /// Commit the draft (with `all`, staging everything first), with the panel's options.
    pub(crate) fn commit_from_wip(&mut self, tab: u64, all: bool) {
        self.commit_checked(tab, all, false);
    }

    fn commit_checked(&mut self, tab: u64, all: bool, confirmed: bool) {
        let Some(r) = self.repo(tab) else { return };
        let Some(v) = r.view.as_ref() else { return };
        let path = v.path.clone();
        // One commit at a time: what a commit was made from is cleared only when it succeeds.
        if r.work.submitted.is_some() {
            return self.toast(false, "Wait for the running commit to finish before committing again.");
        }
        if v.data.status.conflicted || v.data.status.unstaged.iter().any(|f| f.status == 'U') {
            return self.toast(false, "Resolve and stage every conflicted file before committing.");
        }
        let stored = self.draft(&path);
        let mut draft = stored.clone();
        // With nothing staged there is nothing to commit, except during a merge: the merge
        // commit itself records the merge.
        let merging = v.data.state_note.as_deref() == Some("merging");
        if merging {
            draft.prefill_merge(v.data.merge_msg.as_deref());
        }
        if !all && v.data.status.staged.is_empty() && !draft.amend && !merging {
            return;
        }
        if draft.summary.trim().is_empty() {
            return;
        }
        if draft.amend && !confirmed && gitcraft_core::session::head_is_upstream(&path, &v.data.head_sha) {
            self.dialog = Some(super::dialogs::Dialog::confirm_with(
                "Amend a published commit?",
                "This commit is already on its upstream branch. Amending it changes its ID and may require a force push.",
                "Amend commit",
                true,
                move |app, _| app.commit_checked(tab, all, true),
            ));
            return;
        }
        let wu = &r.work;
        let description = with_coauthors(&draft.description, &wu.coauthors);
        let skip = wu.skip_hooks.unwrap_or_else(|| self.settings.flag("skipHooks", false));
        let sign_off = wu.sign_off;
        // The draft and co-authors stay until the commit succeeds; a push after the commit
        // runs only then.
        let submitted = Submitted { draft: stored, coauthors: wu.coauthors.clone(), push: self.settings.flag("pushAfterCommit", false) };
        self.act(tab, Action::Commit { summary: draft.summary.clone(), description, amend: draft.amend, stage_all: all, skip_hooks: skip, strip_comments: false, sign_off });
        if let Some(r) = self.repo_mut(tab) {
            r.work.submitted = Some(submitted);
        }
    }

    fn want_commit_directory(&mut self, tab: u64, sha: String, folder: String) {
        let Some(repo) = self.repo_mut(tab).filter(|r| r.commit_tree.sha == sha) else { return };
        if repo.commit_tree.directories.contains_key(&folder) {
            return;
        }
        repo.commit_tree.directories.insert(folder.clone(), Loaded::Loading);
        let path = repo.path.clone();
        self.spawn(move || {
            let result = gitcraft_core::session::commit_directory(&path, &sha, &folder);
            super::Msg::Apply(Box::new(move |app: &mut App| {
                if let Some(repo) = app.repo_mut(tab).filter(|r| r.path == path && r.commit_tree.sha == sha) {
                    repo.commit_tree.directories.insert(folder, match result {
                        Ok(entries) => Loaded::Ready(entries),
                        Err(error) => Loaded::Failed(error),
                    });
                }
            }))
        });
    }

    fn commit_tree_panel(&self, ui: &mut Ui, tab: u64, r: &mut RepoTab, commit: &gitcraft_core::git::Commit, parent: Option<&str>, later: &mut Vec<Later>) {
        let tree = &mut r.commit_tree;
        let c = p();
        egui::Frame::new().inner_margin(egui::Margin::symmetric(12, 6)).show(ui, |ui| {
            ui.add(egui::TextEdit::singleline(&mut tree.search).hint_text("Filter visible files").desired_width(ui.available_width()));
        });

        let mut rows = Vec::new();
        let mut missing = Vec::new();
        tree.visible_rows("", 0, &tree.search.trim().to_lowercase(), &mut rows, &mut missing);
        for folder in missing {
            let sha = tree.sha.clone();
            later.push(Box::new(move |app| app.want_commit_directory(tab, sha, folder)));
        }

        let mut selected = None;
        let mut retry = None;
        ui.spacing_mut().item_spacing.y = 0.0;
        egui::ScrollArea::vertical().id_salt(("commit_tree", tab, &tree.sha)).auto_shrink([false, false]).show_rows(ui, 24.0, rows.len(), |ui, visible| {
            ui.spacing_mut().item_spacing.y = 0.0;
            for (depth, row) in &rows[visible] {
                let (rect, _) = ui.allocate_exact_size(vec2(ui.available_width(), 24.0), Sense::hover());
                let x = rect.left() + 12.0 + (*depth as f32 * 14.0).min(rect.width() / 2.0);
                let (entry, path) = match row {
                    CommitTreeRow::Entry(entry, path) => (entry, path),
                    CommitTreeRow::Failed { folder, error } => {
                        let button = Rect::from_min_max(pos2(x, rect.top()), rect.right_bottom());
                        if ui.put(button, egui::Button::new("Retry folder load").truncate()).tip(*error).clicked() {
                            retry = Some(folder.clone());
                        }
                        continue;
                    }
                    CommitTreeRow::Note(message) => {
                        let text = widgets::fit(ui, message, FontId::proportional(12.0), c.fg3, (rect.right() - x - 8.0).max(0.0));
                        ui.painter().galley(pos2(x, rect.center().y - text.size().y / 2.0), text, c.fg3);
                        continue;
                    }
                };
                let folder = entry.kind == TreeKind::Directory;
                let active = r.ui.diff.as_ref().is_some_and(|target| {
                    matches!(&target.source, DiffSource::Commit(sha) if sha == &tree.sha) && target.file == *path
                }) || r.ui.history.as_ref().is_some_and(|history| {
                    history.start.as_deref() == Some(&tree.sha) && history.file == *path
                });
                let open = tree.expanded.contains(path);
                let enabled = matches!(entry.kind, TreeKind::Directory | TreeKind::File);
                let resp = ui.interact(rect, ui.scope_id().with((path, &entry.kind)), if enabled { Sense::click() } else { Sense::hover() });
                resp.widget_info(|| egui::WidgetInfo::selected(egui::Role::Button, enabled, if folder { open } else { active }, &entry.name));
                if active || resp.hovered() {
                    ui.painter().rect_filled(rect.shrink2(vec2(4.0, 0.0)), CornerRadius::same(3), if active { ACCENT.gamma_multiply(0.30) } else { c.white(0.07) });
                }
                let icon = |x| Rect::from_center_size(pos2(x, rect.center().y), Vec2::splat(16.0));
                if folder {
                    widgets::chevron(ui, icon(x + 6.0), open, 10.0, c.fg2);
                }
                icons::paint(ui, icon(x + 23.0), match entry.kind {
                    TreeKind::Directory => Icon::Folder,
                    TreeKind::File | TreeKind::UnsupportedPath => Icon::FileText,
                    TreeKind::Submodule => Icon::Package,
                }, 14.0, c.fg2);
                let ink = if active { c.white(1.0) } else if enabled { c.fg } else { c.fg2 };
                let text = widgets::fit(ui, &entry.name, FontId::proportional(13.0), ink, (rect.right() - x - 44.0).max(0.0));
                ui.painter().galley(pos2(x + 36.0, rect.center().y - text.size().y / 2.0), text, ink);
                let tip = match entry.kind {
                    TreeKind::Submodule => format!("Submodule at {}", entry.oid),
                    TreeKind::UnsupportedPath => "This path contains bytes outside UTF-8 and cannot be opened.".into(),
                    _ => path.clone(),
                };
                if resp.tip(tip).clicked() {
                    selected = Some((folder, path.clone()));
                }
            }
        });
        if let Some(folder) = retry {
            tree.directories.remove(&folder);
            let sha = tree.sha.clone();
            later.push(Box::new(move |app| app.want_commit_directory(tab, sha, folder)));
        }
        match selected {
            Some((true, folder)) => {
                if !tree.expanded.remove(&folder) {
                    tree.expanded.insert(folder);
                }
            }
            Some((false, file)) => {
                let target = DiffTarget { source: DiffSource::Commit(commit.sha.clone()), file, untracked: false, parent: parent.map(str::to_owned) };
                r.ui.commit_tree_preview = Some(target.clone());
                r.ui.history = None;
                r.ui.diff = Some(target);
            }
            None => {}
        }
    }

    fn commit_details(&self, ui: &mut Ui, tab: u64, r: &mut RepoTab, sha: &str, later: &mut Vec<Later>) {
        let c = p();
        let v = r.view.as_ref().expect("view");
        let stash = v.data.stashes.iter().find(|stash| stash.sha == sha);
        let loaded = r.commit(sha).cloned();
        let commit = match loaded {
            Some(cm) => cm,
            None => match r.commit_details.get(sha) {
                Some(Loaded::Ready(cm)) => cm.clone(),
                Some(Loaded::Failed(e)) => {
                    ui.label(egui::RichText::new(e).size(12.0).color(c.fg2));
                    return;
                }
                _ => {
                    let s = sha.to_owned();
                    later.push(Box::new(move |app| app.want_commit_details(tab, &s)));
                    ui.add_space(12.0);
                    ui.horizontal(|ui| {
                        ui.add_space(12.0);
                        ui.label(egui::RichText::new("Loading commit…").size(12.0).color(c.fg2));
                    });
                    return;
                }
            },
        };
        if !r.commit_files.contains_key(sha) {
            let s = sha.to_owned();
            later.push(Box::new(move |app| app.want_commit_files(tab, &s)));
        }
        let short: String = commit.sha.chars().take(6).collect();
        Self::panel_header(ui, |ui| {
            ui.label(egui::RichText::new("commit:").size(12.5).color(c.fg2));
            let resp = ui.add(egui::Label::new(egui::RichText::new(&short).size(12.5).monospace().color(c.link)).sense(Sense::click())).tip("Copy commit sha");
            let copy = widgets::icon_button(ui, Icon::Copy, 12.0, "Copy commit sha");
            if resp.clicked() || copy.clicked() {
                let s = commit.sha.clone();
                later.push(Box::new(move |app| app.copy(&s)));
            }
            ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                if widgets::icon_button(ui, Icon::X, 15.0, "Close (Esc)").clicked() {
                    r.ui.select(Selection::Wip);
                }
                if Self::ai_button(ui, "Explain this commit with AI").clicked() {
                    let (s, summary) = (commit.sha.clone(), commit.summary.clone());
                    later.push(Box::new(move |app| app.explain_commit(tab, &s, &summary)));
                }
            });
        });
        egui::Frame::new().inner_margin(egui::Margin { left: 12, right: 12, top: 12, bottom: 8 }).show(ui, |ui| {
            ui.spacing_mut().item_spacing = vec2(6.0, 4.0);
            ui.add(egui::Label::new(egui::RichText::new(stash.map_or(commit.summary.as_str(), |stash| stash.display_message())).font(super::fonts::semibold(15.0)).color(c.white(1.0))).wrap().selectable(true));
            // The pull request this commit was the head of, once merged.
            ui.horizontal(|ui| self.merged_pill(ui, tab, None, Some(&commit.sha), later));
            if let Some(Loaded::Ready(_)) = r.commit_files.get(sha) {
                let code = r.signatures.get(sha).map(String::as_str).unwrap_or("");
                let label = match code {
                    "G" => Some("Verified signature"),
                    "B" => Some("Bad signature"),
                    "U" => Some("Valid signature, unknown trust"),
                    "X" => Some("Expired signature"),
                    "Y" => Some("Signature key expired"),
                    "R" => Some("Signature key revoked"),
                    "E" => Some("Signature could not be checked"),
                    _ => None,
                };
                if let Some(label) = label {
                    egui::Frame::new().fill(c.white(0.08)).corner_radius(CornerRadius::same(3)).inner_margin(egui::Margin::symmetric(6, 2)).show(ui, |ui| {
                        ui.label(egui::RichText::new(label).size(11.5).color(if code == "G" { GOOD } else { super::theme::WARN }));
                    });
                }
            }
            if !commit.body.is_empty() {
                egui::ScrollArea::vertical().id_salt(("body", tab)).max_height(120.0).show(ui, |ui| {
                    show_commit_body(ui, &commit.body, r.side.issue_base.as_deref(), later);
                });
            }
            if !v.data.remotes.is_empty() {
                self.commit_checks(ui, tab, r.path.as_str(), &commit.sha, later);
            }
        });
        let w = ui.available_width();
        let (rect, _) = ui.allocate_exact_size(vec2(w, 48.0), Sense::hover());
        ui.painter().line_segment([rect.left_top(), rect.right_top()], Stroke::new(1.0, c.white(0.05)));
        ui.painter().line_segment([rect.left_bottom(), rect.right_bottom()], Stroke::new(1.0, c.white(0.05)));
        widgets::paint_avatar(ui, pos2(rect.left() + 12.0 + 14.0, rect.center().y), 28.0, &commit.author, &commit.email);
        let fmt = self.settings.string("dateTimeFormat", "MM/DD/YYYY @ h:mm A");
        let ag = widgets::fit(ui, &commit.author, FontId::proportional(13.0), c.white(1.0), w - 60.0);
        ui.painter().galley(pos2(rect.left() + 48.0, rect.center().y - 16.0), ag, c.white(1.0));
        let authored = format!("authored {}", widgets::format_date(commit.time, &fmt));
        let dg = widgets::fit(ui, &authored, FontId::proportional(11.5), c.fg3, w - 60.0);
        ui.painter().galley(pos2(rect.left() + 48.0, rect.center().y + 2.0), dg, c.fg3);
        ui.interact(rect, ui.scope_id().with(("authored", sha)), Sense::hover()).tip(&authored);
        let parents = stash.map_or(commit.parents.as_slice(), |stash| std::slice::from_ref(&stash.base));
        if let Some(first) = parents.first().filter(|sha| !sha.is_empty()) {
            ui.horizontal_wrapped(|ui| {
                ui.spacing_mut().item_spacing.x = 6.0;
                ui.add_space(12.0);
                ui.label(egui::RichText::new(if stash.is_some() { "Based on" } else { "Parent" }).size(11.5).color(c.fg3));
                let short: String = first.chars().take(6).collect();
                if ui.link(short).tip(first).clicked() {
                    r.ui.select(Selection::Commit(first.clone()));
                }
                if let Some(branch) = stash.and_then(|stash| stash.source_branch()) {
                    ui.label(egui::RichText::new(format!("({branch})")).size(11.5).color(c.fg3));
                }
                if parents.len() > 1 {
                    ui.menu_button(format!("+{} more", parents.len() - 1), |ui| {
                        for parent in &parents[1..] {
                            if ui.link(parent.chars().take(6).collect::<String>()).tip(parent).clicked() {
                                r.ui.select(Selection::Commit(parent.clone()));
                                ui.close();
                            }
                        }
                    });
                }
            });
        }
        let mut alternate = r.ui.merge_diff_parent.as_ref()
            .filter(|(owner, parent)| owner == sha && stash.is_none() && commit.parents.get(1..).is_some_and(|parents| parents.contains(parent)))
            .map(|(_, parent)| parent.clone());
        if stash.is_none() && commit.parents.len() > 1 {
            let first = &commit.parents[0];
            let chosen = alternate.as_ref().unwrap_or(first);
            let index = commit.parents.iter().position(|parent| parent == chosen).unwrap_or(0);
            let short: String = chosen.chars().take(7).collect();
            ui.horizontal_wrapped(|ui| {
                ui.add_space(12.0);
                ui.label(egui::RichText::new("Compare with").size(11.5).color(c.fg3));
                egui::ComboBox::from_id_salt(("merge_diff_parent", tab))
                    .selected_text(format!("Parent {} · {short}", index + 1))
                    .width(132.0)
                    .show_ui(ui, |ui| {
                        for (i, parent) in commit.parents.iter().enumerate() {
                            let short: String = parent.chars().take(7).collect();
                            let label = format!("Parent {} · {short}", i + 1);
                            if ui.selectable_label(i == index, label).tip(parent).clicked() && i != index {
                                alternate = (i > 0).then(|| parent.clone());
                                r.ui.set_merge_diff_parent(sha, alternate.clone(), first);
                            }
                        }
                    });
            });
        }
        let alternate_key = alternate.as_ref().map(|parent| (parent.clone(), sha.to_owned()));
        if let Some(key) = &alternate_key && !r.range_files.contains_key(key) {
            let (parent, sha) = key.clone();
            later.push(Box::new(move |app| app.want_range_files(tab, &parent, &sha)));
        }
        let parent = alternate.as_deref().or_else(|| commit.parents.first().map(String::as_str));
        ui.add_space(6.0);
        ui.separator();
        let standard_files = r.commit_files.get(sha);
        let alternate_files = alternate_key.as_ref().and_then(|key| r.range_files.get(key));
        let files = if alternate_key.is_some() {
            match alternate_files {
                Some(Loaded::Ready(files)) => Some(files.clone()),
                _ => None,
            }
        } else {
            match standard_files {
                Some(Loaded::Ready(files)) => Some(files.iter().map(|file| file.change.clone()).collect::<Vec<FileChange>>()),
                _ => None,
            }
        };
        let failure = if alternate_key.is_some() {
            match alternate_files { Some(Loaded::Failed(error)) => Some(error), _ => None }
        } else {
            match standard_files { Some(Loaded::Failed(error)) => Some(error), _ => None }
        };
        let storage: std::collections::HashMap<String, String> = match standard_files {
            Some(Loaded::Ready(f)) => f.iter().filter_map(|f| f.storage.clone().map(|s| (f.change.path.clone(), s))).collect(),
            _ => Default::default(),
        };
        let counts = files.as_ref().map_or((0, 0, 0), |f| (f.iter().filter(|x| x.status == 'M' || x.status == 'R').count(), f.iter().filter(|x| x.status == 'A').count(), f.iter().filter(|x| x.status == 'D').count()));
        if let Some(stash) = stash.filter(|stash| {
            r.stash_recovery.as_ref().is_some_and(|recovery| recovery.stash_sha.as_deref() == Some(&stash.sha))
        }) {
            egui::Frame::new().inner_margin(egui::Margin::symmetric(12, 5)).show(ui, |ui| {
                if widgets::button(ui, Kind::Danger, None, "Delete Reviewed Stash", 22.0, !v.data.status.conflicted)
                    .tip(if v.data.status.conflicted { "Resolve the conflicts first" } else { "Delete the saved copy after reviewing its files" }).clicked()
                {
                    let sha = stash.sha.clone();
                    later.push(Box::new(move |app| app.confirm_reviewed_stash_drop(tab, &sha)));
                }
            });
        }
        ui.horizontal(|ui| {
            ui.set_height(32.0);
            ui.add_space(12.0);
            ui.spacing_mut().item_spacing.x = 4.0;
            if counts.0 > 0 {
                let (r, _) = ui.allocate_exact_size(Vec2::splat(12.0), Sense::hover());
                icons::paint(ui, r, Icon::Pencil, 11.0, MODIFIED);
                ui.label(egui::RichText::new(format!("{} modified", counts.0)).size(12.0).color(MODIFIED));
                ui.add_space(8.0);
            }
            if counts.1 > 0 {
                ui.label(egui::RichText::new(format!("+ {} added", counts.1)).size(12.0).color(GOOD));
                ui.add_space(8.0);
            }
            if counts.2 > 0 {
                ui.label(egui::RichText::new(format!("− {} deleted", counts.2)).size(12.0).color(REMOVED));
            }
        });
        if stash.is_none() {
            if r.commit_tree.sha != sha {
                r.commit_tree = CommitTree { sha: sha.to_owned(), ..Default::default() };
            }
            egui::Frame::new().inner_margin(egui::Margin::symmetric(12, 4)).show(ui, |ui| {
                ui.horizontal_wrapped(|ui| {
                    ui.label(egui::RichText::new("Files").font(super::fonts::semibold(13.0)).color(c.fg));
                    ui.add_space(6.0);
                    ui.checkbox(&mut r.commit_tree.browsing, "Include unchanged files")
                        .tip("Browse every file in this commit, including files it did not change");
                });
            });
            if r.commit_tree.browsing {
                self.commit_tree_panel(ui, tab, r, &commit, parent, later);
                return;
            }
        }
        self.view_switch(ui, later);
        let active = r.ui.diff.as_ref().filter(|d| matches!(d.source, DiffSource::Commit(_))).map(|d| d.file.clone());
        let mut open: Option<FileChange> = None;
        egui::ScrollArea::vertical().id_salt(("commit_files", tab, sha)).auto_shrink([false, false]).show(ui, |ui| {
            ui.spacing_mut().item_spacing = Vec2::ZERO;
            match (&files, failure) {
                (None, Some(e)) => {
                    ui.label(egui::RichText::new(e).size(12.0).color(REMOVED));
                }
                (None, _) => {
                    ui.horizontal(|ui| {
                        ui.add_space(12.0);
                        ui.label(egui::RichText::new("Loading files...").size(12.0).color(c.fg3));
                    });
                }
                (Some(f), _) if f.is_empty() => {
                    ui.horizontal(|ui| {
                        ui.add_space(12.0);
                        ui.label(egui::RichText::new("No file changes to show.").size(12.0).color(c.fg3));
                    });
                }
                (Some(f), _) => {
                    let menu = |fc: &FileChange| {
                        let rev = if fc.status == 'D' { parent } else { Some(commit.sha.as_str()) };
                        self.file_menu(tab, v, &fc.path, false, true, rev, storage.get(&fc.path).map(String::as_str))
                    };
                    if let Some(FileEvent::Open(fc)) = self.file_list(ui, ui.scope_id().with("commit_files"), FileRows { files: f, active: active.as_deref(), button: None, partially_staged: None }, &mut r.work.closed, &menu, later) {
                        open = Some(fc);
                    }
                }
            }
        });
        if let Some(fc) = open {
            let store = storage.get(&fc.path).cloned();
            r.ui.commit_tree_preview = None;
            r.ui.diff = Some(DiffTarget {
                source: DiffSource::Commit(store.clone().unwrap_or_else(|| commit.sha.clone())),
                file: fc.path,
                untracked: false,
                parent: if store.is_some() { None } else { parent.map(str::to_owned) },
            });
        }
    }

    fn confirm_reviewed_stash_drop(&mut self, tab: u64, sha: &str) {
        let Some(stash) = self.repo(tab).and_then(|r| r.view.as_ref()).filter(|v| !v.data.status.conflicted)
            .and_then(|v| v.data.stashes.iter().find(|stash| stash.sha == sha)) else {
            self.toast(false, "The stash or conflict state changed. Review it again before deleting.");
            return;
        };
        let short: String = sha.chars().take(7).collect();
        let message = format!("Delete the saved stash {short} ({}) after reviewing the reapplied files?", stash.display_message());
        let action = Action::StashDrop { index: stash.index, expected: Some(sha.to_owned()) };
        self.show_dialog(super::dialogs::Dialog::confirm_with("Delete reviewed stash?", &message, "Delete Stash", true, move |app, _| {
            let current = app.repo(tab).and_then(|repo| repo.view.as_ref()).is_some_and(|view| !view.data.status.conflicted);
            if current {
                app.act(tab, action);
            } else {
                app.toast(false, "Resolve the current conflicts before deleting the saved stash.");
            }
        }));
    }

    fn compare_panel(&self, ui: &mut Ui, tab: u64, r: &mut RepoTab, from: &str, to: &str, later: &mut Vec<Later>) {
        let c = p();
        let key = (from.to_owned(), to.to_owned());
        if !r.range_files.contains_key(&key) {
            let (a, b) = key.clone();
            later.push(Box::new(move |app| app.want_range_files(tab, &a, &b)));
        }
        let recompose = (to != WORKDIR && r.ui.multi.len() == 2)
            .then(|| recompose_base(r)).flatten();
        let combined = to != WORKDIR && r.ui.multi.len() > 2;
        let upstream = r.ui.upstream_comparison.clone();
        let title = if upstream.is_some() {
            "Compare with upstream"
        } else if to == WORKDIR {
            "Viewing diff between a commit and the WIP"
        } else if combined {
            "Combined changes"
        } else {
            "Viewing diff between 2 commits"
        };
        let mut close = false;
        Self::panel_header(ui, |ui| {
            ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                if widgets::icon_button(ui, Icon::X, 15.0, "Close comparison (Esc)").clicked() {
                    close = true;
                }
                if let Some(base) = recompose {
                    Self::recompose_button(ui, tab, base, 2, later);
                }
                ui.with_layout(egui::Layout::left_to_right(egui::Align::Center), |ui| {
                    ui.add(egui::Label::new(egui::RichText::new(title).size(12.5).color(c.white(1.0))).truncate());
                });
            });
        });
        let files = match r.range_files.get(&key) {
            Some(Loaded::Ready(f)) => Some(f.clone()),
            _ => None,
        };
        egui::Frame::new().inner_margin(egui::Margin::symmetric(10, 6)).show(ui, |ui| {
            ui.spacing_mut().item_spacing.x = 6.0;
            let labels = upstream.as_ref().map(|comparison| {
                let from_upstream = from == comparison.upstream.1;
                if from_upstream { [&comparison.upstream.0, &comparison.local.0] } else { [&comparison.local.0, &comparison.upstream.0] }
            });
            for (index, (label, sha)) in [("From", from), ("To", to)].into_iter().enumerate() {
                ui.horizontal(|ui| {
                    ui.add_sized([32.0, 19.0], egui::Label::new(egui::RichText::new(label).size(12.0).color(c.fg3)));
                    if sha == WORKDIR {
                        ui.label("Working directory");
                    } else {
                        let short: String = sha.chars().take(6).collect();
                        if ui.link(short).tip(format!("Copy {sha}")).clicked() {
                            let sha = sha.to_owned();
                            later.push(Box::new(move |app| app.copy(&sha)));
                        }
                        if let Some(names) = labels {
                            ui.add(egui::Label::new(names[index]).truncate()).tip(names[index]);
                        } else if let Some(commit) = r.commit(sha) {
                            ui.add(egui::Label::new(&commit.summary).truncate()).tip(&commit.summary);
                        }
                    }
                });
            }
            if let Some(comparison) = &upstream {
                let status = comparison.remote.as_deref().map_or_else(
                    || "The upstream is a local branch.".to_owned(),
                    |remote| format!("Comparison uses a snapshot of {remote}. Fetch status when it was requested: {}", comparison.fetch_note),
                );
                ui.add(egui::Label::new(egui::RichText::new(status).size(11.5).color(c.fg3)).wrap());
            }
            ui.horizontal(|ui| {
                if let Some(f) = &files {
                    if to != WORKDIR && from != to && !combined && widgets::small(ui, Kind::Default, "Swap endpoints").clicked() {
                        r.ui.swap_comparison(from, to, f);
                    }
                    ui.label(egui::RichText::new(format!("{} file{} changed", f.len(), if f.len() == 1 { "" } else { "s" })).size(12.0).color(c.fg3));
                }
            });
        });
        self.view_switch(ui, later);
        let v = r.view.as_ref().expect("view");
        let active = r.ui.diff.as_ref().filter(|d| matches!(d.source, DiffSource::Range(..))).map(|d| d.file.clone());
        let mut open = None;
        egui::ScrollArea::vertical().id_salt(("range_files", tab)).auto_shrink([false, false]).show(ui, |ui| {
            ui.spacing_mut().item_spacing = Vec2::ZERO;
            match (&files, r.range_files.get(&key)) {
                (None, Some(Loaded::Failed(e))) => {
                    ui.label(egui::RichText::new(e).size(12.0).color(REMOVED));
                }
                (None, _) => {
                    ui.label(egui::RichText::new("Loading files...").size(12.0).color(c.fg3));
                }
                (Some(f), _) => {
                    let menu = |fc: &FileChange| {
                        let rev = if fc.status == 'D' { Some(from.to_owned()) } else if to == WORKDIR { None } else { Some(to.to_owned()) };
                        self.file_menu(tab, v, &fc.path, false, true, rev.as_deref(), None)
                    };
                    if let Some(FileEvent::Open(fc)) = self.file_list(ui, ui.scope_id().with("range"), FileRows { files: f, active: active.as_deref(), button: None, partially_staged: None }, &mut r.work.closed, &menu, later) {
                        open = Some(fc);
                    }
                }
            }
        });
        if let Some(fc) = open {
            r.ui.diff = Some(DiffTarget { source: DiffSource::Range(from.to_owned(), to.to_owned()), file: fc.path, untracked: false, parent: None });
        }
        if close {
            r.ui.close_comparison();
        }
    }

    fn multi_panel(&self, ui: &mut Ui, tab: u64, r: &mut RepoTab, combined: bool, later: &mut Vec<Later>) {
        let c = p();
        let v = r.view.as_ref().expect("view");
        let picked: Vec<&gitcraft_core::git::Commit> = v.data.commits.iter().filter(|cm| r.ui.multi.contains(&cm.sha)).collect();
        let oldest_first: Vec<String> = picked.iter().rev().map(|cm| cm.sha.clone()).collect();
        let line = super::rebase::head_line(v);
        let on_line = v.data.head_branch.is_some() && r.ui.multi.iter().all(|x| line.contains(x));
        let n = picked.len();
        let mut clear = false;
        Self::panel_header(ui, |ui| {
            ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                if widgets::icon_button(ui, Icon::X, 15.0, "Clear selection (Esc)").clicked() {
                    clear = true;
                }
                let actions = widgets::icon_button(ui, Icon::EllipsisVertical, 16.0, "Selected commit actions");
                egui::Popup::menu(&actions).align(egui::RectAlign::BOTTOM_END).show(|ui| {
                    let multi = &r.ui.multi;
                    let mut entries = vec![
                        ctxmenu::item(format!("Cherry pick {n} commits"), ctxmenu::act(tab, Action::CherryPickMany { shas: oldest_first.clone() })),
                        ctxmenu::item("Interactive Cherry Pick", {
                            let commits = multi.clone();
                            move |app| app.open_cherry_pick(tab, &commits)
                        }),
                    ];
                    if on_line {
                        let squash = multi.clone();
                        let drop = multi.clone();
                        let base = super::rebase::base_for(v, &oldest_first[0]);
                        let onto = v.data.head_branch.clone().unwrap_or_else(|| "HEAD".into());
                        entries.extend([
                            ctxmenu::Entry::Separator,
                            ctxmenu::item(format!("Squash {n} commits"), move |app| app.squash_commits(tab, squash)),
                            ctxmenu::item("Interactive Rebase", move |app| app.open_rebase(tab, &base, &onto, false)),
                            ctxmenu::danger(format!("Drop {n} commits"), move |app| app.drop_commits(tab, drop)),
                        ]);
                    }
                    ctxmenu::show(ui, entries, later);
                });
                if on_line && let Some(base) = recompose_base(r) {
                    Self::recompose_button(ui, tab, base, n, later);
                }
                ui.with_layout(egui::Layout::left_to_right(egui::Align::Center), |ui| {
                    ui.add(egui::Label::new(egui::RichText::new(format!("{n} commits selected")).size(12.5).color(c.white(1.0))).truncate());
                });
            });
        });
        if !combined {
            egui::Frame::new().inner_margin(egui::Margin::same(12)).show(ui, |ui| {
                ui.add(egui::Label::new(egui::RichText::new("Select consecutive commits to see their combined changes.").size(12.0).color(c.fg3)).wrap());
            });
        } else {
            ui.add_space(8.0);
        }
        egui::ScrollArea::vertical().id_salt(("multi", tab)).auto_shrink([false, false]).show(ui, |ui| {
            ui.spacing_mut().item_spacing = Vec2::ZERO;
            for cm in &picked {
                let w = ui.available_width();
                let (rect, _) = ui.allocate_exact_size(vec2(w, 30.0), Sense::hover());
                ui.painter().line_segment([rect.left_bottom(), rect.right_bottom()], Stroke::new(1.0, c.white(0.05)));
                widgets::paint_avatar(ui, pos2(rect.left() + 12.0 + 9.0, rect.center().y), 18.0, &cm.author, &cm.email);
                let short: String = cm.sha.chars().take(6).collect();
                let sg = ui.painter().layout_no_wrap(short, FontId::monospace(11.0), c.fg3);
                let sw = sg.size().x;
                ui.painter().galley(pos2(rect.right() - 12.0 - sw, rect.center().y - sg.size().y / 2.0), sg, c.fg3);
                let g = widgets::fit(ui, &cm.summary, FontId::proportional(12.5), c.white(0.9), w - 60.0 - sw);
                ui.painter().galley(pos2(rect.left() + 38.0, rect.center().y - g.size().y / 2.0), g, c.white(0.9));
            }
        });
        if clear {
            r.ui.close_comparison();
        }
    }
}

fn work_list_height(available: f32, box_h: f32, form_min: f32) -> f32 {
    let available = available.max(0.0);
    let lists = (available - box_h).max(60.0_f32.min(available / 2.0));
    lists.min((available - form_min).max(0.0))
}

/// The footer height besides the optional options fields.
fn bottom_fixed_height(tab: WorkTab, options_open: bool) -> f32 {
    match tab {
        WorkTab::Commit if options_open => 116.0,
        WorkTab::Commit => 108.0,
        WorkTab::Stash => 84.0,
        WorkTab::Patch => 56.0,
    }
}

fn work_tab_id(tab: WorkTab) -> u8 {
    match tab {
        WorkTab::Commit => 0,
        WorkTab::Stash => 1,
        WorkTab::Patch => 2,
    }
}

fn default_form_height(tab: WorkTab, options_open: bool) -> f32 {
    WORK_FORM_DEFAULT + if tab == WorkTab::Commit && options_open { 110.0 } else { 0.0 }
}

fn clamped_base_height(height: f32, min_h: f32, options_extra: f32) -> f32 {
    (height - options_extra).clamp((min_h - options_extra).max(WORK_FORM_MIN), WORK_FORM_MAX)
}

/// The form cannot shrink past the controls and two lines of text.
fn min_form_height(tab: WorkTab, options_open: bool, line_h: f32) -> f32 {
    (default_form_height(tab, options_open) - 2.0 * line_h).max(WORK_FORM_MIN)
}

fn show_commit_body(ui: &mut Ui, body: &str, issue_base: Option<&str>, later: &mut Vec<Later>) {
    static LINKS: std::sync::LazyLock<regex::Regex> = std::sync::LazyLock::new(|| regex::Regex::new(r#"https?://[^\s<>\x22]+|[#][0-9]+\b"#).unwrap());
    let color = p().white(0.75);
    let label = |ui: &mut Ui, part: &str| {
        ui.add(egui::Label::new(egui::RichText::new(part).size(13.0).color(color)).wrap().selectable(true));
    };
    for line in body.split('\n') {
        if line.is_empty() {
            ui.add_space(13.0);
            continue;
        }
        ui.horizontal_wrapped(|ui| {
            ui.spacing_mut().item_spacing.x = 0.0;
            let mut end = 0;
            for found in LINKS.find_iter(line) {
                let part = found.as_str();
                let (text, url) = if let Some(number) = part.strip_prefix('#') {
                    let Some(base) = issue_base else { continue };
                    if line[..found.start()].chars().next_back().is_some_and(|ch| ch.is_alphanumeric() || matches!(ch, '/' | '_' | '-')) { continue; }
                    (part, format!("{base}{number}"))
                } else {
                    let text = part.trim_end_matches(['.', ',', '!', ';', ')', ']', ':']);
                    if !url::Url::parse(text).is_ok_and(|u| u.host_str().is_some()) { continue; }
                    (text, text.to_owned())
                };
                let Some(url) = super::markdown::web_url(&url, "") else { continue };
                if end < found.start() { label(ui, &line[end..found.start()]); }
                if widgets::link(ui, text, 13.0).on_hover_text(&url).clicked() {
                    later.push(Box::new(move |app| app.open_url(&url)));
                }
                end = found.start() + text.len();
            }
            if end < line.len() { label(ui, &line[end..]); }
        });
    }
}

/// The description grows by the rows the form gained above its default height.
fn description_rows(form_h: f32, default_h: f32, line_h: f32) -> usize {
    (4.0 + (form_h - default_h) / line_h.max(1.0)).floor().max(2.0) as usize
}

fn work_form_scroll(tab: u64, height: f32) -> egui::ScrollArea {
    egui::ScrollArea::vertical().id_salt(("work_form", tab)).max_height(height.max(0.0)).min_scrolled_height(0.0).auto_shrink([false, false])
}

fn recompose_base(r: &RepoTab) -> Option<String> {
    let (base, newest) = consecutive_range(r)?;
    (newest == r.view.as_ref()?.data.head_sha).then_some(base)
}

fn m_counter() -> u32 {
    gitcraft_core::metrics::COMMIT_SUMMARY_COUNTER
}

#[cfg(test)]
mod tests {
    #[test]
    fn historical_tree_expands_in_place_and_filters_visible_files() {
        let entry = |name: &str, kind| TreeEntry { name: name.into(), kind, oid: String::new() };
        let mut tree = CommitTree {
            directories: BTreeMap::from([
                (String::new(), Loaded::Ready(vec![entry("docs", TreeKind::Directory), entry("readme.md", TreeKind::File)])),
                ("docs".into(), Loaded::Ready(vec![entry("nested", TreeKind::Directory), entry("notes.txt", TreeKind::File)])),
                ("docs/nested".into(), Loaded::Ready(vec![entry("guide.txt", TreeKind::File)])),
            ]),
            expanded: BTreeSet::from(["docs".into(), "docs/nested".into()]),
            ..Default::default()
        };
        let paths = |tree: &CommitTree, search: &str| {
            let mut rows = Vec::new();
            let mut missing = Vec::new();
            tree.visible_rows("", 0, search, &mut rows, &mut missing);
            assert!(missing.is_empty());
            rows.into_iter().filter_map(|(depth, row)| match row {
                CommitTreeRow::Entry(_, path) => Some((depth, path)),
                _ => None,
            }).collect::<Vec<_>>()
        };
        assert_eq!(paths(&tree, ""), [
            (0, "docs".into()), (1, "docs/nested".into()), (2, "docs/nested/guide.txt".into()),
            (1, "docs/notes.txt".into()), (0, "readme.md".into()),
        ]);
        assert_eq!(paths(&tree, "guide"), [(0, "docs".into()), (1, "docs/nested".into()), (2, "docs/nested/guide.txt".into())]);
        tree.expanded.remove("docs");
        assert_eq!(paths(&tree, ""), [(0, "docs".into()), (0, "readme.md".into())]);
        tree.expanded.insert("docs".into());
        assert!(paths(&tree, "").contains(&(2, "docs/nested/guide.txt".into())));
    }

    #[test]
    fn swapping_comparison_keeps_the_renamed_file_selected() {
        use super::{DiffSource, DiffTarget, FileChange};
        let mut ui = super::super::repo::TabUi {
            diff: Some(DiffTarget { source: DiffSource::Range("old".into(), "new".into()), file: "renamed.txt".into(), untracked: false, parent: None }),
            ..Default::default()
        };
        ui.swap_comparison("old", "new", &[FileChange { path: "renamed.txt".into(), original_path: Some("before.txt".into()), status: 'R' }]);
        assert_eq!(ui.comparison_order, Some(["new".into(), "old".into()]));
        let diff = ui.diff.unwrap();
        assert_eq!(diff.file, "before.txt");
        assert_eq!(diff.source, DiffSource::Range("new".into(), "old".into()));
    }
    #[test]
    fn discard_summary_distinguishes_unique_files_from_overlapping_changes() {
        let file = |path: &str, status| super::FileChange { path: path.into(), original_path: None, status };
        let changes = super::WorkStatus { staged: vec![file("both", 'M')], unstaged: vec![file("both", 'M'), file("new", '?')], conflicted: false };
        let summary = super::discard_summary(&changes);
        assert!(summary.starts_with("2 files affected"));
        assert!(summary.contains("Staged  1\nUnstaged  1\nUntracked  1"));
        assert!(summary.contains("both counts"));
    }

    #[test]
    fn changed_file_search_matches_both_paths_of_a_rename() {
        let file = super::FileChange { path: "Docs/New.md".into(), original_path: Some("archive/OLD.md".into()), status: 'R' };
        assert!(super::file_matches(&file, "docs/"));
        assert!(super::file_matches(&file, "old.md"));
        assert!(!super::file_matches(&file, "missing"));
    }
    use super::*;

    #[test]
    fn headless_merge_prefill_is_used_without_saving_it_as_a_draft() {
        let ctx = egui::Context::default();
        let cc = eframe::CreationContext::_new_kittest(ctx.clone());
        let mut app = App::new(&cc, crate::app::StartOptions::default(), crate::settings::Store::in_memory());
        let path = "merge-prefill-fixture";
        let data = gitcraft_core::git::RepoData {
            state_note: Some("merging".into()), merge_msg: Some("Merge incoming\n\nDetails".into()),
            ..Default::default()
        };
        let mut repo = RepoTab::new(path);
        repo.view = Some(gitcraft_core::session::RepoView {
            path: path.into(), name: "Fixture".into(), data, graph: Default::default(), history_cursor: None, undo: Default::default(),
        });
        let mut later = Vec::new();
        let mut output = ctx.run_ui(egui::RawInput {
            screen_rect: Some(Rect::from_min_size(egui::Pos2::ZERO, vec2(600.0, 700.0))),
            ..Default::default()
        }, |ui| app.right_panel(ui, 1, &mut repo, &mut later));
        output.textures_delta.clear();
        for run in later {
            run(&mut app);
        }
        assert!(app.draft(path) == Draft::default(), "rendering a stale merge view must not save Git's prefill");
        let mut typed = Draft { summary: "My own draft".into(), ..Default::default() };
        typed.prefill_merge(Some("Merge incoming"));
        assert_eq!(typed.summary, "My own draft");
    }

    #[test]
    fn short_work_panel_leaves_room_for_the_form() {
        let available: f32 = 32.0;
        let lists_h = work_list_height(available, 300.0, 0.0);
        assert!(lists_h < available, "the form must have a visible viewport");
        assert_eq!(lists_h, 16.0);
        assert_eq!(work_list_height(0.0, 300.0, 0.0), 0.0);
        assert_eq!(work_list_height(600.0, 300.0, 0.0), 300.0);
        assert_eq!(work_list_height(150.0, 410.0, 0.0), 60.0);
    }

    #[test]
    fn work_list_height_follows_a_resized_form() {
        assert_eq!(work_list_height(600.0, 400.0, 0.0), 200.0);
        assert_eq!(work_list_height(600.0, 120.0, 0.0), 480.0);
        assert_eq!(work_list_height(600.0, 900.0, 0.0), 60.0);
        assert_eq!(work_list_height(200.0, 300.0, 146.0), 54.0);
        assert_eq!(work_list_height(140.0, 300.0, 146.0), 0.0);
    }

    #[test]
    fn form_heights_keep_their_defaults_and_limits() {
        assert_eq!(work_tab_id(WorkTab::Commit), 0);
        assert_eq!(work_tab_id(WorkTab::Stash), 1);
        assert_eq!(work_tab_id(WorkTab::Patch), 2);
        assert_eq!(default_form_height(WorkTab::Commit, false), 300.0);
        assert_eq!(default_form_height(WorkTab::Commit, true), 410.0);
        assert_eq!(default_form_height(WorkTab::Stash, false), 300.0);
        assert_eq!(default_form_height(WorkTab::Patch, false), 300.0);
        assert_eq!(min_form_height(WorkTab::Commit, false, 18.0), 264.0);
        assert_eq!(min_form_height(WorkTab::Commit, true, 18.0), 374.0);
        assert_eq!(min_form_height(WorkTab::Stash, false, 18.0), 264.0);
        assert_eq!(bottom_fixed_height(WorkTab::Commit, false), 108.0);
        assert_eq!(bottom_fixed_height(WorkTab::Commit, true), 116.0);
        assert_eq!(bottom_fixed_height(WorkTab::Stash, false), 84.0);
        assert_eq!(clamped_base_height(10.0, 264.0, 0.0), 264.0);
        assert_eq!(clamped_base_height(900.0, 264.0, 0.0), WORK_FORM_MAX);
        assert_eq!(clamped_base_height(320.0, 264.0, 0.0), 320.0);
        assert_eq!(clamped_base_height(910.0, 374.0, 110.0), WORK_FORM_MAX);
    }

    #[test]
    fn description_grows_with_the_form() {
        assert_eq!(description_rows(300.0, 300.0, 18.0), 4);
        assert_eq!(description_rows(390.0, 300.0, 18.0), 9);
        assert_eq!(description_rows(250.0, 300.0, 18.0), 2);
        assert_eq!(description_rows(300.0, 410.0, 18.0), 2);
    }

    #[test]
    fn short_work_form_scrolls_to_its_last_control() {
        egui::__run_test_ui(|ui| {
            let output = work_form_scroll(1, 16.0).vertical_scroll_offset(410.0).show(ui, |ui| {
                ui.add_space(400.0);
                ui.allocate_exact_size(vec2(100.0, 40.0), Sense::click()).0
            });
            assert!(output.inner_rect.height() <= 16.0);
            assert!(output.state.clamped_offset().y > 0.0);
            assert!(output.inner.intersects(output.inner_rect));
        });
    }

    #[test]
    fn coauthor_trailers() {
        assert_eq!(with_coauthors("Body", "Sam <sam@example.invalid>, bad"), "Body\n\nCo-authored-by: Sam <sam@example.invalid>");
        assert_eq!(with_coauthors("", "nobody"), "");
    }

    #[test]
    fn changes_count_each_file_once() {
        let f = |p: &str, s: char| FileChange { path: p.into(), original_path: None, status: s };
        let s = WorkStatus { staged: vec![f("a", 'A')], unstaged: vec![f("a", 'M'), f("b", 'D')], conflicted: false };
        assert_eq!(working_changes(&s), (2, 1, 1, 0));
    }
}

/// The selected commits as one range, when they follow each other (each is the first parent of the next): the parent
/// of the oldest and the newest. `None` for scattered commits or a run that starts at the root commit.
fn consecutive_range(r: &RepoTab) -> Option<(String, String)> {
    let v = r.view.as_ref()?;
    let mut picked: Vec<usize> = r.ui.multi.iter().map(|sha| r.index.get(sha).copied()).collect::<Option<Vec<_>>>()?;
    picked.sort_unstable();
    let commits = &v.data.commits;
    for pair in picked.windows(2) {
        let (newer, older) = (commits.get(pair[0])?, commits.get(pair[1])?);
        if newer.parents.first() != Some(&older.sha) {
            return None;
        }
    }
    let newest = commits.get(*picked.first()?)?;
    let oldest = commits.get(*picked.last()?)?;
    Some((oldest.parents.first()?.clone(), newest.sha.clone()))
}
