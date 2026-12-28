//! The dialogs over the window: one at a time, centred near the top (a 40 px
//! header with the title and a close button, the body, buttons at the bottom right).
//! Most are forms; what a dialog does when confirmed is a closure run with the app and the
//! values entered. Folder fields browse with the system's folder picker (craft-dialogs).

mod clone_picker;
pub(super) mod hosted_cache;
pub(super) mod hosted_disk;
mod sources;
use super::icons::{self, Icon};
use super::repo::Loaded;
use super::theme::p;
use super::widgets::{self, Kind, REMOVED, Tip};
use super::App;
use egui::{Color32, CornerRadius, FontId, Rect, RichText, Sense, Stroke, Ui, Vec2, pos2, vec2};
use gitcraft_core::actions::Action;
use gitcraft_core::{hosting, publishing};
use std::collections::HashMap;
use crate::app::theme::text;

/// What a dialog does when confirmed.
pub type OnSubmit = Box<dyn FnOnce(&mut App, &Values)>;
/// An action that can run more than once (a choice tried again after a failure).
pub type Retry = std::rc::Rc<dyn Fn(&mut App, &Values)>;

/// The values of a dialog's fields, by key.
#[derive(Default, Clone)]
pub struct Values(pub HashMap<String, Value>);

#[derive(Clone, Debug, PartialEq)]
pub enum Value {
    Text(String),
    Flag(bool),
}

impl Values {
    pub fn text(&self, key: &str) -> String {
        match self.0.get(key) {
            Some(Value::Text(t)) => t.clone(),
            _ => String::new(),
        }
    }

    pub fn flag(&self, key: &str) -> bool {
        matches!(self.0.get(key), Some(Value::Flag(true)))
    }
}

#[derive(Clone)]
pub enum FieldKind {
    Text,
    Password,
    Multiline(usize),
    Check,
    /// (value, label) pairs.
    Select(Vec<(String, String)>),
    /// A folder path with a Browse button.
    Folder,
    Destination { suggest_from_url: bool },
}

#[derive(Clone)]
pub struct Field {
    pub key: String,
    pub label: String,
    pub kind: FieldKind,
    pub placeholder: String,
    pub help: String,
    /// Shown only while this check field is on.
    pub when: Option<String>,
}

impl Field {
    pub fn new(key: &str, label: &str, kind: FieldKind) -> Field {
        Field { key: key.into(), label: label.into(), kind, placeholder: String::new(), help: String::new(), when: None }
    }

    pub fn placeholder(mut self, text: &str) -> Field {
        self.placeholder = text.into();
        self
    }

    pub fn help(mut self, text: &str) -> Field {
        self.help = text.into();
        self
    }

    pub fn when(mut self, key: &str) -> Field {
        self.when = Some(key.into());
        self
    }
}

/// A button in the dialog's footer.
pub struct Choice {
    pub label: String,
    pub kind: Kind,
    pub then: OnSubmit,
    /// For a dialog that stays open: the action again, so the button works after a failed try.
    pub again: Option<Retry>,
}

/// Tells dialogs apart, so work a dialog started only changes that same dialog.
static NEXT_TOKEN: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(1);

/// The body height of the Clone and New/Init dialogs (those with a source sidebar and a picker):
/// one height whatever the form or its state shows, so switching sources or waiting for a list
/// doesn't move the dialog. The form scrolls when it is taller; the screen clamps it.
const PICKER_BODY_HEIGHT: f32 = 580.0;

#[allow(clippy::type_complexity)]
pub enum Body {
    /// Text and buttons.
    Text(String),
    /// Fields in a column (labels above) or a grid (labels on the left, as in Clone and Init).
    Form { intro: String, fields: Vec<Field>, grid: bool },
    /// Read-only text the person can select and copy.
    Info(String),
    /// Rows with a button each, and a filter over them (reflog).
    Pick { hint: String, filter: String, rows: Vec<(String, String)>, button: String, on_pick: std::rc::Rc<dyn Fn(&mut App, usize)> },
    /// Monospace text to read and copy (range diff).
    Mono(String),
    /// Drawn by its owner with the whole app; returns true to close the dialog.
    Custom(Box<dyn FnMut(&mut App, &mut Ui) -> bool>),
}

struct CloneSuggestion {
    url: String,
    parent: String,
    request: u64,
    folder: Option<Result<String, String>>,
}

#[allow(clippy::type_complexity)]
pub struct Dialog {
    /// This dialog among all dialogs shown.
    pub token: u64,
    pub title: String,
    pub width: f32,
    resizable_height: Option<f32>,
    pub body: Body,
    pub values: Values,
    /// A list down the left side (Clone, Init): (id, label, enabled), and the picked id.
    pub sidebar: Option<(Vec<(String, String, bool)>, String)>,
    pub choices: Vec<Choice>,
    pub cancel: Option<String>,
    pub error: Option<String>,
    /// Running: the buttons are off and the confirm button says this.
    pub busy: Option<String>,
    /// Checked each frame: a reason the confirm button is off.
    pub check: Option<Box<dyn Fn(&Values) -> Option<String>>>,
    /// Keep the dialog open after a choice (it sets `busy` and closes itself).
    pub stay_open: bool,
    hosted_init: Option<HostedInit>,
    clone_picker: Option<clone_picker::Picker>,
    clone_suggestion: Option<CloneSuggestion>,
    /// What each hosting service in the sidebar's account is (connected), once a background scan or
    /// a picker read has said so: the sources badge counts them. `None` until then.
    connections: Option<HashMap<String, bool>>,
    /// The connection scan in flight, so it starts once and its reply only fits this request.
    connections_request: u64,
    first_frame: bool,
    picked: Option<(std::rc::Rc<dyn Fn(&mut App, usize)>, usize)>,
}

#[derive(Default)]
struct HostedInit {
    source: String,
    request: u64,
    connecting: bool,
    targets: InitTargets,
    publish_existing: bool,
}

#[derive(Clone, Debug, Default, PartialEq)]
pub(super) enum InitTargets {
    #[default]
    Loading,
    Disconnected,
    Ready(Vec<publishing::Target>),
    Failed(String),
}

/// What the Clone dialog last loaded for a service, kept for the whole session in memory.
/// A failed read is never kept, so Refresh can try again.
pub(super) enum CloneRepos {
    Disconnected,
    Ready(Vec<clone_picker::Choice>),
}

impl CloneRepos {
    fn state(&self) -> clone_picker::State {
        match self {
            CloneRepos::Disconnected => clone_picker::State::Disconnected,
            CloneRepos::Ready(repos) => clone_picker::State::Ready(repos.clone()),
        }
    }
}

/// The cache holds exactly what a picker shows while it rests on that service.
impl PartialEq<clone_picker::State> for CloneRepos {
    fn eq(&self, state: &clone_picker::State) -> bool {
        match (self, state) {
            (CloneRepos::Disconnected, clone_picker::State::Disconnected) => true,
            (CloneRepos::Ready(ours), clone_picker::State::Ready(theirs)) => ours == theirs,
            _ => false,
        }
    }
}

impl HostedInit {
    fn ready(&self) -> Option<&[publishing::Target]> {
        match &self.targets {
            InitTargets::Ready(targets) => Some(targets),
            _ => None,
        }
    }

    /// What the sources header shows for `source`: Refresh waits for a list that can be read
    /// again; Connect is there while no publish runs.
    fn header_actions(&self, source: &str, busy: bool) -> sources::Actions {
        let hosted = source != "local";
        let status = if self.source == source { &self.targets } else { &InitTargets::Loading };
        sources::Actions {
            refresh: hosted && !busy && !matches!(status, InitTargets::Loading | InitTargets::Disconnected),
            connect: hosted && !busy,
            disconnected: matches!(status, InitTargets::Disconnected),
        }
    }

    fn reload(&mut self) {
        self.request = 0;
        self.targets = InitTargets::Loading;
    }
}

impl InitTargets {
    /// What to keep for the session: a failed read is retried from Refresh instead.
    fn cached(&self) -> Option<InitTargets> {
        match self {
            InitTargets::Ready(targets) => Some(InitTargets::Ready(targets.clone())),
            InitTargets::Disconnected => Some(InitTargets::Disconnected),
            InitTargets::Failed(_) | InitTargets::Loading => None,
        }
    }
}

impl Dialog {
    pub fn new(title: &str, body: Body) -> Dialog {
        Dialog {
            token: NEXT_TOKEN.fetch_add(1, std::sync::atomic::Ordering::Relaxed),
            title: title.into(),
            width: 440.0,
            resizable_height: None,
            body,
            values: Values::default(),
            sidebar: None,
            choices: Vec::new(),
            cancel: Some(tr!("dialogs-cancel").into()),
            error: None,
            busy: None,
            check: None,
            stay_open: false,
            hosted_init: None,
            clone_picker: None,
            clone_suggestion: None,
            connections: None,
            connections_request: 0,
            first_frame: true,
            picked: None,
        }
    }

    fn blocked(&self) -> Option<String> {
        if let (Some(picker), Some((_, source))) = (&self.clone_picker, &self.sidebar)
            && !picker.matches(source) {
            return Some(String::new());
        }
        if let (Some(init), Some((_, source))) = (&self.hosted_init, &self.sidebar)
            && source != "local" {
                let selected = self.values.text("owner");
                let visibility = self.values.text("visibility");
                if source != &init.source
                    || !init.ready().is_some_and(|targets| targets.iter().any(|target| target.id == selected))
                    || !publishing::visibility_options(source, &selected).iter().any(|(id, _)| *id == visibility)
                {
                    return Some(String::new());
                }
            }
        self.check.as_ref().and_then(|check| check(&self.values))
    }

    pub(super) fn suspended_for_connection(&self) -> bool {
        self.hosted_init.as_ref().is_some_and(|init| init.connecting)
            || self.clone_picker.as_ref().is_some_and(|picker| picker.connecting)
    }

    pub fn width(mut self, width: f32) -> Dialog {
        self.width = width;
        self
    }

    /// Give a body that manages its own scrolling a resizable viewport.
    pub fn resizable_height(mut self, height: f32) -> Dialog {
        self.resizable_height = Some(height);
        self
    }

    pub fn value(mut self, key: &str, value: Value) -> Dialog {
        self.values.0.insert(key.into(), value);
        self
    }

    pub fn text_value(self, key: &str, value: &str) -> Dialog {
        self.value(key, Value::Text(value.into()))
    }

    pub fn flag_value(self, key: &str, value: bool) -> Dialog {
        self.value(key, Value::Flag(value))
    }

    pub fn choice(mut self, label: &str, kind: Kind, then: impl FnOnce(&mut App, &Values) + 'static) -> Dialog {
        self.choices.push(Choice { label: label.into(), kind, then: Box::new(then), again: None });
        self
    }

    /// A choice for a dialog that stays open while the work runs and can be tried again.
    pub fn retry_choice(mut self, label: &str, kind: Kind, then: impl Fn(&mut App, &Values) + 'static) -> Dialog {
        let again: Retry = std::rc::Rc::new(then);
        let run = again.clone();
        self.choices.push(Choice { label: label.into(), kind, then: Box::new(move |app, v| run(app, v)), again: Some(again) });
        self
    }

    pub fn checked(mut self, check: impl Fn(&Values) -> Option<String> + 'static) -> Dialog {
        self.check = Some(Box::new(check));
        self
    }

    pub fn no_cancel(mut self) -> Dialog {
        self.cancel = None;
        self
    }

    pub fn cancel_label(mut self, label: &str) -> Dialog {
        self.cancel = Some(label.into());
        self
    }

    /// Yes / no: `confirm` runs `then`.
    pub fn confirm_with(title: &str, text: &str, confirm: &str, danger: bool, then: impl FnOnce(&mut App, &Values) + 'static) -> Dialog {
        Dialog::new(title, Body::Text(text.into())).choice(confirm, if danger { Kind::Danger } else { Kind::Primary }, then)
    }

    pub fn confirm(title: &str, text: &str, confirm: &str, danger: bool, then: Then) -> Dialog {
        Dialog::confirm_with(title, text, confirm, danger, move |app, _| app.then(then))
    }

    pub fn choice_list(title: &str, text: &str, choices: Vec<(String, Kind, Then)>) -> Dialog {
        let mut d = Dialog::new(title, Body::Text(text.into()));
        for (label, kind, then) in choices {
            d = d.choice(&label, kind, move |app, _| app.then(then));
        }
        d
    }

    pub fn info(title: &str, text: &str) -> Dialog {
        let mut d = Dialog::new(title, Body::Info(text.into())).width(560.0).no_cancel();
        d.choices.push(Choice { label: tr!("dialogs-close").into(), kind: Kind::Primary, then: Box::new(|_, _| {}), again: None });
        d
    }

    /// One text field (and maybe a second) and a confirm button.
    pub fn prompt(title: &str, label: &str, value: &str, confirm: &str, then: impl FnOnce(&mut App, &Values) + 'static) -> Dialog {
        Dialog::new(title, Body::Form { intro: String::new(), fields: vec![Field::new("value", label, FieldKind::Text)], grid: false })
            .text_value("value", value)
            .choice(confirm, Kind::Primary, then)
            .checked(|v| v.text("value").trim().is_empty().then(String::new))
    }

    pub fn form(title: &str, fields: Vec<Field>, confirm: &str, then: impl FnOnce(&mut App, &Values) + 'static) -> Dialog {
        Dialog::new(title, Body::Form { intro: String::new(), fields, grid: false }).choice(confirm, Kind::Primary, then)
    }
}

/// Continuations that come from places without access to closures over app state.
pub enum Then {
    Act(u64, Action),
    AddRemote(u64),
    OpenTerminal(u64),
}

/// What a system file dialog was opened for.
pub enum Pick {
    ScanRepositoryFolder,
    ImportEditorWorkspace,
    /// Fill this field of the open dialog.
    /// A dialog field (the dialog, by its token, and the field).
    Field(u64, String),
    /// Open the chosen folder as a repository.
    OpenRepo,
    /// Open the chosen repository in a window of its own.
    NewWindow,
    /// Locate a moved repository for this tab.
    Locate(u64),
    /// Apply a patch file to the tab's repository.
    ApplyPatch(u64),
    /// Save the given commits as a patch file.
    SavePatch(u64, Vec<String>),
    SaveFilePatch(u64, String, bool, bool),
    /// Clone these workspace repositories (by remote or path), or every missing one.
    WorkspaceClone(String, Option<Vec<String>>),
    /// Point a workspace repository at the chosen folder.
    WorkspaceLocate(String, String),
    /// Save a workspace's file.
    WorkspaceExport(String),
    /// Open a workspace file another GitCraft exported.
    WorkspaceImport,
    /// A preferences field.
    Pref(super::prefs_ui::Target),
}

fn license_options() -> Vec<(String, String)> {
    vec![
        (String::new(), tr!("dialogs-select").into()),
        ("copyright".into(), tr!("dialogs-license-copyright").into()),
        ("Apache-2.0".into(), tr!("dialogs-license-apache-2-0").into()),
        ("Artistic-2.0".into(), tr!("dialogs-license-artistic-2-0").into()),
        ("BSD-2-Clause".into(), tr!("dialogs-license-bsd-2-clause").into()),
        ("BSD-3-Clause".into(), tr!("dialogs-license-bsd-3-clause").into()),
        ("CC0-1.0".into(), tr!("dialogs-license-cc0-1-0").into()),
        ("EPL-1.0".into(), tr!("dialogs-license-epl-1-0").into()),
        ("EPL-2.0".into(), tr!("dialogs-license-epl-2-0").into()),
        ("AGPL-3.0".into(), tr!("dialogs-license-agpl-3-0").into()),
        ("GPL-2.0".into(), tr!("dialogs-license-gpl-2-0").into()),
        ("GPL-3.0".into(), tr!("dialogs-license-gpl-3-0").into()),
        ("LGPL-2.1".into(), tr!("dialogs-license-lgpl-2-1").into()),
        ("LGPL-3.0".into(), tr!("dialogs-license-lgpl-3-0").into()),
        ("ISC".into(), tr!("dialogs-license-isc").into()),
        ("MIT".into(), tr!("dialogs-license-mit").into()),
        ("MPL-2.0".into(), tr!("dialogs-license-mpl-2-0").into()),
        ("OSL-3.0".into(), tr!("dialogs-license-osl-3-0").into()),
        ("OFL-1.1".into(), tr!("dialogs-license-ofl-1-1").into()),
        ("Unlicense".into(), tr!("dialogs-license-unlicense").into()),
    ]
}

#[test]
fn license_choices_match_the_offline_catalog() {
    let choices = license_options();
    assert!(choices[0].0.is_empty());
    assert!(choices.iter().skip(1).map(|(id, _)| id.as_str()).eq(gitcraft_core::licenses::TEMPLATES.iter().map(|(id, _)| *id)));
}

impl App {
    /// Run a continuation.
    pub(crate) fn then(&mut self, then: Then) {
        match then {
            Then::Act(tab, action) => self.act(tab, action),
            Then::AddRemote(tab) => self.add_remote(tab),
            Then::OpenTerminal(tab) => self.open_terminal(tab),
        }
    }

    pub(crate) fn show_dialog(&mut self, dialog: Dialog) {
        self.dialog = Some(dialog);
    }

    /// Answers from the system file dialogs.
    pub(super) fn take_picks(&mut self) {
        for (then, answer) in self.pickers.take_answers() {
            match answer {
                craft_dialogs::Answer::Paths(mut paths) if !paths.is_empty() => {
                    let path = paths.swap_remove(0).to_string_lossy().into_owned();
                    self.picked(then, path);
                }
                craft_dialogs::Answer::Unavailable(why) => self.toast(false, tr!("dialogs-the-file-dialog-couldnt-be-shown", reason = why)),
                _ => {}
            }
        }
    }

    fn picked(&mut self, then: Pick, path: String) {
        match then {
            Pick::ScanRepositoryFolder => self.scan_repository_folder(path),
            Pick::ImportEditorWorkspace => self.preview_editor_workspace(path),
            // Only into the dialog that asked; one opened since gets nothing.
            Pick::Field(token, key) => {
                if let Some(d) = self.dialog.as_mut().filter(|d| d.token == token) {
                    d.values.0.insert(key, Value::Text(path));
                }
            }
            Pick::OpenRepo => self.open_repo_checked(&path),
            Pick::NewWindow => self.repository_window(&path),
            // The tab stays, with its retry controls, until the folder turns out to be a repository.
            Pick::Locate(tab) => self.spawn(move || match gitcraft_core::git::repo_root(std::path::Path::new(&path)) {
                Some(root) => super::Msg::Located { tab, path: root.to_string_lossy().into_owned() },
                None => super::Msg::Toast(false, tr!("dialogs-is-not-a-git-repository", path = path)),
            }),
            Pick::ApplyPatch(tab) => self.apply_patch_file(tab, path),
            Pick::SavePatch(tab, shas) => self.save_patch_to(tab, shas, path),
            Pick::SaveFilePatch(tab, file, staged, untracked) => self.save_file_patch_to(tab, file, staged, untracked, path),
            Pick::WorkspaceClone(id, identity) => self.clone_workspace_repos(&id, identity, &path),
            Pick::WorkspaceLocate(id, identity) => self.locate_workspace_repo(&id, &identity, &path),
            Pick::WorkspaceExport(id) => self.export_workspace_file(&id, &path),
            Pick::WorkspaceImport => self.import_workspace_file(&path),
            Pick::Pref(target) => {
                if let Some(p) = self.prefs.as_mut() {
                    p.buffers.clear();
                }
                self.set_pref(&target, serde_json::Value::String(path));
            }
        }
    }

    pub(crate) fn pick_folder(&mut self, title: &str, then: Pick) {
        self.pickers.ask(craft_dialogs::FileDialog::folder().title(title), then);
    }

    /// Open a folder as a repository after checking it is one.
    pub(crate) fn open_repo_checked(&mut self, path: &str) {
        let path = path.to_owned();
        self.spawn(move || match gitcraft_core::git::repo_root(std::path::Path::new(&path)) {
            Some(root) => super::Msg::OpenRepo(root.to_string_lossy().into_owned()),
            None => super::Msg::Toast(false, tr!("dialogs-is-not-a-git-repository", path = path)),
        });
    }

    /// File > Open Repo: straight to the system folder picker.
    pub(crate) fn open_repo_dialog(&mut self) {
        self.pick_folder(tr!("dialogs-open-a-git-repository"), Pick::OpenRepo);
    }

    /// File > Clone Repo.
    pub(crate) fn clone_dialog(&mut self, url: &str) {
        let folder = self.settings.string("defaultCloneFolder", "");
        let fields = vec![
            Field::new("dir", tr!("dialogs-where-to-clone-to"), FieldKind::Folder).placeholder(if cfg!(windows) { "C:\\Users\\you\\Projects" } else { "~/Projects" }),
            Field::new("url", tr!("dialogs-url"), FieldKind::Text).placeholder("https://github.com/owner/project.git").help(tr!("dialogs-clone-url-help")),
            Field::new("folder", tr!("dialogs-folder-name"), FieldKind::Text).placeholder(tr!("dialogs-suggested-from-the-repository-url")).help(tr!("dialogs-clone-folder-name-help")),
            Field::new("cloneFull", tr!("dialogs-destination"), FieldKind::Destination { suggest_from_url: true }).help(tr!("dialogs-clone-destination-help")),
            Field::new("submodules", tr!("dialogs-initialize-submodules"), FieldKind::Check).help(tr!("dialogs-clone-submodules-help")),
            Field::new("shallow", tr!("dialogs-shallow-clone"), FieldKind::Check).help(tr!("dialogs-clone-shallow-help")),
            Field::new("limit", tr!("dialogs-limit-history-by"), FieldKind::Select(vec![("depth".into(), tr!("dialogs-commit-depth").into()), ("since".into(), tr!("dialogs-since-date").into())])).when("shallow"),
            Field::new("depth", tr!("dialogs-depth"), FieldKind::Text).help(tr!("dialogs-how-many-commits-to-clone-from")).when("shallow"),
            Field::new("since", tr!("dialogs-since-date"), FieldKind::Text).placeholder("YYYY-MM-DD").help(tr!("dialogs-commits-older-than-this-date-will")).when("shallow"),
            Field::new("branch", tr!("dialogs-branch-to-clone"), FieldKind::Text).placeholder(tr!("dialogs-default-branch")).help(tr!("dialogs-the-default-branch-is-usually-main")).when("shallow"),
            Field::new("flags", tr!("dialogs-custom-flags"), FieldKind::Text).help(tr!("dialogs-any-additional-flags-for-git-clone")).when("shallow"),
            Field::new("blobless", tr!("dialogs-blobless-clone"), FieldKind::Check).help(tr!("dialogs-fetch-file-contents-as-git-needs")),
            Field::new("sparse", tr!("dialogs-sparse-checkout"), FieldKind::Check).help(tr!("dialogs-clone-sparse-help")),
            Field::new("paths", tr!("dialogs-paths-to-include"), FieldKind::Multiline(5)).placeholder(tr!("dialogs-sparse-paths-example")).help(tr!("dialogs-one-path-per-line-only-these")).when("sparse"),
        ];
        let mut sources: Vec<(String, String, bool)> = vec![("url".into(), tr!("dialogs-clone-with-url").into(), true)];
        sources.extend(SERVICE_SOURCES.iter().map(|(id, label)| (id.to_string(), label.to_string(), true)));
        let mut d = Dialog::new(tr!("dialogs-clone-a-repository"), Body::Form { intro: tr!("dialogs-clone-a-repo").into(), fields, grid: true })
            .width(780.0)
            .text_value("dir", &folder)
            .text_value("url", url)
            .flag_value("submodules", true)
            .text_value("limit", "depth")
            .text_value("depth", "1")
            .checked(|v| {
                if v.text("url").trim().is_empty() || v.text("dir").trim().is_empty() {
                    return Some(String::new());
                }
                let folder = v.text("folder");
                if !folder.trim().is_empty() && !gitcraft_core::session::valid_clone_folder(folder.trim()) {
                    return Some(tr!("dialogs-enter-a-single-folder-name-inside").into());
                }
                if v.flag("shallow") && v.text("limit") == "since" {
                    let since = v.text("since");
                    let valid = chrono::NaiveDate::parse_from_str(since.trim(), "%Y-%m-%d").ok();
                    return match valid {
                        None => Some(tr!("dialogs-enter-a-valid-date-in-yyyy").into()),
                        Some(d) if d > chrono::Local::now().date_naive() => Some(tr!("dialogs-date-cannot-be-in-the-future").into()),
                        _ => None,
                    };
                }
                if v.flag("shallow") && !v.text("depth").trim().parse::<u32>().is_ok_and(|depth| depth > 0) {
                    return Some(tr!("dialogs-enter-a-commit-depth-of-at").into());
                }
                None
            })
            .retry_choice(tr!("dialogs-clone-repository"), Kind::Primary, |app, v| app.start_clone(v));
        d.sidebar = Some((sources, "url".into()));
        d.clone_picker = Some(clone_picker::Picker::manual());
        d.stay_open = true;
        self.dialog = Some(d);
    }

    fn start_clone(&mut self, v: &Values) {
        let shallow = v.flag("shallow");
        let since_mode = v.text("limit") == "since";
        let sparse = v.flag("sparse");
        let options = gitcraft_core::session::CloneOptions {
            depth: (shallow && !since_mode).then(|| v.text("depth").trim().parse::<u32>().unwrap_or(1).max(1)),
            since: (shallow && since_mode).then(|| v.text("since").trim().to_owned()),
            branch: shallow.then(|| v.text("branch").trim().to_owned()).filter(|b| !b.is_empty()),
            custom_flags: shallow.then(|| v.text("flags").trim().to_owned()).filter(|b| !b.is_empty()),
            sparse: Some(sparse),
            sparse_paths: sparse.then(|| v.text("paths").lines().map(|l| l.trim().to_owned()).filter(|l| !l.is_empty()).collect()),
            blobless: Some(v.flag("blobless")),
            folder_name: Some(v.text("folder").trim().to_owned()).filter(|f| !f.is_empty()),
            initialize_submodules: Some(v.flag("submodules")),
        };
        let (url, dir) = (v.text("url"), v.text("dir"));
        let mut token = 0;
        if let Some(d) = self.dialog.as_mut() {
            d.busy = Some(tr!("dialogs-cloning").into());
            d.error = None;
            token = d.token;
        }
        self.busy = Some(tr!("dialogs-cloning").into());
        let engine = self.engine.clone();
        self.spawn(move || super::Msg::Cloned { token, dir: dir.clone(), result: gitcraft_core::session::clone_repo(&engine, &url, &dir, Some(options)) });
    }

    /// A clone finished. Only the Clone dialog that started it (`token`) closes or shows the
    /// error; when it is gone, the new repository opens anyway and an error is a notice.
    pub(crate) fn cloned(&mut self, token: u64, dir: String, result: Result<String, String>) {
        self.busy = None;
        let ours = self.dialog.as_ref().is_some_and(|d| d.token == token);
        match result {
            Ok(path) => {
                self.settings.set("defaultCloneFolder", dir);
                if ours {
                    self.dialog = None;
                }
                self.open_repo(&path);
                self.toast(true, tr!("dialogs-clone-finished"));
            }
            Err(e) => {
                if let Some(d) = self.dialog.as_mut().filter(|_| ours) {
                    d.busy = None;
                    let note = match super::repo::ssh_host_key_problem(&e) {
                        Some(true) => tr!("dialogs-ssh-host-key-changed-verify-the"),
                        Some(false) => tr!("dialogs-ssh-could-not-verify-the-host"),
                        None => "",
                    };
                    d.error = Some(format!("{note}{e}"));
                } else {
                    self.toast(false, e);
                }
            }
        }
    }

    /// File > Init Repo.
    pub(crate) fn init_dialog(&mut self) {
        let folder = self.settings.string("defaultCloneFolder", "");
        let branch = self.settings.string("defaultBranch", "main");
        let mut templates: Vec<(String, String)> = vec![(String::new(), tr!("dialogs-select").into())];
        templates.extend(gitcraft_core::manage::GITIGNORE_TEMPLATES.iter().map(|(n, _)| (n.to_string(), n.to_string())));
        let fields = vec![
            Field::new("name", tr!("dialogs-name"), FieldKind::Text).placeholder("my-project"),
            Field::new("dir", tr!("dialogs-initialize-in"), FieldKind::Folder),
            Field::new("full", tr!("dialogs-full-path"), FieldKind::Destination { suggest_from_url: false }),
            Field::new("branch", tr!("dialogs-default-branch-name"), FieldKind::Text).placeholder("main"),
            Field::new("ignore", tr!("dialogs-gitignore-template-optional"), FieldKind::Select(templates)),
            Field::new("license", tr!("dialogs-license-optional"), FieldKind::Select(license_options())),
            Field::new("lfs", tr!("dialogs-initialize-with-lfs"), FieldKind::Check),
            Field::new("readme", tr!("dialogs-add-a-readme"), FieldKind::Check),
        ];
        let mut sources: Vec<(String, String, bool)> = vec![("local".into(), tr!("dialogs-local-only").into(), true)];
        sources.extend(SERVICE_SOURCES.iter().map(|(id, label)| (id.to_string(), label.to_string(), true)));
        let mut d = Dialog::new(tr!("dialogs-initialize-a-repository"), Body::Form { intro: tr!("dialogs-initialize-a-repo").into(), fields, grid: true })
            .width(780.0)
            .text_value("dir", &folder)
            .text_value("branch", &branch)
            .checked(|v| (v.text("name").trim().is_empty() || v.text("dir").trim().is_empty()).then(String::new))
            .retry_choice(tr!("dialogs-create-repository"), Kind::Primary, move |app, v| {
                let options = gitcraft_core::manage::InitOptions {
                    branch: Some(v.text("branch")).filter(|b| !b.trim().is_empty()).unwrap_or_else(|| branch.clone()),
                    gitignore: Some(v.text("ignore")).filter(|i| !i.is_empty()).into_iter().collect(),
                    license: v.text("license"),
                    readme: v.flag("readme"),
                    lfs: v.flag("lfs"),
                };
                let engine = app.engine.clone();
                let (dir, name) = (v.text("dir"), v.text("name"));
                let Some(d) = app.dialog.as_mut() else { return };
                if d.blocked().is_some() { return; }
                let source = d.sidebar.as_ref().map(|(_, source)| source.as_str()).unwrap_or("local");
                let target = v.text("owner");
                let request = (source != "local").then(|| publishing::PublishRequest {
                    service: source.into(),
                    target: target.clone(),
                    name: name.trim().to_owned(),
                    description: if publishing::supports_description(source) { v.text("description").trim().to_owned() } else { String::new() },
                    visibility: v.text("visibility"),
                    remote: "origin".into(),
                    branch: String::new(),
                    head: String::new(),
                });
                d.busy = Some(tr!("dialogs-creating").into());
                d.error = None;
                let token = d.token;
                app.spawn(move || {
                    let result = match request {
                        Some(request) => publishing::initialize(&engine, dir.trim(), options, request),
                        None => gitcraft_core::session::init_repo(&engine, &dir, &name, Some(options)),
                    };
                    super::Msg::Initialized(token, result)
                });
            });
        d.sidebar = Some((sources, "local".into()));
        d.hosted_init = Some(HostedInit { source: "local".into(), ..Default::default() });
        d.stay_open = true;
        self.dialog = Some(d);
    }

    pub(crate) fn remote_dialog(&mut self, tab: u64) {
        let Some(view) = self.repo(tab).and_then(|repo| repo.view.as_ref()) else { return };
        let path = view.path.clone();
        let name = view.name.clone();
        let branch = view.data.head_branch.clone();
        let head = view.data.head_sha.clone();
        let remotes = view.data.remotes.clone();
        let default_remote = if remotes.iter().any(|name| name == "origin") { "publish" } else { "origin" };
        let fields = vec![
            Field::new("name", tr!("dialogs-remote-name"), FieldKind::Text),
            Field::new("url", tr!("dialogs-remote-url"), FieldKind::Text).placeholder("https://service.example/owner/project.git"),
        ];
        let mut sources = vec![("local".into(), tr!("dialogs-existing-url").into(), true)];
        sources.extend(SERVICE_SOURCES.iter().map(|(id, label)| (id.to_string(), label.to_string(), true)));
        let allow_publish = branch.is_some();
        let mut dialog = Dialog::new(tr!("dialogs-add-a-remote"), Body::Form { intro: String::new(), fields, grid: true })
            .width(760.0)
            .text_value("name", default_remote)
            .text_value("repository", &name)
            .checked(move |values| {
                let remote = values.text("name");
                if remote.trim().is_empty() {
                    return Some(String::new());
                }
                if remotes.iter().any(|name| name == remote.trim()) {
                    return Some(tr!("dialogs-choose-a-remote-name-that-is").into());
                }
                if values.flag("publishExisting") {
                    if !allow_publish {
                        return Some(tr!("dialogs-check-out-a-local-branch-before").into());
                    }
                    values.text("repository").trim().is_empty().then(String::new)
                } else {
                    values.text("url").trim().is_empty().then(String::new)
                }
            })
            .retry_choice(tr!("dialogs-attach-remote"), Kind::Primary, move |app, values| {
                let Some(dialog) = app.dialog.as_ref() else { return };
                if dialog.blocked().is_some() {
                    return;
                }
                let Some((_, source)) = dialog.sidebar.as_ref() else { return };
                let remote = values.text("name").trim().to_owned();
                if source == "local" {
                    app.act_from_ref_dialog(tab, Action::AddRemote { name: remote, url: values.text("url").trim().to_owned() });
                    return;
                }
                let Some(branch) = &branch else { return };
                let target = values.text("owner");
                let Some(destination) = dialog.hosted_init.as_ref().and_then(HostedInit::ready)
                    .and_then(|targets| targets.iter().find(|entry| entry.id == target))
                else { return };
                let request = publishing::PublishRequest {
                    service: source.clone(),
                    target,
                    name: values.text("repository").trim().to_owned(),
                    description: if publishing::supports_description(source) { values.text("description").trim().to_owned() } else { String::new() },
                    visibility: values.text("visibility"),
                    remote,
                    branch: branch.clone(),
                    head: head.clone(),
                };
                app.review_existing_publish(tab, &path, request, destination.label.clone());
            });
        dialog.sidebar = Some((sources, "local".into()));
        dialog.hosted_init = Some(HostedInit { source: "local".into(), publish_existing: true, ..Default::default() });
        dialog.stay_open = true;
        self.dialog = Some(dialog);
    }

    fn review_existing_publish(&mut self, tab: u64, path: &str, request: publishing::PublishRequest, destination: String) {
        let previous = self.dialog.take();
        let generation = self.init_targets.generation();
        let visibility = publishing::visibility_options(&request.service, &request.target)
            .iter().find(|(id, _)| *id == request.visibility).map_or(request.visibility.as_str(), |(_, name)| gitcraft_l10n::text(name));
        let reference = format!("refs/heads/{}", request.branch);
        let push = if request.head.is_empty() {
            tr!("dialogs-branch-initial-push-will-be-available", reference = reference)
        } else {
            tr!("dialogs-local-branch-commit-destination-branch", reference = reference, commit = request.head)
        };
        let provider = hosting::label(&request.service);
        let summary = tr!("dialogs-service-destination-repository-visibility-local", service = provider, destination = destination, name = request.name, visibility = visibility, remote = request.remote, branch = push);
        let path = path.to_owned();
        let label = if request.head.is_empty() { tr!("dialogs-create-and-attach") } else { tr!("dialogs-create-and-push") };
        let mut dialog = Dialog::new(tr!("dialogs-review-hosted-publishing"), Body::Info(summary)).width(590.0)
            .choice(tr!("dialogs-back"), Kind::Default, move |app, _| {
                app.dialog = previous;
                if app.init_targets.generation() != generation {
                    app.reset_hosted_dialog();
                }
            })
            .retry_choice(label, Kind::Primary, move |app, values| {
                let Some(dialog) = app.dialog.as_mut() else { return };
                let saved_url = values.text("createdUrl");
                // Resuming an already-created repository uses its recorded URL. A new
                // publish must still have the connection whose destination was reviewed.
                if saved_url.is_empty() && app.init_targets.generation() != generation {
                    dialog.error = Some(tr!("dialogs-hosted-publish-connection-changed").into());
                    return;
                }
                dialog.error = None;
                dialog.busy = Some(if saved_url.is_empty() { tr!("dialogs-creating-repository") } else { tr!("dialogs-connecting-remote") }.into());
                let token = dialog.token;
                let engine = app.engine.clone();
                let request = request.clone();
                let path = path.clone();
                app.spawn(move || {
                    let root = std::path::Path::new(&path);
                    let result = if saved_url.is_empty() {
                        publishing::publish(root, &request, &engine.jobs)
                    } else {
                        Ok(publishing::resume(root, &request, &saved_url, &engine.jobs))
                    };
                    super::Msg::Apply(Box::new(move |app| app.existing_publish_finished(tab, token, result)))
                });
            });
        dialog.stay_open = true;
        self.dialog = Some(dialog);
    }

    fn existing_publish_finished(&mut self, tab: u64, token: u64, result: Result<publishing::PublishResult, String>) {
        if result.is_ok() {
            self.load_repo(tab);
        }
        let Some(dialog) = self.dialog.as_mut().filter(|dialog| dialog.token == token) else { return };
        dialog.busy = None;
        match result {
            Err(error) => dialog.error = Some(error),
            Ok(result) if result.error.is_some() => {
                dialog.error = result.error;
                dialog.values.0.insert("createdUrl".into(), Value::Text(result.url));
                dialog.choices.retain(|choice| choice.label != tr!("dialogs-back"));
                if let Some(retry) = dialog.choices.first_mut() {
                    retry.label = tr!("dialogs-retry-connection-and-push").into();
                }
                dialog.cancel = Some(tr!("dialogs-close").into());
            }
            Ok(result) => {
                self.dialog = None;
                self.toast(true, if result.pushed { tr!("dialogs-repository-created-and-branch-pushed") } else { tr!("dialogs-repository-created-and-remote-attached") });
            }
        }
    }

    fn update_init_source(&mut self, dialog: &mut Dialog) {
        let Some(init) = &mut dialog.hosted_init else { return };
        let Some((_, source)) = &dialog.sidebar else { return };
        if init.publish_existing {
            let publish = source != "local";
            dialog.values.0.insert("publishExisting".into(), Value::Flag(publish));
            if let Some(choice) = dialog.choices.first_mut() {
                choice.label = if publish { tr!("dialogs-review-publishing") } else { tr!("dialogs-attach-remote") }.into();
            }
        }
        if init.source != *source {
            init.source = source.clone();
            init.reload();
            dialog.error = None;
            dialog.values.0.remove("owner");
            dialog.values.0.insert("visibility".into(), Value::Text("private".into()));
        }
        if source == "local" { return; }
        let selected = dialog.values.text("owner");
        let visibility = dialog.values.text("visibility");
        if !publishing::visibility_options(source, &selected).iter().any(|(id, _)| *id == visibility) {
            dialog.values.0.insert("visibility".into(), Value::Text("private".into()));
        }
        // A list read this session is shown at once, whatever this dialog asked before.
        if let Some(cached) = self.init_targets.get(source).cloned() {
            if init.targets != cached {
                init.targets = cached;
                // As a reply would, pick the one destination of a service that has only that.
                if let InitTargets::Ready(targets) = &init.targets
                    && let [target] = targets.as_slice()
                    && dialog.values.text("owner").is_empty()
                {
                    dialog.values.0.insert("owner".into(), Value::Text(target.id.clone()));
                }
            }
            return;
        }
        // One read per service at a time; a read that failed waits for Refresh (its request stays set).
        if init.request != 0 || dialog.busy.is_some() || self.init_targets.reading(source) {
            return;
        }
        let generation = self.init_targets.generation();
        let request = NEXT_TOKEN.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        init.request = request;
        self.init_targets.begin(source, request);
        let (token, service) = (dialog.token, source.clone());
        let disk = self.hosted_disk_generation(&service);
        self.spawn(move || {
            let disk_generation = disk.and_then(|reply| reply.recv_timeout(std::time::Duration::from_secs(1)).ok());
            let targets = match hosting::has_connection(&service).and_then(|connected| {
                if connected { publishing::targets(&service).map(Some) } else { Ok(None) }
            }) {
                Ok(Some(targets)) => InitTargets::Ready(targets),
                Ok(None) => InitTargets::Disconnected,
                Err(error) => InitTargets::Failed(error),
            };
            super::Msg::Apply(Box::new(move |app| {
                app.init_targets_loaded(&service, token, generation, request, disk_generation, targets);
            }))
        });
    }

    /// An Init destinations read for `service` came back: keep it for the session unless it
    /// failed or a connect or disconnect (an older generation) overtook it, and give it to the
    /// open dialog. As with a clone, only the dialog that asked (`token`) changes.
    fn init_targets_loaded(&mut self, service: &str, token: u64, generation: u64, request: u64, disk_generation: Option<hosted_disk::Generation>, targets: InitTargets) {
        if !self.init_targets.finish(service, generation, request) {
            return;
        }
        // The read also says whether the service's account is connected, which the sources badge
        // counts without a scan of its own.
        match &targets {
            InitTargets::Ready(_) => self.merge_dialog_connection(service, true),
            InitTargets::Disconnected => self.merge_dialog_connection(service, false),
            InitTargets::Failed(_) | InitTargets::Loading => {}
        }
        if let Some(cached) = targets.cached() {
            self.init_targets.insert(service, cached);
        }
        // The same answer is mirrored into the on-disk copy, where the preference asks for it.
        if let (Some(generation), InitTargets::Ready(targets)) = (disk_generation, &targets) {
            self.keep_hosted_targets(generation, service, targets);
        }
        if let Some(dialog) = self.dialog.as_mut().filter(|dialog| dialog.token == token)
            && let Some(init) = dialog.hosted_init.as_mut().filter(|init| init.request == request)
        {
            if let InitTargets::Ready(targets) = &targets
                && let [target] = targets.as_slice()
            {
                dialog.values.0.insert("owner".into(), Value::Text(target.id.clone()));
            }
            init.targets = targets;
        }
    }

    /// How long the dialogs keep their hosted lists, from Preferences > Experimental.
    pub(super) fn hosted_ttl(&self) -> hosted_cache::Ttl {
        hosted_cache::Ttl::of(&self.settings.string("hostedCacheTtl", "session"))
    }

    pub(super) fn refresh_init_connection(&mut self, service: &str) {
        // The Clone dialog reads the service again, and its cached list is out of date.
        self.clone_repos.remove(service);
        // So are the New/Init and Add Remote dialogs' cached destinations.
        self.init_targets.remove(service);
        // The on-disk copies of both go with them.
        self.forget_hosted(service);
        // The sources badge counts the accounts again rather than showing a stale connected count.
        self.reset_dialog_connections();
        if let Some(dialog) = &mut self.dialog {
            Self::reset_hosted_source(dialog, service);
        }
    }

    pub(super) fn reset_hosted_dialog(&mut self) {
        self.reset_dialog_connections();
        if let Some(dialog) = &mut self.dialog
            && let Some((_, source)) = &dialog.sidebar
            && !matches!(source.as_str(), "local" | "url")
        {
            let source = source.clone();
            Self::reset_hosted_source(dialog, &source);
        }
    }

    fn reset_hosted_source(dialog: &mut Dialog, service: &str) {
        if let Some(picker) = &mut dialog.clone_picker
            && picker.matches(service)
        {
            picker.reset(&mut dialog.values);
        }
        if let Some(init) = &mut dialog.hosted_init
            && init.source == service
        {
            dialog.values.0.remove("owner");
            init.reload();
        }
    }

    /// Scan the sidebar's hosting services for connected accounts, once per dialog, away from the
    /// window: the sources badge counts them. What the Integrations page already read is used as it
    /// is, and a picker or destinations read that answers first keeps the badge up to date cheaply.
    fn update_dialog_connections(&mut self, dialog: &mut Dialog) {
        let Some(sidebar) = &dialog.sidebar else { return };
        let services: Vec<String> = sidebar.0.iter().map(|(id, _, _)| id.clone())
            .filter(|id| id != "url" && id != "local").collect();
        if services.is_empty() || dialog.connections.is_some() || dialog.connections_request != 0 {
            return;
        }
        if let Some(Loaded::Ready(list)) = &self.prefs_data.statuses {
            let states: HashMap<String, bool> = services.iter().filter_map(|service| {
                list.iter().find(|status| &status.id == service).map(|status| (service.clone(), status.connected))
            }).collect();
            if states.len() == services.len() {
                dialog.connections = Some(states);
                return;
            }
        }
        let request = NEXT_TOKEN.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        dialog.connections_request = request;
        let token = dialog.token;
        self.spawn(move || {
            // One read per service, as the Integrations page does; a service whose account cannot
            // be looked up is simply not connected.
            let handles: Vec<_> = services.iter().map(|service| {
                let service = service.clone();
                std::thread::spawn(move || (service.clone(), hosting::has_connection(&service).unwrap_or(false)))
            }).collect();
            let mut states: HashMap<String, bool> = services.iter().map(|service| (service.clone(), false)).collect();
            for handle in handles {
                if let Ok((service, connected)) = handle.join() {
                    states.insert(service, connected);
                }
            }
            super::Msg::Apply(Box::new(move |app: &mut App| {
                let Some(dialog) = app.dialog.as_mut().filter(|d| d.token == token) else { return };
                if dialog.connections_request != request { return; }
                dialog.connections_request = 0;
                dialog.connections = Some(states);
            }))
        });
    }

    /// The accounts changed: the sources badge reads them again instead of showing a stale count.
    pub(super) fn reset_dialog_connections(&mut self) {
        if let Some(dialog) = &mut self.dialog {
            dialog.connections = None;
            dialog.connections_request = 0;
        }
    }

    /// A Clone read for `service` came back and shows whether its account is connected: fold it
    /// into the open dialog's badge without a scan.
    fn merge_dialog_connection(&mut self, service: &str, connected: bool) {
        let Some(dialog) = &mut self.dialog else { return };
        let Some(sidebar) = &dialog.sidebar else { return };
        if !sidebar.0.iter().any(|(id, _, _)| id == service) {
            return;
        }
        if let Some(states) = &mut dialog.connections {
            states.insert(service.to_owned(), connected);
        }
    }

    /// A repository was created. As with a clone, only the dialog that asked (`token`) changes.
    pub(crate) fn initialized(&mut self, token: u64, result: Result<gitcraft_core::manage::InitOutcome, String>) {
        let ours = self.dialog.as_ref().is_some_and(|d| d.token == token);
        match result {
            Ok(outcome) => {
                if ours {
                    self.dialog = None;
                }
                self.open_repo(&outcome.path);
                let ok = outcome.warning.is_none();
                self.toast(ok, outcome.warning.unwrap_or_else(|| tr!("dialogs-repository-created").into()));
            }
            Err(e) => match self.dialog.as_mut().filter(|_| ours) {
                Some(d) => {
                    d.busy = None;
                    d.error = Some(e);
                }
                None => self.toast(false, e),
            },
        }
    }

    /// Draw the open dialog, if any, over everything.
    pub(super) fn draw_dialog(&mut self, ctx: &egui::Context) {
        let Some(mut dialog) = self.dialog.take() else { return };
        let resuming = dialog.suspended_for_connection();
        if let Some(picker) = &mut dialog.clone_picker && picker.connecting {
            if self.prefs.is_some() {
                self.dialog = Some(dialog);
                return;
            }
            picker.connecting = false;
            picker.reset(&mut dialog.values);
        }
        self.update_clone_source(&mut dialog);
        self.update_dialog_connections(&mut dialog);
        if let Some(init) = &mut dialog.hosted_init {
            if init.connecting && self.prefs.is_some() {
                self.dialog = Some(dialog);
                return;
            }
            if init.connecting {
                init.connecting = false;
                dialog.values.0.remove("owner");
                init.reload();
            }
        }
        self.update_init_source(&mut dialog);
        let c = p();
        let screen = ctx.content_rect();
        let mut close = false;
        let mut chosen: Option<usize> = None;
        let mut browse: Option<(String, String)> = None;
        let mut connect = None;
        let mut reload_targets = false;
        let popup_was_open = egui::Popup::is_any_open(ctx);
        let shade_id = egui::Id::NULL.with("dialog_shade");
        let dialog_id = egui::Id::NULL.with("dialog");
        let shade_layer = egui::LayerId::new(egui::Order::Foreground, shade_id);
        let dialog_layer = egui::LayerId::new(egui::Order::Foreground, dialog_id);
        if dialog.first_frame {
            ctx.move_to_top(shade_layer);
        }
        // Select menus share the foreground order and must be able to sit above the form.
        ctx.set_sublayer(shade_layer, dialog_layer);
        // The dimmed window behind; a click on it closes the dialog, unless the dialog is busy.
        if widgets::overlay_scrim(ctx, shade_id).clicked() && dialog.busy.is_none() {
            close = true;
        }
        let width = dialog.width.min(screen.width() - 32.0);
        let left = screen.center().x - width / 2.0;
        let resizable_height = dialog.resizable_height;
        let stacked = dialog.sidebar.is_some() && width < 510.0;
        let top = screen.top() + if resizable_height.is_some() || stacked {
            (screen.height() * 0.04).clamp(8.0, 40.0)
        } else {
            (screen.height() * 0.18).min((screen.height() - 180.0).max(8.0))
        };
        let has_footer = dialog.cancel.is_some() || !dialog.choices.is_empty();
        let available_height = screen.bottom() - top - 8.0;
        let max_height = if stacked { available_height } else { (screen.height() * 0.75).max(180.0).min(available_height) };
        let token = dialog.token;
        let blocked = dialog.blocked();
        egui::Area::new(dialog_id).order(dialog_layer.order)
            .fixed_pos(pos2(left, top)).constrain(resizable_height.is_none()).show(ctx, |ui| {
            let frame = egui::Frame::new().fill(c.panel).stroke(Stroke::new(1.0, c.white(0.12))).corner_radius(CornerRadius::same(crate::app::theme::radius::XL)).shadow(egui::Shadow { offset: [0, 8], blur: 32, spread: 0, color: Color32::from_black_alpha(110) });
            frame.show(ui, |ui| {
                ui.set_width(width);
                if resizable_height.is_none() {
                    ui.set_max_height(max_height);
                }
                ui.spacing_mut().item_spacing = vec2(8.0, 0.0);
                let footer_height = if has_footer {
                    let labels = dialog.choices.iter().enumerate().rev().map(|(i, choice)| {
                        if dialog.busy.is_some() && i + 1 == dialog.choices.len() { dialog.busy.as_deref().unwrap_or_default() } else { choice.label.as_str() }
                    }).chain(dialog.cancel.as_deref());
                    footer_needed_height(ui, labels, width)
                } else {
                    0.0
                };
                // Header: the shared overlay line; the busy rule still gates its close click.
                let xr = widgets::overlay_header(ui, width, &dialog.title, tr!("dialogs-close"));
                if xr.clicked() && dialog.busy.is_none() {
                    close = true;
                }
                let body_height = (max_height - widgets::OVERLAY_HEAD - footer_height - 32.0).max(0.0);
                let sidebar_width = if stacked { width } else { 195.0 };
                let margin = if resizable_height.is_some() { 12 } else { 16 };
                // Beside the form, the source list runs the body's full height. The Clone and
                // New/Init dialogs (those with a `clone_picker` or `hosted_init`) keep one height
                // whatever they show, so switching sources or waiting for a list doesn't move the
                // dialog: the form scrolls when it is taller. The others match the form's height as
                // it was last frame, at least 320 px, and never taller than the dialog has room for.
                let body_height_id = egui::Id::NULL.with(("dialog_body_height", token));
                let last_body = ui.data(|data| data.get_temp::<f32>(body_height_id)).unwrap_or(0.0);
                let fixed_body = dialog.clone_picker.is_some() || dialog.hosted_init.is_some();
                let fixed_content = PICKER_BODY_HEIGHT.min(body_height);
                let sidebar_height = if stacked {
                    (body_height / 3.0).min(100.0)
                } else if fixed_body {
                    fixed_content + 2.0 * f32::from(margin)
                } else {
                    last_body.max(320.0).min(body_height)
                };
                let body_width = if dialog.sidebar.is_some() && !stacked {
                    width - sidebar_width - ui.spacing().item_spacing.x
                } else {
                    width
                };
                let body_height = if stacked { body_height - sidebar_height } else if fixed_body { fixed_content } else { body_height };
                let layout = if stacked { egui::Layout::top_down(egui::Align::Min) } else { egui::Layout::left_to_right(egui::Align::Min) };
                // The sources header above the source list: which actions the chosen source
                // offers, and the count the badge reads — how many of the sidebar's hosting
                // services have an account, once a background scan or a read has said so. Until
                // then the badge shows only the total rather than a wrong connected count.
                let busy = dialog.busy.is_some();
                let sources_header = dialog.sidebar.as_ref().and_then(|(_, source)| {
                    if let Some(init) = &dialog.hosted_init {
                        Some(init.header_actions(source, busy))
                    } else {
                        dialog.clone_picker.as_ref().map(|picker| picker.header_actions(source, busy))
                    }
                });
                let connections = dialog.connections.as_ref()
                    .map(|states| (states.values().filter(|connected| **connected).count(), states.len()));
                ui.with_layout(layout, |ui| {
                    if let Some((items, active)) = dialog.sidebar.as_mut() {
                        // Its own scroll area, so every source stays reachable when the dialog is short.
                        ui.vertical(|ui| {
                            ui.set_width(sidebar_width);
                            let list_height = (sidebar_height - if sources_header.is_some() { crate::app::theme::size::BAR } else { 0.0 }).max(0.0);
                            if let Some(actions) = sources_header {
                                let chosen = active.clone();
                                match sources::sidebar_header(ui, token, items, connections, actions) {
                                    Some(sources::Action::Connect) => connect = Some(chosen),
                                    Some(sources::Action::Refresh) => reload_targets = true,
                                    None => {}
                                }
                            }
                            egui::ScrollArea::vertical().id_salt(("sources", token)).min_scrolled_height(0.0).max_height(list_height).auto_shrink([false, false]).show(ui, |ui| {
                                let row_h = crate::app::theme::size::NAV_ROW;
                                let (side, _) = ui.allocate_exact_size(vec2(ui.available_width(), (items.len() as f32 * row_h + 8.0).max(list_height)), Sense::hover());
                                ui.painter().rect_filled(side, CornerRadius::ZERO, c.panel2);
                                ui.painter().line_segment([side.right_top(), side.right_bottom()], Stroke::new(1.0, c.line));
                                for (i, (id, label, enabled)) in items.iter().enumerate() {
                                    let row = Rect::from_min_size(pos2(side.left(), side.top() + 4.0 + i as f32 * row_h), vec2(side.width() - 1.0, row_h));
                                    let r = ui.add_enabled_ui(*enabled && dialog.busy.is_none(), |ui| {
                                        widgets::clickable(ui, row.shrink2(vec2(6.0, 1.0)), ui.scope_id().with(("source", i)), egui::Role::Tab, label, CornerRadius::same(crate::app::theme::radius::MD))
                                    }).inner;
                                    let on = active == id;
                                    widgets::nav_row_bg(ui, row, on, r.hovered() && *enabled);
                                    let fade = if *enabled { 1.0 } else { widgets::DISABLED };
                                    let icon = sources::icon(id);
                                    icons::paint(ui, Rect::from_min_size(pos2(row.left() + 16.0, row.center().y - 7.0), Vec2::splat(crate::app::theme::size::ICON)), icon, crate::app::theme::size::ICON, c.white(0.8).gamma_multiply(fade));
                                    let x = row.left() + 16.0 + crate::app::theme::size::ICON + crate::app::theme::space::SM;
                                    let ink = if on { c.white(1.0) } else { c.fg.gamma_multiply(fade) };
                                    let g = widgets::fit(ui, label, FontId::proportional(text::BODY), ink, row.right() - crate::app::theme::space::MD - x);
                                    ui.painter().galley(pos2(x, row.center().y - g.size().y / 2.0), g, ink);
                                    if r.clicked() {
                                        *active = id.clone();
                                    }
                                }
                            });
                        });
                    }
                    let body_rect = ui.vertical(|ui| {
                        ui.set_width(body_width);
                        egui::Frame::new().inner_margin(egui::Margin::same(margin)).show(ui, |ui| {
                            let draw_body = |ui: &mut Ui| {
                                ui.spacing_mut().item_spacing = vec2(8.0, 0.0);
                                let source = dialog.sidebar.as_ref().map(|(_, a)| a.clone()).unwrap_or_default();
                                if let Some(init) = dialog.hosted_init.as_ref().filter(|_| source != "local") {
                                    let status = if init.source == source { &init.targets } else { &InitTargets::Loading };
                                    let label = hosting::label(&source);
                                    if matches!(status, InitTargets::Loading) {
                                        // Waiting for the service: the activity arc with its
                                        // label, centred in the room the form has left, as the
                                        // Clone picker shows while its list loads.
                                        widgets::loading(ui, tr!("dialogs-fetching-data"));
                                        return;
                                    }
                                    let message = match status {
                                        InitTargets::Disconnected => Some(tr!("dialogs-connect-button-to-create-a", service = label)),
                                        InitTargets::Ready(targets) if targets.is_empty() => Some(tr!("dialogs-no-destinations-are-available-for-this").into()),
                                        InitTargets::Failed(error) => Some(error.clone()),
                                        _ => None,
                                    };
                                    if let Some(message) = message {
                                        // The service's name over the message, as the form's own
                                        // heading sits; Refresh and Connect sit in the sources
                                        // header above the list.
                                        sources::status_panel(ui, Some(label), &message);
                                        return;
                                    }
                                } else if let Some(picker) = &dialog.clone_picker {
                                    use clone_picker::State;
                                    if !picker.matches(&source) { return; }
                                    if picker.hosted() {
                                        let status = match &picker.state {
                                            State::Loading => Some(tr!("dialogs-fetching-data").to_owned()),
                                            State::Disconnected => Some(tr!("dialogs-connect-button-to-browse", service = hosting::label(&source))),
                                            State::Failed(error) => Some(error.clone()),
                                            State::Ready(repos) if repos.is_empty() => Some(tr!("dialogs-no-clone-repositories").to_owned()),
                                            State::Ready(_) => None,
                                        };
                                        if let Some(message) = &status {
                                            if matches!(picker.state, State::Loading) {
                                                // Waiting for the service: the activity arc with its
                                                // label, centred in the room the form has left.
                                                widgets::loading(ui, message);
                                            } else {
                                                sources::status_panel(ui, None, message);
                                            }
                                        }
                                        if status.is_some() { return; }
                                    }
                                }
                                if let Body::Custom(draw) = &mut dialog.body {
                                    if draw(self, ui) {
                                        close = true;
                                    }
                                } else {
                                    if dialog.stay_open && dialog.busy.is_some() {
                                        ui.disable();
                                    }
                                    body(ui, &mut dialog, &mut browse, &mut chosen);
                                }
                                if let Some(e) = &dialog.error {
                                    ui.add_space(crate::app::theme::space::SM);
                                    ui.add(egui::Label::new(RichText::new(e).size(text::SMALL).color(REMOVED)).wrap());
                                }
                                if let Some(reason) = blocked.as_ref().filter(|r| !r.is_empty()) {
                                    ui.add_space(crate::app::theme::space::SM);
                                    ui.label(RichText::new(reason).size(text::SMALL).color(REMOVED));
                                }
                            };
                            if let Some(height) = resizable_height {
                                let max_height = (screen.bottom() - top - 40.0 - 2.0 * f32::from(margin)
                                    - footer_height - 12.0).max(1.0);
                                let width = ui.available_width();
                                egui::Resize::default().id_salt(("dialog_body", token))
                                    .resizable([false, true]).with_stroke(false)
                                    .default_size(vec2(width, height))
                                    .min_size(vec2(width, 280.0_f32.min(max_height)))
                                    .max_size(vec2(width, max_height))
                                    .show(ui, |ui| ui.push_id(token, draw_body).inner);
                            } else {
                                egui::ScrollArea::vertical().id_salt(("body", token)).min_scrolled_height(0.0).max_height(body_height).auto_shrink([false, true]).show(ui, draw_body);
                            }
                        });
                    }).response.rect;
                    // The source list matches the form's height on the next frame.
                    ui.data_mut(|data| data.insert_temp(body_height_id, body_rect.height()));
                });
                // Footer.
                if has_footer {
                    ui.add_space(0.0);
                    let (foot, _) = ui.allocate_exact_size(vec2(width, footer_height), Sense::hover());
                    #[cfg(test)]
                    ui.data_mut(|d| d.insert_temp(egui::Id::NULL.with("dialog_footer"), foot));
                    let mut row = ui.new_child(egui::UiBuilder::new().max_rect(Rect::from_min_max(pos2(foot.left() + 16.0, foot.top() + 8.0), pos2(foot.right() - 16.0, foot.bottom() - 8.0))).layout(egui::Layout::right_to_left(egui::Align::Min).with_main_wrap(true)));
                    row.spacing_mut().item_spacing = vec2(8.0, 8.0);
                    let running = dialog.busy.is_some();
                    for i in (0..dialog.choices.len()).rev() {
                        let ch = &dialog.choices[i];
                        let full = if running && i == dialog.choices.len() - 1 { dialog.busy.clone().unwrap_or_default() } else { ch.label.clone() };
                        let label = fit_button_label(&row, &full, width - 32.0);
                        let enabled = !running && (blocked.is_none() || ch.kind != Kind::Primary);
                        let response = widgets::button_labeled(&mut row, ch.kind, None, &label, &full, crate::app::theme::size::CONTROL, enabled);
                        let response = if label == full { response } else { response.tip(&full) };
                        if response.clicked() {
                            chosen = Some(i);
                        }
                    }
                    if let Some(cancel) = &dialog.cancel {
                        let label = fit_button_label(&row, cancel, width - 32.0);
                        let response = widgets::button_labeled(&mut row, Kind::Default, None, &label, cancel, crate::app::theme::size::CONTROL, !running);
                        let response = if label == *cancel { response } else { response.tip(cancel) };
                        if response.clicked() {
                            close = true;
                        }
                    }
                }
            });
        });
        if !resuming && !popup_was_open && dialog.busy.is_none() && ctx.input(|i| i.key_pressed(egui::Key::Escape)) {
            close = true;
        }
        if dialog.first_frame {
            dialog.first_frame = false;
        }
        if let Some(service) = connect {
            if let Some(picker) = &mut dialog.clone_picker {
                picker.connecting = true;
            }
            if let Some(init) = &mut dialog.hosted_init {
                init.connecting = true;
            }
            self.dialog = Some(dialog);
            self.open_prefs(Some("integrations"));
            if let Some(prefs) = &mut self.prefs {
                prefs.service = service;
            }
            return;
        }
        if reload_targets && let Some(picker) = &mut dialog.clone_picker {
            // Refresh reads the service again: the session cache for it is out of date.
            if let Some((_, source)) = &dialog.sidebar {
                self.clone_repos.remove(source);
            }
            picker.reset(&mut dialog.values);
            dialog.error = None;
        }
        if reload_targets
            && let Some(init) = &mut dialog.hosted_init {
                // Refresh reads the destinations again: the session cache for the service is out of date.
                if let Some((_, source)) = &dialog.sidebar {
                    self.init_targets.remove(source);
                }
                init.reload();
            }
        // Both on-disk copies for the service go with the session ones.
        if reload_targets && let Some((_, source)) = &dialog.sidebar {
            self.forget_hosted(source);
        }
        if let Some((pick, i)) = dialog.picked.take() {
            pick(self, i);
            return;
        }
        if let Some((key, title)) = browse {
            self.dialog = Some(dialog);
            let token = self.dialog.as_ref().map_or(0, |d| d.token);
            self.pick_folder(&title, Pick::Field(token, key));
            return;
        }
        if let Some(i) = chosen {
            let stay = dialog.stay_open;
            let choice = dialog.choices.remove(i);
            let values = dialog.values.clone();
            if stay {
                // Put the choice back: off while the work runs (`busy`), and ready again after a failure.
                let then: OnSubmit = match choice.again.clone() {
                    Some(again) => Box::new(move |app, v| again(app, v)),
                    None => Box::new(|_, _| {}),
                };
                dialog.choices.insert(i, Choice { label: choice.label.clone(), kind: choice.kind, then, again: choice.again.clone() });
                self.dialog = Some(dialog);
            }
            (choice.then)(self, &values);
            return;
        }
        if close {
            return;
        }
        self.update_init_source(&mut dialog);
        self.update_clone_source(&mut dialog);
        self.update_clone_suggestion(&mut dialog);
        self.dialog = Some(dialog);
    }

    fn update_clone_suggestion(&mut self, dialog: &mut Dialog) {
        if !matches!(&dialog.body, Body::Form { fields, .. } if fields.iter().any(|field|
            matches!(field.kind, FieldKind::Destination { suggest_from_url: true })))
        {
            return;
        }
        let url = dialog.values.text("url").trim().to_owned();
        let parent = dialog.values.text("dir");
        if url.is_empty() || parent.trim().is_empty() || !dialog.values.text("folder").trim().is_empty() {
            dialog.clone_suggestion = None;
            return;
        }
        if dialog.clone_suggestion.as_ref().is_some_and(|current| current.url == url && current.parent == parent) {
            return;
        }
        let token = dialog.token;
        let request = super::unique_id();
        dialog.clone_suggestion = Some(CloneSuggestion { url: url.clone(), parent: parent.clone(), request, folder: None });
        self.spawn(move || {
            let folder = gitcraft_core::session::suggest_clone_folder(&url, &parent);
            super::Msg::Apply(Box::new(move |app| {
                if let Some(suggestion) = app.dialog.as_mut().filter(|dialog| dialog.token == token)
                    .and_then(|dialog| dialog.clone_suggestion.as_mut()).filter(|suggestion| suggestion.request == request)
                {
                    suggestion.folder = Some(folder);
                }
            }))
        });
    }
}

/// Width of a footer button with `label`, as `widgets::button` draws it.
fn footer_button_width(ui: &Ui, label: &str) -> f32 {
    let text = ui.painter().layout_no_wrap(label.to_owned(), FontId::proportional(text::BODY), Color32::WHITE).size().x;
    text + 24.0
}

/// `label` cut with … so its button fits `available`; the full label belongs in a tooltip.
pub(super) fn fit_button_label(ui: &Ui, label: &str, available: f32) -> String {
    if footer_button_width(ui, label) <= available {
        return label.to_owned();
    }
    let max_text = (available - 24.0).max(0.0);
    let mut kept: Vec<char> = label.chars().collect();
    while !kept.is_empty() {
        kept.pop();
        let candidate = format!("{}…", kept.iter().collect::<String>().trim_end());
        if ui.painter().layout_no_wrap(candidate.clone(), FontId::proportional(text::BODY), Color32::WHITE).size().x <= max_text {
            return candidate;
        }
    }
    "…".into()
}

/// Room the footer needs for `labels`, which wrap within `width` like the buttons do.
fn footer_needed_height<'a>(ui: &Ui, labels: impl Iterator<Item = &'a str>, width: f32) -> f32 {
    let available = (width - 32.0).max(1.0);
    let mut used = 0.0;
    let mut rows = 1;
    for label in labels {
        let button = footer_button_width(ui, label).min(available);
        if used > 0.0 && used + 8.0 + button > available {
            rows += 1;
            used = button;
        } else {
            used += (if used > 0.0 { 8.0 } else { 0.0 }) + button;
        }
    }
    16.0 + rows as f32 * 28.0 + (rows - 1) as f32 * 8.0
}

/// The dialog's body: text, a form, or a list. Enter in a text field presses the last button.
fn body(ui: &mut Ui, dialog: &mut Dialog, browse: &mut Option<(String, String)>, chosen: &mut Option<usize>) {
    let c = p();
    let first = dialog.first_frame;
    let last = dialog.choices.len().checked_sub(1);
    if let Body::Pick { hint, filter, rows, button, on_pick } = &mut dialog.body {
        let w = ui.available_width();
        let r = widgets::field(ui, filter, hint, w, crate::app::theme::size::CONTROL, crate::app::theme::text::BODY);
        if first {
            r.request_focus();
        }
        ui.add_space(crate::app::theme::space::MD);
        let q = filter.trim().to_lowercase();
        let mut shown = 0;
        for (i, (title, detail)) in rows.iter().enumerate() {
            if !q.is_empty() && !title.to_lowercase().contains(&q) && !detail.to_lowercase().contains(&q) {
                continue;
            }
            shown += 1;
            ui.horizontal(|ui| {
                ui.vertical(|ui| {
                    ui.set_width(w - 150.0);
                    ui.add(egui::Label::new(RichText::new(title).size(text::BODY).color(c.fg)).truncate());
                    ui.add(egui::Label::new(RichText::new(detail).size(text::CODE).color(c.fg3).monospace()).truncate());
                });
                ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                    if widgets::small(ui, Kind::Default, button).clicked() {
                        dialog.picked = Some((on_pick.clone(), i));
                    }
                });
            });
            ui.add_space(crate::app::theme::space::XS);
            let (line, _) = ui.allocate_exact_size(vec2(w, 1.0), Sense::hover());
            ui.painter().rect_filled(line, CornerRadius::ZERO, c.white(0.08));
            ui.add_space(crate::app::theme::space::XS);
        }
        if shown == 0 {
            ui.label(RichText::new(tr!("dialogs-no-matching-entries")).size(text::BODY).color(c.fg3));
        }
        return;
    }
    match &dialog.body {
        Body::Pick { .. } | Body::Custom(_) => {}
        Body::Mono(text) => {
            let mut t = text.clone();
            ui.add(egui::TextEdit::multiline(&mut t).font(FontId::monospace(text::CODE)).frame(egui::Frame::NONE).desired_width(f32::INFINITY));
        }
        Body::Text(text) => {
            ui.add(egui::Label::new(RichText::new(text).size(text::BODY).color(c.fg)).wrap());
        }
        Body::Info(text) => {
            let mut t = text.clone();
            ui.add(egui::TextEdit::multiline(&mut t).font(FontId::proportional(text::BODY)).frame(egui::Frame::NONE).desired_width(f32::INFINITY).interactive(true));
        }
        Body::Form { intro, fields, grid } => {
            if !intro.is_empty() {
                ui.label(RichText::new(intro).font(crate::app::fonts::semibold(text::TITLE)).color(c.white(1.0)));
                ui.add_space(crate::app::theme::space::MD);
            }
            let grid = *grid && ui.available_width() >= 420.0;
            let mut fields = fields.clone();
            if let Some(init) = dialog.hosted_init.as_ref().filter(|init| init.publish_existing) {
                let text = if init.source == "local" {
                    tr!("dialogs-attach-an-existing-repository")
                } else {
                    fields.retain(|field| field.key != "url");
                    fields.insert(0, Field::new("repository", tr!("dialogs-repository-name"), FieldKind::Text));
                    tr!("dialogs-create-a-hosted-repository")
                };
                ui.label(RichText::new(text).font(crate::app::fonts::semibold(text::TITLE)).color(c.white(1.0)));
                ui.add_space(crate::app::theme::space::MD);
            }
            if let Some(init) = &dialog.hosted_init
                && let Some(targets) = init.ready()
                && dialog.sidebar.as_ref().is_some_and(|(_, source)| *source == init.source)
            {
                let destination = match init.source.as_str() {
                    "bitbucket" => tr!("dialogs-workspace"),
                    "azure" | "azure-server" | "bitbucket-server" => tr!("dialogs-project"),
                    _ => tr!("dialogs-owner"),
                };
                let mut choices = vec![(String::new(), tr!("dialogs-select-2").into())];
                choices.extend(targets.iter().map(|target| (target.id.clone(), target.label.clone())));
                let visibility = publishing::visibility_options(&init.source, &dialog.values.text("owner"));
                let mut hosted_fields = vec![
                    Field::new("owner", destination, FieldKind::Select(choices)),
                    Field::new("visibility", tr!("dialogs-visibility"), FieldKind::Select(visibility.iter().map(|(id, label)| (id.to_string(), gitcraft_l10n::text(label).to_string())).collect())),
                ];
                if publishing::supports_description(&init.source) {
                    hosted_fields.push(Field::new("description", tr!("dialogs-description-optional"), FieldKind::Text));
                }
                fields.splice(1..1, hosted_fields);
            }
            if dialog.clone_picker.as_ref().is_some_and(clone_picker::Picker::hosted)
                && let Some(field) = fields.iter_mut().find(|f| f.key == "url") {
                field.label = tr!("dialogs-repository-to-clone").into();
            }
            let mut focus_done = !first;
            let mut options_labelled = false;
            for f in &fields {
                if let Some(when) = &f.when
                    && !dialog.values.flag(when)
                {
                    continue;
                }
                // Clone's depth / since fields follow the "Limit history by" choice.
                if (f.key == "depth" && dialog.values.text("limit") == "since") || (f.key == "since" && dialog.values.text("limit") != "since") {
                    continue;
                }
                let mut submit = false;
                let mut row = |ui: &mut Ui, values: &mut Values| {
                    let width = ui.available_width();
                    if f.key == "url" && let Some(picker) = dialog.clone_picker.as_mut().filter(|p| p.hosted()) {
                        picker.draw(ui, values, width);
                        return;
                    }
                    match &f.kind {
                        FieldKind::Text | FieldKind::Password | FieldKind::Folder => {
                            let mut text = values.text(&f.key);
                            // Browse sits a gap after the field, and the pair ends where the other fields end.
                            let gap = crate::app::theme::space::SM;
                            let browse_w = if matches!(f.kind, FieldKind::Folder) {
                                widgets::button_width(ui, Some(Icon::FolderOpen), tr!("dialogs-browse"), crate::app::theme::size::CONTROL) + gap
                            } else {
                                0.0
                            };
                            ui.horizontal(|ui| {
                                ui.spacing_mut().item_spacing.x = gap;
                                let id = ui.scope_id().with(("field", &f.key));
                                let r = widgets::masked_field(ui, id, &mut text, &f.placeholder, (width - browse_w).max(16.0), crate::app::theme::size::CONTROL, text::BODY, matches!(f.kind, FieldKind::Password));
                                if matches!(f.kind, FieldKind::Folder) && !text.is_empty() {
                                    r.clone().tip(&text);
                                }
                                if !focus_done {
                                    r.request_focus();
                                    focus_done = true;
                                }
                                if r.lost_focus() && ui.input(|i| i.key_pressed(egui::Key::Enter)) {
                                    submit = true;
                                }
                                // Flush with the right edge of the fields above and below.
                                if browse_w > 0.0 && ui.with_layout(egui::Layout::right_to_left(egui::Align::Center), |ui| {
                                    widgets::button(ui, Kind::Default, Some(Icon::FolderOpen), tr!("dialogs-browse"), crate::app::theme::size::CONTROL, true).tip(tr!("dialogs-browse-for-a-folder"))
                                }).inner.clicked() {
                                    *browse = Some((f.key.clone(), f.label.clone()));
                                }
                            });
                            values.0.insert(f.key.clone(), Value::Text(text));
                        }
                        FieldKind::Multiline(rows) => {
                            let mut text = values.text(&f.key);
widgets::text_area(ui, &mut text, &f.placeholder, width, *rows, true);
                            values.0.insert(f.key.clone(), Value::Text(text));
                        }
                        FieldKind::Check => {
                            let mut on = values.flag(&f.key);
                            // One control line tall, so the box is level with the grid label beside it.
                            // In a grid the checks are one Options group, each named beside its box.
                            ui.allocate_ui_with_layout(vec2(width, crate::app::theme::size::CONTROL), egui::Layout::left_to_right(egui::Align::Center), |ui| {
                                let r = widgets::checkbox(ui, &mut on, &f.label, crate::app::theme::text::BODY);
                                if !f.help.is_empty() {
                                    r.tip(&f.help);
                                }
                            });
                            values.0.insert(f.key.clone(), Value::Flag(on));
                        }
                        FieldKind::Select(options) => {
                            let mut current = values.text(&f.key);
                            let shown = options.iter().find(|(v, _)| *v == current).map(|(_, l)| l.clone()).unwrap_or_default();
                            // Long choices (branch names) can be cut off: the full text shows under the pointer.
                            let combo = crate::app::widgets::combo(("select", &f.key)).selected_text(shown.clone()).width(width).show_ui(ui, |ui| {
                                for (value, label) in options {
                                    ui.selectable_value(&mut current, value.clone(), label).tip(label);
                                }
                            });
                            if !shown.is_empty() {
                                combo.response.tip(shown);
                            }
                            values.0.insert(f.key.clone(), Value::Text(current));
                        }
                        FieldKind::Destination { suggest_from_url } => {
                            let dir = values.text("dir");
                            let folder = if *suggest_from_url {
                                let typed = values.text("folder");
                                if typed.trim().is_empty() {
                                    let url = values.text("url");
                                    if url.trim().is_empty() || dir.trim().is_empty() {
                                        Ok(String::new())
                                    } else {
                                        dialog.clone_suggestion.as_ref()
                                            .filter(|suggestion| suggestion.url == url.trim() && suggestion.parent == dir)
                                            .and_then(|suggestion| suggestion.folder.clone())
                                            .unwrap_or_else(|| Err(tr!("dialogs-checking-destination").into()))
                                    }
                                } else {
                                    Ok(typed.trim().to_owned())
                                }
                            } else {
                                Ok(values.text("name").trim().to_owned())
                            };
                            let text = folder.map(|folder| std::path::Path::new(&dir).join(folder).to_string_lossy().into_owned())
                                .unwrap_or_else(|error| error);
                            // A read-only well: where the repository will be, with a folder mark. It is
                            // the path the person checks before cloning, so it reads as data, not a note.
                            let empty = dir.trim().is_empty();
                            // One separator throughout, as the system writes paths.
                            let text = if cfg!(windows) { text.replace('/', "\\") } else { text };
                            let display = if empty { tr!("dialogs-choose-a-parent-folder") } else { &text };
                            let (rect, response) = ui.allocate_exact_size(vec2(width, crate::app::theme::size::CONTROL), Sense::hover());
                            response.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Label, true, display));
                            ui.painter().rect(rect, CornerRadius::same(crate::app::theme::radius::MD), c.white(0.04), Stroke::new(1.0, c.line), egui::StrokeKind::Inside);
                            let pad = crate::app::theme::space::SM;
                            let icon_size = crate::app::theme::size::ICON;
                            let icon_rect = Rect::from_min_size(pos2(rect.left() + pad, rect.center().y - icon_size / 2.0), Vec2::splat(icon_size));
                            icons::paint(ui, icon_rect, Icon::Folder, icon_size, if empty { c.fg3 } else { crate::app::theme::ACCENT });
                            let x = icon_rect.right() + pad;
                            let room = rect.right() - pad - x;
                            let galley = if empty {
                                widgets::fit(ui, display, FontId::proportional(text::BODY), c.fg3, room)
                            } else {
                                widgets::fit_path(ui, display, FontId::monospace(text::CODE), c.fg, room)
                            };
                            ui.painter().galley(pos2(x, rect.center().y - galley.size().y / 2.0), galley, c.fg);
                            response.tip(display);
                        }
                    }
                    if f.key == "depth" && !values.text("depth").trim().parse::<u32>().is_ok_and(|depth| depth > 0) {
                        ui.add_space(2.0);
                        ui.label(RichText::new(tr!("dialogs-enter-a-commit-depth-of-at")).size(text::CAPTION).color(REMOVED));
                    } else if !f.help.is_empty() {
                        ui.add_space(2.0);
                        ui.horizontal(|ui| {
                            // Under a check, the help starts where its label starts.
                            if matches!(f.kind, FieldKind::Check) {
                                ui.add_space(crate::app::theme::size::CHECK + ui.spacing().icon_spacing);
                            }
                            ui.add(egui::Label::new(RichText::new(&f.help).size(text::CAPTION).color(c.fg2)).wrap());
                        });
                    }
                };
                // The checks share one grid label, Options, over the first of them.
                let grid_label = match &f.kind {
                    FieldKind::Check if std::mem::replace(&mut options_labelled, true) => String::new(),
                    FieldKind::Check => tr!("dialogs-options").to_owned(),
                    _ => f.label.clone(),
                };
                if grid {
                    ui.horizontal_top(|ui| {
                        // The label is centred on the first control line; a wrapped label grows downwards.
                        let galley = ui.painter().layout(grid_label, FontId::proportional(text::SMALL), c.fg, 130.0);
                        let first_line = galley.rows.first().map_or(galley.size().y, |row| row.height());
                        let top = ((crate::app::theme::size::CONTROL - first_line) / 2.0).max(0.0);
                        let (label_rect, _) = ui.allocate_exact_size(vec2(130.0, (galley.size().y + top).max(crate::app::theme::size::CONTROL)), Sense::hover());
                        ui.painter().galley(pos2(label_rect.right() - galley.size().x, label_rect.top() + top), galley, c.fg);
                        ui.add_space(crate::app::theme::space::MD);
                        ui.vertical(|ui| {
                            ui.spacing_mut().interact_size.y = crate::app::theme::size::CONTROL;
                            row(ui, &mut dialog.values);
                        });
                    });
                } else {
                    if !matches!(f.kind, FieldKind::Check) {
                        ui.label(RichText::new(&f.label).size(text::SMALL).color(c.fg2));
                        ui.add_space(crate::app::theme::space::XS);
                    }
                    row(ui, &mut dialog.values);
                }
                ui.add_space(crate::app::theme::space::MD);
                // Checked against the values as edited this frame, not as they were before the key press.
                if submit && dialog.busy.is_none() && dialog.blocked().is_none() {
                    *chosen = last;
                }
            }
        }
    }
}

#[test]
fn headless_repository_dialog_keeps_select_options_above_the_form() {
    let ctx = egui::Context::default();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    app.dialog = Some(Dialog::form(
        "Clone", vec![Field::new("limit", "Limit history by", FieldKind::Select(vec![
            ("depth".into(), "Commit depth".into()), ("since".into(), "Since date".into()),
        ]))], "Clone Repository", |_, _| {},
    ).text_value("limit", "depth"));
    let render = |app: &mut App, events| {
        let mut output = ctx.run_ui(egui::RawInput {
            screen_rect: Some(Rect::from_min_size(egui::Pos2::ZERO, vec2(800.0, 500.0))), events,
            ..Default::default()
        }, |_| app.draw_dialog(&ctx));
        output.textures_delta.clear();
        output.shapes
    };
    let position = |shapes: &[egui::epaint::ClippedShape], label: &str| {
        shapes.iter().find_map(|shape| match &shape.shape {
            egui::Shape::Text(text) if text.galley.text() == label => Some(text.visual_bounding_rect().center()),
            _ => None,
        }).expect("choice is painted")
    };
    let mouse = |pos, pressed| egui::Event::PointerButton {
        pos, button: egui::PointerButton::Primary, pressed, modifiers: egui::Modifiers::NONE,
    };
    render(&mut app, vec![]);
    let options = position(&render(&mut app, vec![]), "Commit depth");
    render(&mut app, vec![egui::Event::PointerMoved(options), mouse(options, true)]);
    render(&mut app, vec![mouse(options, false)]);
    let since = position(&render(&mut app, vec![]), "Since date");
    render(&mut app, vec![egui::Event::PointerMoved(since), mouse(since, true)]);
    render(&mut app, vec![mouse(since, false)]);
    assert_eq!(app.dialog.as_ref().unwrap().values.text("limit"), "since");
}

#[test]
fn headless_repository_dialogs_keep_the_form_beside_the_sidebar() {
    let ctx = egui::Context::default();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut settings = crate::settings::Store::in_memory();
    settings.set("defaultCloneFolder", "C:/Projects/Repositories/Example parent folder");
    let mut app = App::new(&cc, super::StartOptions::default(), settings);
    for size in [vec2(1920.0, 1033.0), vec2(760.0, 520.0), vec2(390.0, 410.0)] {
        for (init, source, intro, submit) in [
            (true, "Local Only", "Initialize a Repo", "Create Repository"),
            (false, "Clone with URL", "Clone a Repo", "Clone Repository"),
        ] {
            if init { app.init_dialog(); } else { app.clone_dialog("https://example.invalid/project.git"); }
            // A scan marker keeps the renders below from reading the accounts in the background.
            app.dialog.as_mut().unwrap().connections_request = 1;
            if !init {
                app.dialog.as_mut().unwrap().values.0.insert("shallow".into(), Value::Flag(true));
            }
            let screen = Rect::from_min_size(egui::Pos2::ZERO, size);
            for frame in 0..3 {
                let mut output = ctx.run_ui(egui::RawInput { screen_rect: Some(screen), ..Default::default() }, |_| app.draw_dialog(&ctx));
                output.textures_delta.clear();
                if frame < 2 { continue; }
                let text = |label: &str| output.shapes.iter().find_map(|shape| match &shape.shape {
                    egui::Shape::Text(t) if t.galley.text() == label && shape.clip_rect.contains_rect(t.visual_bounding_rect()) => Some(t),
                    _ => None,
                }).unwrap_or_else(|| panic!("{label} must be fully visible at {size:?}"));
                assert_eq!(text(intro).galley.rows.len(), 1, "the heading must have room to fit");
                if size.x > 510.0 {
                    assert!(text(intro).pos.x - text(source).pos.x > 130.0, "the form must have a separate column");
                    assert!(text("Browse").pos.x - text(intro).pos.x > 280.0, "the directory field must have room before Browse");
                } else {
                    assert!(text(intro).pos.y > text(source).pos.y, "the form must stack below the source list");
                    assert!(text("Browse").pos.x - text(intro).pos.x > 180.0);
                }
                assert!(text(submit).pos.y > text("Browse").pos.y);
            }
        }
    }
}

#[test]
fn headless_sources_badge_counts_connected_services_once_known() {
    let ctx = egui::Context::default();
    ctx.enable_accesskit();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    app.clone_dialog("");
    {
        let d = app.dialog.as_mut().unwrap();
        // A scan marker keeps the renders below from reading the accounts in the background.
        d.connections_request = 1;
    }
    let render = |app: &mut App, events| {
        let mut output = ctx.run_ui(
            egui::RawInput { screen_rect: Some(Rect::from_min_size(egui::Pos2::ZERO, vec2(1160.0, 860.0))), events, ..Default::default() },
            |_| app.draw_dialog(&ctx),
        );
        output.textures_delta.clear();
        output
    };
    // A first frame warms the context up; it paints nothing of the dialog yet.
    render(&mut app, Vec::new());
    // Until the counts are known, the badge shows only how many services there are.
    let output = render(&mut app, Vec::new());
    assert!(output.shapes.iter().any(|shape| matches!(&shape.shape, egui::Shape::Text(t) if t.galley.text() == "11")), "the badge shows the service count alone");
    // Once known, the badge reads "connected/total" and says so to a screen reader.
    {
        let d = app.dialog.as_mut().unwrap();
        let mut states: HashMap<String, bool> = SERVICE_SOURCES.iter().map(|(id, _)| (id.to_string(), false)).collect();
        for id in ["github", "gitlab", "codeberg"] {
            states.insert(id.into(), true);
        }
        d.connections = Some(states);
    }
    let output = render(&mut app, Vec::new());
    assert!(output.shapes.iter().any(|shape| matches!(&shape.shape, egui::Shape::Text(t) if t.galley.text() == "3/11")), "the badge counts the connected services");
    let tip = tr!("dialogs-sources-connected-tooltip", connected = 3, total = 11);
    assert!(
        output.platform_output.accesskit_update.expect("accessibility tree").nodes.iter()
            .any(|(_, node)| node.role() == egui::Role::Label
                && [node.label(), node.value()].contains(&Some(tip.as_str()))),
        "the badge is announced with its count"
    );
}

/// One destination, as a small service answers.
#[cfg(test)]
fn one_target() -> InitTargets {
    InitTargets::Ready(vec![publishing::Target { id: "org:team".into(), label: "Team".into() }])
}

#[test]
fn a_cached_list_fills_the_destinations_without_a_new_request() {
    let (mut app, _ctx) = init_app("github");
    app.init_targets.insert("github", one_target());
    let mut d = app.dialog.take().unwrap();
    app.update_init_source(&mut d);
    {
        let init = d.hosted_init.as_ref().unwrap();
        assert_eq!(init.targets, one_target(), "the cache filled the destinations");
        assert_eq!(init.request, 0, "the cache answers without a request");
    }
    assert_eq!(d.values.text("owner"), "org:team", "the one destination is picked, as a reply would");
    assert!(!app.init_targets.reading("github"));
    // The frames after it keep reading from the cache instead of asking the service again.
    app.update_init_source(&mut d);
    assert_eq!(d.hosted_init.as_ref().unwrap().request, 0);
    assert!(!app.init_targets.reading("github"));
}

#[test]
fn a_failed_destinations_read_is_never_cached_or_retried_on_its_own() {
    let (mut app, _ctx) = init_app("github");
    // A read marker keeps the switch below from asking the service.
    app.init_targets.begin("github", 42);
    let mut d = app.dialog.take().unwrap();
    app.update_init_source(&mut d);
    let token = d.token;
    // A read for the dialog is in flight.
    d.hosted_init.as_mut().unwrap().request = 42;
    app.update_init_source(&mut d);
    assert!(app.init_targets.reading("github"));
    // The read fails.
    app.dialog = Some(d);
    app.init_targets_loaded("github", token, app.init_targets.generation(), 42, None, InitTargets::Failed("offline".into()));
    let mut d = app.dialog.take().unwrap();
    assert!(!app.init_targets.get("github").is_some(), "failures are never cached");
    assert!(!app.init_targets.reading("github"), "the failed read released its place");
    assert!(matches!(d.hosted_init.as_ref().unwrap().targets, InitTargets::Failed(_)));
    // The dialog does not start another read by itself; only Refresh does.
    app.update_init_source(&mut d);
    assert_eq!(d.hosted_init.as_ref().unwrap().request, 42, "the failed read keeps its request");
    assert!(!app.init_targets.reading("github"));
}

#[test]
fn refresh_and_connection_events_forget_one_cached_destinations_list() {
    let (mut app, _ctx) = init_app("github");
    app.init_targets.insert("github", one_target());
    app.init_targets.insert("gitlab", InitTargets::Disconnected);
    app.refresh_init_connection("gitlab");
    assert!(!app.init_targets.get("gitlab").is_some());
    assert!(app.init_targets.get("github").is_some(), "only that service is forgotten");
    app.refresh_init_connection("github");
    assert!(!app.init_targets.get("github").is_some());
    // The open dialog's chosen source reads again.
    let init = app.dialog.as_ref().unwrap().hosted_init.as_ref().unwrap();
    assert!(matches!(init.targets, InitTargets::Loading) && init.request == 0);
}

#[test]
fn a_connection_change_clears_every_cached_destinations_list() {
    let (mut app, _ctx) = init_app("github");
    app.init_targets.insert("github", InitTargets::Disconnected);
    app.init_targets.insert("gitlab", one_target());
    app.init_targets.begin("azure", 3);
    let generation = app.init_targets.generation();
    app.hosting_changed();
    assert!(
        !app.init_targets.get("github").is_some() && !app.init_targets.get("gitlab").is_some(),
        "the whole cache is cleared"
    );
    assert_ne!(app.init_targets.generation(), generation, "reads in flight are now of an older generation");
    // The read that was running when the accounts changed cannot refill the cache.
    app.init_targets_loaded("azure", 0, generation, 3, None, one_target());
    assert!(!app.init_targets.get("azure").is_some());
    assert!(!app.init_targets.reading("azure"), "the stale read released its place");
    // A read of the new generation is kept.
    app.init_targets.begin("gitlab", 4);
    app.init_targets_loaded("gitlab", 0, app.init_targets.generation(), 4, None, InitTargets::Disconnected);
    assert!(matches!(app.init_targets.get("gitlab"), Some(InitTargets::Disconnected)));
}

#[test]
fn changing_a_configured_host_retires_the_open_dialogs_destinations() {
    let (mut app, _) = init_app("gitlab-self");
    app.settings.set("integrations", serde_json::json!({"gitlabHost": "old.example.com"}));
    app.sync_backend();
    let mut dialog = app.dialog.take().unwrap();
    app.init_targets.insert("gitlab-self", one_target());
    app.update_init_source(&mut dialog);
    assert_eq!(dialog.values.text("owner"), "org:team");
    app.dialog = Some(dialog);

    let previous = app.init_targets.generation();
    app.settings.set("integrations", serde_json::json!({"gitlabHost": "new.example.com"}));
    app.sync_backend();

    assert_ne!(app.init_targets.generation(), previous);
    assert!(app.init_targets.get("gitlab-self").is_none());
    let dialog = app.dialog.as_ref().unwrap();
    assert!(dialog.values.text("owner").is_empty());
    assert!(matches!(dialog.hosted_init.as_ref().unwrap().targets, InitTargets::Loading));
}

/// An app with the New/Init dialog open and `source` chosen, as a click on the sidebar row would.
#[cfg(test)]
fn init_app(source: &str) -> (App, egui::Context) {
    let ctx = egui::Context::default();
    ctx.enable_accesskit();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    app.init_dialog();
    let mut d = app.dialog.take().unwrap();
    d.sidebar.as_mut().unwrap().1 = source.into();
    // A scan marker keeps the renders below from reading the accounts in the background.
    d.connections_request = 1;
    app.dialog = Some(d);
    (app, ctx)
}

/// Renders the open dialog and returns its accessibility tree.
#[cfg(test)]
fn render_dialog_tree(
    app: &mut App,
    ctx: &egui::Context,
    events: Vec<egui::Event>,
) -> Vec<(egui::accesskit::NodeId, egui::accesskit::Node)> {
    let mut out = ctx.run_ui(
        egui::RawInput {
            screen_rect: Some(Rect::from_min_size(egui::Pos2::ZERO, vec2(1160.0, 860.0))),
            events,
            ..Default::default()
        },
        |_| app.draw_dialog(ctx),
    );
    out.textures_delta.clear();
    out.platform_output.accesskit_update.expect("accessibility tree").nodes
}

/// Clicks the accessible control named `label`.
#[cfg(test)]
fn click_dialog_at(app: &mut App, ctx: &egui::Context, tree: &[(egui::accesskit::NodeId, egui::accesskit::Node)], label: &str) {
    let (_, node) = tree.iter().find(|(_, node)| node.label() == Some(label))
        .unwrap_or_else(|| panic!("no accessible control named {label}"));
    let bounds = node.bounds().expect("control bounds");
    let pos = pos2(((bounds.x0 + bounds.x1) / 2.0) as f32, ((bounds.y0 + bounds.y1) / 2.0) as f32);
    let button = |pressed| egui::Event::PointerButton {
        pos, button: egui::PointerButton::Primary, pressed, modifiers: egui::Modifiers::NONE,
    };
    render_dialog_tree(app, ctx, vec![egui::Event::PointerMoved(pos), button(true)]);
    render_dialog_tree(app, ctx, vec![button(false)]);
}

#[test]
fn headless_hosted_create_prompts_for_connection_and_requires_a_destination() {
    let ctx = egui::Context::default();
    ctx.enable_accesskit();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut settings = crate::settings::Store::in_memory();
    settings.set("defaultCloneFolder", "/tmp/projects");
    let mut app = App::new(&cc, super::StartOptions::default(), settings);
    let screen = Rect::from_min_size(egui::Pos2::ZERO, vec2(1024.0, 768.0));
    let render = |app: &mut App, events| {
        let mut output = ctx.run_ui(
            egui::RawInput { screen_rect: Some(screen), events, ..Default::default() },
            |_| app.draw_dialog(&ctx),
        );
        output.textures_delta.clear();
        output.platform_output.accesskit_update.expect("accessibility tree").nodes
    };
    let click_at = |app: &mut App, tree: &[(egui::accesskit::NodeId, egui::accesskit::Node)], label: &str| {
        let (_, node) = tree.iter().find(|(_, node)| node.label() == Some(label))
            .unwrap_or_else(|| panic!("no accessible control named {label}"));
        let bounds = node.bounds().expect("control bounds");
        let pos = pos2(((bounds.x0 + bounds.x1) / 2.0) as f32, ((bounds.y0 + bounds.y1) / 2.0) as f32);
        let button = |pressed| egui::Event::PointerButton {
            pos, button: egui::PointerButton::Primary, pressed, modifiers: egui::Modifiers::NONE,
        };
        render(app, vec![egui::Event::PointerMoved(pos), button(true)]);
        render(app, vec![button(false)]);
    };
    app.init_dialog();
    let dialog = app.dialog.as_mut().unwrap();
    // A scan marker keeps the renders below from reading the accounts in the background.
    dialog.connections_request = 1;
    dialog.values.0.insert("name".into(), Value::Text("draft-project".into()));
    dialog.sidebar.as_mut().unwrap().1 = "github".into();
    dialog.hosted_init = Some(HostedInit {
        source: "github".into(), request: 1, targets: InitTargets::Disconnected, ..Default::default()
    });
    assert!(dialog.blocked().is_some());
    // A first frame warms the context up; it paints nothing of the dialog yet.
    render(&mut app, Vec::new());
    let tree = render(&mut app, Vec::new());
    click_at(&mut app, &tree, tr!("dialogs-connect-account"));
    assert_eq!(app.prefs.as_ref().unwrap().section, "integrations");
    assert_eq!(app.prefs.as_ref().unwrap().service, "github");
    let dialog = app.dialog.as_mut().unwrap();
    assert!(dialog.suspended_for_connection());
    assert_eq!(dialog.values.text("name"), "draft-project");
    assert_eq!(dialog.values.text("dir"), "/tmp/projects");

    let hosted = dialog.hosted_init.as_mut().unwrap();
    hosted.connecting = false;
    hosted.targets = InitTargets::Ready(vec![publishing::Target { id: "org:team".into(), label: "Team".into() }]);
    assert!(dialog.blocked().is_some());
    dialog.values.0.insert("owner".into(), Value::Text("org:team".into()));
    assert_eq!(dialog.values.text("visibility"), "private");
    assert!(dialog.blocked().is_none());
}

#[test]
fn the_sources_header_shows_actions_for_hosted_sources_only() {
    let (mut app, ctx) = init_app("github");
    {
        let d = app.dialog.as_mut().unwrap();
        let init = d.hosted_init.as_mut().unwrap();
        init.source = "github".into();
        init.request = 1;
        init.targets = InitTargets::Disconnected;
    }
    // A read marker keeps the renders below from asking the service.
    app.init_targets.begin("github", 777);
    let refresh = tr!("dialogs-refresh-repositories");
    let connect = tr!("dialogs-connect-account");
    // A first frame warms the context up; it paints nothing of the dialog yet.
    render_dialog_tree(&mut app, &ctx, Vec::new());
    let tree = render_dialog_tree(&mut app, &ctx, Vec::new());
    assert!(tree.iter().any(|(_, node)| node.label() == Some(connect)), "a disconnected source offers connecting in the header");
    assert!(!tree.iter().any(|(_, node)| node.label() == Some(refresh)), "there is no list to refresh while disconnected");
    // Connecting opens Integrations and keeps the dialog's values.
    click_dialog_at(&mut app, &ctx, &tree, connect);
    assert_eq!(app.prefs.as_ref().unwrap().section, "integrations");
    assert_eq!(app.prefs.as_ref().unwrap().service, "github");
    assert!(app.dialog.as_ref().unwrap().suspended_for_connection());
    // With destinations ready, Refresh sits in the header too, and Connect reads Manage Connection.
    {
        let d = app.dialog.as_mut().unwrap();
        let init = d.hosted_init.as_mut().unwrap();
        init.connecting = false;
        init.targets = one_target();
    }
    let tree = render_dialog_tree(&mut app, &ctx, Vec::new());
    assert!(tree.iter().any(|(_, node)| node.label() == Some(refresh)), "a read list can be refreshed");
    assert!(tree.iter().any(|(_, node)| node.label() == Some(tr!("dialogs-manage-connection"))));
    // Refresh forgets the cached destinations and reads them again.
    click_dialog_at(&mut app, &ctx, &tree, refresh);
    assert!(!app.init_targets.get("github").is_some(), "refresh forgets the service");
    {
        let init = app.dialog.as_ref().unwrap().hosted_init.as_ref().unwrap();
        assert!(matches!(init.targets, InitTargets::Loading) && init.request == 0);
    }
    assert!(app.init_targets.reading("github"), "no second read started");
    // A fresh dialog on the local source: the header stays, with no actions in it. (The badge is
    // hover-only and only reaches the accessibility tree when its tip changes, so the header's
    // presence is read from what is painted, and the buttons from the tree.)
    let (mut app, ctx) = init_app("local");
    render_dialog_tree(&mut app, &ctx, Vec::new());
    let tree = render_dialog_tree(&mut app, &ctx, Vec::new());
    let output = ctx.run_ui(
        egui::RawInput { screen_rect: Some(Rect::from_min_size(egui::Pos2::ZERO, vec2(1160.0, 860.0))), ..Default::default() },
        |_| app.draw_dialog(&ctx),
    );
    assert!(
        output.shapes.iter().any(|shape| matches!(&shape.shape, egui::Shape::Text(t) if t.galley.text() == tr!("dialogs-sources"))),
        "the header is still there"
    );
    assert!(!tree.iter().any(|(_, node)| node.label() == Some(refresh)
        || node.label() == Some(connect)
        || node.label() == Some(tr!("dialogs-manage-connection"))));
    assert!(!tree.iter().any(|(_, node)| node.label() == Some(refresh)
        || node.label() == Some(connect)
        || node.label() == Some(tr!("dialogs-manage-connection"))));
}

/// While the destinations load, the New Repository dialog shows the same labelled, centred
/// indicator as the Clone picker ("Fetching data…" under the arc), not a plain message.
#[test]
fn headless_init_dialog_loading_paints_the_centred_fetching_indicator() {
    let ctx = egui::Context::default();
    ctx.enable_accesskit();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    app.init_dialog();
    let dialog = app.dialog.as_mut().unwrap();
    // A scan marker and a request marker keep the renders below from reading the service in the
    // background, so the destinations stay Loading.
    dialog.connections_request = 1;
    dialog.sidebar.as_mut().unwrap().1 = "github".into();
    dialog.hosted_init = Some(HostedInit { source: "github".into(), request: 1, ..Default::default() });
    let label = tr!("dialogs-fetching-data");
    let render = |app: &mut App| {
        let mut out = ctx.run_ui(
            egui::RawInput { screen_rect: Some(Rect::from_min_size(egui::Pos2::ZERO, vec2(1160.0, 860.0))), ..Default::default() },
            |_| app.draw_dialog(&ctx),
        );
        out.textures_delta.clear();
        let text = out.shapes.iter().filter_map(|shape| match &shape.shape {
            egui::Shape::Text(t) => Some((t.galley.text().to_owned(), t.visual_bounding_rect())),
            _ => None,
        }).collect::<Vec<_>>();
        let nodes = out.platform_output.accesskit_update.expect("accessibility tree").nodes;
        (text, nodes)
    };
    // A first frame warms the context up; it paints nothing of the dialog yet.
    render(&mut app);
    let (text, nodes) = render(&mut app);
    let painted = text.iter().find(|(t, _)| t == label)
        .unwrap_or_else(|| panic!("the fetching label is painted under the arc")).1;
    let indicator = &nodes.iter()
        .find(|(_, node)| node.role() == egui::Role::ProgressIndicator && node.label() == Some(label))
        .unwrap_or_else(|| panic!("the loading label is announced to screen readers")).1;
    // The indicator centres itself in the form's room: it spans that column (not the 195 px
    // sidebar), and the label sits on its middle line, hanging under the arc.
    let bounds = indicator.bounds().expect("indicator bounds");
    assert!((bounds.x1 - bounds.x0) as f32 > 300.0, "the indicator fills the form column, not the sidebar");
    let bounds_center_x = ((bounds.x0 + bounds.x1) / 2.0) as f32;
    assert!(
        (painted.center().x - bounds_center_x).abs() < 1.0,
        "the label sits on the indicator's middle line"
    );
    assert!(!text.iter().any(|(t, _)| t == "Loading destinations…"), "the old plain message is gone");
}

/// The form's heading starts at the same y for every source, so switching sources doesn't move it.
#[test]
fn headless_the_init_form_intro_starts_at_the_same_y_for_every_source() {
    let (mut app, ctx) = init_app("local");
    // A cached list for github fills the destinations without asking the service.
    app.init_targets.insert("github", one_target());
    let intro = tr!("dialogs-initialize-a-repo");
    let texts = |app: &mut App, ctx: &egui::Context| {
        let mut out = ctx.run_ui(
            egui::RawInput { screen_rect: Some(Rect::from_min_size(egui::Pos2::ZERO, vec2(1160.0, 860.0))), ..Default::default() },
            |_| app.draw_dialog(ctx),
        );
        out.textures_delta.clear();
        out.shapes.iter().filter_map(|shape| match &shape.shape {
            egui::Shape::Text(t) if shape.clip_rect.contains_rect(t.visual_bounding_rect()) => Some((t.galley.text().to_owned(), t.visual_bounding_rect())),
            _ => None,
        }).collect::<Vec<_>>()
    };
    let top = |texts: &[(String, egui::Rect)]| {
        texts.iter().find(|(t, _)| t == intro).map(|(_, r)| r.top())
            .unwrap_or_else(|| panic!("the form's heading is painted"))
    };
    // A first frame warms the context up; it paints nothing of the dialog yet.
    texts(&mut app, &ctx);
    let local = top(&texts(&mut app, &ctx));
    app.dialog.as_mut().unwrap().sidebar.as_mut().unwrap().1 = "github".into();
    texts(&mut app, &ctx);
    let github = top(&texts(&mut app, &ctx));
    assert_eq!(local, github, "the heading starts at the same height for every source");
}

#[test]
fn hosted_remote_review_pins_the_destination_and_reuses_the_form() {
    let ctx = egui::Context::default();
    let cc = eframe::CreationContext::_new_kittest(ctx);
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    let mut repo = super::repo::RepoTab::new("/fixture");
    let sha = "a".repeat(40);
    repo.view = Some(gitcraft_core::session::RepoView {
        path: "/fixture".into(),
        name: "sample-project".into(),
        data: gitcraft_core::git::RepoData {
            head_branch: Some("feature/demo".into()),
            head_sha: sha.clone(),
            remotes: vec!["origin".into()],
            ..Default::default()
        },
        graph: Default::default(),
        history_cursor: None,
        undo: Default::default(),
    });
    app.repos.insert(1, repo);
    app.remote_dialog(1);
    let mut dialog = app.dialog.take().unwrap();
    assert_eq!(dialog.values.text("name"), "publish");
    assert!(dialog.blocked().is_some());
    dialog.sidebar.as_mut().unwrap().1 = "github".into();
    let hosted = dialog.hosted_init.as_mut().unwrap();
    hosted.source = "github".into();
    hosted.request = 1;
    hosted.targets = InitTargets::Ready(vec![publishing::Target { id: "org:team".into(), label: "Team".into() }]);
    app.update_init_source(&mut dialog);
    dialog.values.0.insert("owner".into(), Value::Text("org:team".into()));
    dialog.values.0.insert("visibility".into(), Value::Text("private".into()));
    assert!(dialog.blocked().is_none());
    let submit = dialog.choices[0].again.clone().unwrap();
    let values = dialog.values.clone();
    app.dialog = Some(dialog);
    submit(&mut app, &values);

    let mut review = app.dialog.take().unwrap();
    let Body::Info(summary) = &review.body else { panic!("expected a read-only publishing review") };
    assert!(summary.contains("Destination  Team"));
    assert!(summary.contains("Repository  sample-project"));
    assert!(summary.contains("Visibility  Private"));
    assert!(summary.contains("Local branch  refs/heads/feature/demo"));
    assert!(summary.contains("Destination branch  refs/heads/feature/demo"));
    assert!(summary.contains(&sha));
    let back = review.choices.remove(0);
    (back.then)(&mut app, &Values::default());
    let dialog = app.dialog.as_ref().unwrap();
    assert_eq!(dialog.values.text("owner"), "org:team");
    assert_eq!(dialog.values.text("repository"), "sample-project");
    assert_eq!(dialog.values.text("name"), "publish");

    // A different connection invalidates a pending review and the form it saved.
    let values = dialog.values.clone();
    submit(&mut app, &values);
    app.hosting_changed();
    let review = app.dialog.as_ref().unwrap();
    let publish = review.choices[1].again.clone().unwrap();
    publish(&mut app, &Values::default());
    let mut review = app.dialog.take().unwrap();
    assert_eq!(review.error.as_deref(), Some(tr!("dialogs-hosted-publish-connection-changed")));
    assert!(review.busy.is_none(), "the rejected review never starts a publish");
    let back = review.choices.remove(0);
    (back.then)(&mut app, &Values::default());
    let dialog = app.dialog.as_ref().unwrap();
    assert!(dialog.values.text("owner").is_empty());
    assert_eq!(dialog.values.text("repository"), "sample-project");
}

#[test]
fn headless_short_dialog_does_not_constrain_the_next_body() {
    let ctx = egui::Context::default();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    let screen = Rect::from_min_size(egui::Pos2::ZERO, vec2(760.0, 520.0));
    let render = |app: &mut App| {
        let mut output = ctx.run_ui(egui::RawInput { screen_rect: Some(screen), ..Default::default() }, |_| app.draw_dialog(&ctx));
        output.textures_delta.clear();
        output.shapes
    };
    let bodies = [
        Body::Form { intro: "Fixture content".into(), fields: vec![Field::new("fixture", "Notes", FieldKind::Multiline(6))], grid: false },
        Body::Info("Fixture content".into()),
        Body::Mono("Fixture content".into()),
        Body::Pick { hint: "Filter".into(), filter: String::new(), rows: vec![("Fixture content".into(), "Details".into())], button: "Open".into(), on_pick: std::rc::Rc::new(|_, _| {}) },
    ];
    for body in bodies {
        app.dialog = Some(Dialog::new("Short dialog", Body::Text("Short body".into())).no_cancel());
        render(&mut app);
        render(&mut app);
        app.dialog = Some(Dialog::new("Longer dialog", body).choice("Continue", Kind::Primary, |_, _| {}));
        let shapes = render(&mut app);
        for label in ["Fixture content", "Cancel", "Continue"] {
            assert!(shapes.iter().any(|s| matches!(&s.shape, egui::Shape::Text(t) if t.galley.text() == label && s.clip_rect.contains_rect(t.visual_bounding_rect()))), "{label} is clipped");
        }
    }
}

#[test]
fn headless_long_choices_wrap_inside_the_dialog() {
    let ctx = egui::Context::default();
    let cc = eframe::CreationContext::_new_kittest(ctx.clone());
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    let screen = Rect::from_min_size(egui::Pos2::ZERO, vec2(760.0, 520.0));
    let width = 440.0;
    let labels = [
        "Merge feature/a-very-long-branch-name into main",
        "Rebase feature/a-very-long-branch-name onto main",
        "Merge main into feature/a-very-long-branch-name",
        "Fast-forward main to feature/a-very-long-branch-name",
        "Start a pull request from feature/a-very-long-branch-name into main",
        "Push",
    ];
    let mut d = Dialog::new("Choose what to do with feature/a-very-long-branch-name and main", Body::Text("Choose an action.".into())).width(width);
    for label in labels {
        d = d.choice(label, Kind::Default, |_, _| {});
    }
    app.dialog = Some(d);
    let mut shapes = Vec::new();
    for _ in 0..3 {
        let mut output = ctx.run_ui(egui::RawInput { screen_rect: Some(screen), ..Default::default() }, |_| app.draw_dialog(&ctx));
        output.textures_delta.clear();
        shapes = output.shapes;
    }
    let left = screen.center().x - width / 2.0 + 1.0;
    let right = screen.center().x + width / 2.0 - 1.0;
    let footer: Rect = ctx.data(|d| d.get_temp(egui::Id::NULL.with("dialog_footer"))).expect("footer rect");
    let mut found = vec![false; labels.len()];
    let mut cancel_seen = false;
    let mut title_seen = false;
    let mut rows = std::collections::BTreeSet::new();
    for shape in &shapes {
        let egui::Shape::Text(t) = &shape.shape else { continue };
        let text = t.galley.text();
        if text.starts_with("Choose what to do") {
            let rect = t.visual_bounding_rect();
            assert!(rect.left() >= left && rect.right() <= right, "the title is outside the dialog: {rect:?}");
            assert!(rect.top() >= screen.top() && rect.bottom() <= screen.bottom(), "the title is outside the screen: {rect:?}");
            title_seen = true;
            continue;
        }
        let shown = text.trim_end_matches('…');
        let choice = if text == "Cancel" { Some(labels.len()) } else { labels.iter().position(|label| label.starts_with(shown)) };
        if let Some(i) = choice {
            assert!(!found.get(i).copied().unwrap_or(cancel_seen), "{text} matched more than once");
            if i == labels.len() { cancel_seen = true } else { found[i] = true }
            let rect = t.visual_bounding_rect();
            let button = Rect::from_min_max(pos2(rect.left() - 12.0, rect.center().y - 14.0), pos2(rect.right() + 12.0, rect.center().y + 14.0));
            assert!(button.left() >= left && button.right() <= right, "{text} button is outside the dialog: {button:?}");
            assert!(button.top() >= screen.top() && button.bottom() <= screen.bottom(), "{text} button is outside the screen: {button:?}");
            assert!(footer.contains_rect(button), "{text} button {button:?} is outside the footer {footer:?}");
            rows.insert(button.top().round() as i32);
        }
    }
    assert!(title_seen, "the title must be drawn");
    assert!(found.iter().all(|seen| *seen), "every choice must be drawn");
    assert!(cancel_seen, "Cancel must be drawn");
    assert!(rows.len() > 1, "mixed short and long choices must wrap onto more than one row");
}

/// Where a repository can come from: the left list of the Clone and Init dialogs.
pub const SERVICE_SOURCES: [(&str, &str); 11] = [
    ("github", "GitHub.com"),
    ("github-enterprise", "GitHub Enterprise Server"),
    ("gitlab", "GitLab.com"),
    ("gitlab-self", "GitLab (Self-Managed)"),
    ("bitbucket", "Bitbucket.org"),
    ("bitbucket-server", "Bitbucket Data Center"),
    ("azure", "Azure DevOps"),
    ("azure-server", "Azure DevOps Server"),
    ("gitea", "Gitea"),
    ("forgejo", "Forgejo (Self-Hosted)"),
    ("codeberg", "Codeberg"),
];

