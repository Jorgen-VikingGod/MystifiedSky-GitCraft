//! The File, Edit, View and Help menus (craft-menu), with GitCraft's items, order and
//! shortcuts. Items run the same commands as the keys and the command palette (see `keys.rs`).

use super::App;
use craft_menu::{CommandRef, Gate, Item, ItemRole, LayoutOptions, Menu, MenuBar, MenuBarUi, MenuRole, Node, Target};

pub const MOD: &str = if cfg!(target_os = "macos") { "⌘" } else { "Ctrl" };
pub const RELEASES_URL: &str = "https://github.com/MystifiedSky/GitCraft/releases";
const DISCORD_URL: &str = "https://discord.gg/BsUgBu65YG";

/// The app icon, shown in About.
const APP_MARK: &[u8] = include_bytes!("../../../../icons/128x128.png");

/// The labels the menu layout writes itself, in the interface language. The layout labels the
/// system items it moves or adds in English unless the app maps them; the app's own items are
/// already translated, but Quit (or Exit on Windows) is taken out of File, moved last and
/// relabelled by the layout.
fn layout_label(english: &'static str) -> String {
    match english {
        "Quit" | "Quit {app}" => tr!("app-quit").to_owned(),
        "Exit" => tr!("app-exit").to_owned(),
        "About {app}" => tr!("app-about-gitcraft").to_owned(),
        "Preferences…" | "Settings…" => tr!("app-preferences").to_owned(),
        "Preferences" | "Settings" => tr!("app-preferences-2").to_owned(),
        "File" => tr!("app-file").to_owned(),
        "Edit" => tr!("app-edit").to_owned(),
        "View" => tr!("app-view").to_owned(),
        "Help" => tr!("app-help").to_owned(),
        "Language" => tr!("prefs-language").to_owned(),
        _ => english.to_owned(),
    }
}

/// The layout options, with the labels above instead of the layout's English ones.
fn layout_options() -> LayoutOptions<'static> {
    LayoutOptions { app_name: "GitCraft", label: &layout_label, extra_shortcuts: &[] }
}

impl App {
    /// A menu item running `command`, with its key when it has one.
    fn item(&self, command: &str, label: &str) -> Item {
        let it = Item::new(CommandRef::new(command), label);
        match self.keys_of(command).and_then(|k| super::keys::chord(&k)) {
            Some(c) => it.shortcut(c),
            None => it,
        }
    }

    fn menus(&self) -> MenuBar {
        let repo = self.active_tab().and_then(|t| t.path()).is_some();
        let s = &self.settings;
        let editor = super::external_tools::editor_name(&s.string("externalEditor", "vscode"));
        let i = |id: &str, label: &str| -> Node { self.item(id, label).into() };
        let on = |id: &str, label: &str, enabled: bool| -> Node { self.item(id, label).enabled(enabled).into() };
        let update = match self.update.checked_at {
            Some(at) if at.elapsed().as_secs() < 60 => tr!("app-check-for-updates-checked-just-now").to_owned(),
            Some(at) => tr!("app-check-for-updates-checked-minutes-ago", minutes = at.elapsed().as_secs() / 60),
            None => tr!("app-check-for-updates").to_owned(),
        };
        let file = vec![
            i("nav:newTab", tr!("app-new-tab")),
            i("nav:closeTab", tr!("app-close-tab")),
            on("nav:reopenTab", tr!("app-reopen-closed-tab"), !self.closed.is_empty()),
            Node::Separator,
            i("nav:clone", tr!("app-clone-repo")),
            i("nav:init", tr!("app-init-repo")),
            i("nav:openRepo", tr!("app-open-repo")),
            i("app.window", tr!("app-open-repo-in-new-window")),
            i("nav:repoManagement", tr!("app-open-repo-management")),
            i("nav:workspaceManager", tr!("app-manage-workspaces")),
            on("repo:openInEditor", &tr!("app-open-repo-in", editor = editor), repo),
            Node::Separator,
            on("repo:terminal", tr!("app-open-external-terminal"), repo),
            on("repo:fileManager", tr!("app-open-in-file-manager"), repo),
            Node::Separator,
            on("repo:history", tr!("app-file-history-blame"), repo),
            Node::Separator,
            i("ui:settings", tr!("app-preferences")),
            Node::Separator,
            self.item("app.update", &update).into(),
            i("app.sign_out", tr!("app-sign-out")),
            self.item("app.exit", tr!("app-exit")).role(ItemRole::Quit).into(),
        ];
        let edit = vec![on("repo:undo", tr!("app-undo"), repo), on("repo:redo", tr!("app-redo"), repo)];
        let view = vec![
            self.item("ui:leftPanel", tr!("app-show-left-panel")).check(s.flag("showLeft", true)).into(),
            self.item("ui:detailPanel", tr!("app-show-commit-details-panel")).check(s.flag("showRight", true)).into(),
            self.item("ui:detailPanelBottom", tr!("app-commit-details-below-graph")).check(s.flag("rightPanelBottom", false)).into(),
            self.item("ui:toolbarLabels", tr!("app-show-toolbar-labels")).check(s.flag("toolbarLabels", true)).into(),
            self.item("ui:menusInTitleBar", tr!("app-show-menus-in-title-bar")).check(s.flag("menusInTitleBar", true)).into(),
            self.item("ui:terminalPanel", tr!("app-show-terminal-panel")).check(s.flag("showTerminal", false)).into(),
            Node::Separator,
            i("ui:zoomIn", tr!("app-increase-zoom")),
            i("ui:zoomOut", tr!("app-decrease-zoom")),
            i("ui:zoomReset", tr!("app-reset-zoom-2")),
            Node::Separator,
            i("ui:fullscreen", tr!("app-toggle-full-screen")),
            i("ui:activityLog", tr!("app-activity-log-2")),
        ];
        let help = vec![
            i("palette:toggle", tr!("app-command-palette")),
            i("ui:shortcuts", tr!("app-keyboard-shortcuts-2")),
            i("help.guided_demo", tr!("app-guided-sample-workflows-2")),
            i("help.plan", tr!("app-feature-plan-2")),
            i("help.diagnostics", tr!("app-copy-diagnostics")),
            i("ui:activityLog", tr!("app-view-activity-logs")),
            Node::Separator,
            i("help.release_notes", tr!("app-view-release-notes")),
            i("help.discord", tr!("app-join-discord")),
            i("help.about", tr!("app-about-gitcraft")),
        ];
        MenuBar {
            menus: vec![
                Menu::new(tr!("app-file"), file).role(MenuRole::File),
                Menu::new(tr!("app-edit"), edit).role(MenuRole::Edit),
                Menu::new(tr!("app-view"), view).role(MenuRole::View),
                Menu::new(tr!("app-help"), help).role(MenuRole::Help),
            ],
            documents: Vec::new(),
        }
    }

    /// The 26 px menu row under the title bar, when the menus are not in it.
    pub(super) fn menu_bar(&mut self, ui: &mut egui::Ui) {
        let c = super::theme::p();
        egui::Panel::top("menu_bar")
            .exact_size(26.0)
            .frame(egui::Frame::new().fill(c.menubar).inner_margin(egui::Margin::symmetric(2, 0)))
            .show_separator_line(false)
            .show(ui, |ui| self.menu_row(ui));
    }

    /// The File, Edit, View and Help menus, on one row of the title bar (`menusInTitleBar`).
    /// Returns the room the titles took.
    pub(super) fn menu_row(&mut self, ui: &mut egui::Ui) -> egui::Rect {
        let ctx = ui.ctx().clone();
        let (shown, used) = ui
            .horizontal_centered(|ui| {
                // The menus stay in the window on every system, laid out as on Windows and Linux.
                let target = if cfg!(windows) { Target::Windows } else { Target::Linux };
                let bar = craft_menu::desktop_layout(&self.menus(), target, &layout_options()).bar;
                let gate = Gate { modal: self.dialog.is_some(), recording_shortcut: self.recording.is_some(), text_editing: ctx.egui_wants_keyboard_input() };
                let shown = MenuBarUi::new(&bar).style(craft_menu::BarStyle::from_style(ui.style())).gate(gate).shrink_to_fit(f32::INFINITY).show(ui);
                (shown, ui.min_rect())
            })
            .inner;
        for command in shown {
            self.run(&ctx, &command.id);
        }
        used
    }

    /// Run a menu item: commands of the command list, and the items only the menus have.
    pub(super) fn run(&mut self, ctx: &egui::Context, id: &str) {
        match id {
            "repo.file_manager" | "repo:fileManager" => {
                if let Some(path) = self.active_tab().and_then(|t| t.path()).map(str::to_owned)
                    && let Err(e) = gitcraft_core::shell::open_path(std::path::Path::new(&path))
                {
                    self.toast(false, e);
                }
            }
            "app.exit" => ctx.send_viewport_cmd(egui::ViewportCommand::Close),
            "app.window" => self.open_in_new_window(),
            "app.update" => self.check_for_updates(),
            "app.sign_out" => self.sign_out_all(),
            "ui:detailPanelBottom" => self.settings.toggle("rightPanelBottom", false),
            "help.plan" => self.plan_dialog(),
            "help.guided_demo" => self.guided_sample_dialog(),
            "help.diagnostics" => self.copy_diagnostics(ctx),
            "help.release_notes" => self.open_url(RELEASES_URL),
            "help.discord" => self.open_url(DISCORD_URL),
            "help.about" => self.about_dialog(),
            other if super::keys::command(other).is_some() => self.run_command(other),
            _ => {}
        }
    }

    pub(super) fn open_url(&mut self, url: &str) {
        if let Err(e) = gitcraft_core::shell::open_external(url) {
            self.toast(false, e);
        }
    }

    /// Gather the diagnostics report away from the window (it runs Git) and copy it.
    fn copy_diagnostics(&mut self, ctx: &egui::Context) {
        let ctx = ctx.clone();
        let inbox = self.inbox.clone();
        std::thread::spawn(move || {
            let report = gitcraft_core::diagnostics::report(super::VERSION);
            ctx.copy_text(report);
            inbox.send(true, tr!("app-diagnostics-copied"));
            ctx.request_repaint();
        });
    }

    /// The app's mark, name and version, centred.
    pub(crate) fn about_dialog(&mut self) {
        let draw = |_: &mut super::App, ui: &mut egui::Ui| {
            let c = super::theme::p();
            ui.vertical_centered(|ui| {
                ui.add_space(8.0);
                ui.add(egui::Image::from_bytes("bytes://gitcraft-mark.png", APP_MARK).fit_to_exact_size(egui::vec2(48.0, 48.0)));
                ui.add_space(8.0);
                ui.label(egui::RichText::new("GitCraft").font(super::fonts::bold(18.0)).color(c.white(1.0)));
                ui.add_space(8.0);
                ui.label(egui::RichText::new(tr!("app-version-stage-6", version = super::VERSION)).size(12.5).color(c.fg2));
                ui.add_space(16.0);
                ui.label(egui::RichText::new(tr!("app-a-graphical-git-client-built-with")).size(12.0).color(c.fg3));
                ui.add_space(8.0);
            });
            false
        };
        self.dialog = Some(super::dialogs::Dialog::new(tr!("app-about-gitcraft"), super::dialogs::Body::Custom(Box::new(draw))).width(380.0).no_cancel());
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use gitcraft_l10n::{Language, set_language};

    fn file_menu_labels(target: Target) -> Vec<String> {
        let bar = MenuBar {
            menus: vec![Menu::new(tr!("app-file"), vec![Node::Item(Item::new("app.exit", tr!("app-exit")).role(ItemRole::Quit))]).role(MenuRole::File)],
            documents: Vec::new(),
        };
        let laid = craft_menu::desktop_layout(&bar, target, &layout_options());
        let file = laid.bar.menus.iter().find(|menu| menu.role == MenuRole::File).expect("a File menu");
        file.children
            .iter()
            .filter_map(|node| match node {
                Node::Item(item) => Some(item.label.clone()),
                _ => None,
            })
            .collect()
    }

    #[test]
    fn the_layout_writes_the_quit_item_in_the_interface_language() {
        let before = gitcraft_l10n::language();
        set_language(Language::French);
        assert_eq!(file_menu_labels(Target::Linux).last().map(String::as_str), Some("Quitter"));
        assert_eq!(file_menu_labels(Target::Windows).last().map(String::as_str), Some("Quitter"));
        set_language(Language::English);
        assert_eq!(file_menu_labels(Target::Linux).last().map(String::as_str), Some("Quit"));
        assert_eq!(file_menu_labels(Target::Windows).last().map(String::as_str), Some("Exit"));
        set_language(before);
    }
}
