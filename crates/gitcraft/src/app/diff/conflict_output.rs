//! Conflict output borrows the file editor's presentation and input handling.
//! The conflict workflow still owns saving, staging and the unsaved edits guard.
use super::{App, DiffUi, FileEditor, Ui, editor_id, file_editor, p};

impl DiffUi {
    pub(super) fn has_editor_focus(&self, ctx: &egui::Context) -> bool {
        let id = editor_id(self.editor);
        ctx.memory(|m| m.has_focus(id) || m.has_focus(id.with("folded")))
    }

    pub(in crate::app) fn close_output_tool(&mut self, ui: &Ui) -> bool {
        if self.go_to.is_open() {
            self.go_to.close();
        } else if self.find.open {
            self.find.open = false;
        } else if self.outline.open {
            self.outline.open = false;
        } else {
            return false;
        }
        ui.input_mut(|i| i.consume_key(egui::Modifiers::NONE, egui::Key::Escape));
        let id = editor_id(self.editor);
        let id = if self.editor_positions.is_some() {
            id.with("folded")
        } else {
            id
        };
        ui.memory_mut(|m| m.request_focus(id));
        true
    }

    /// Replacing manual output with a suggestion must be a single undoable edit.
    pub(in crate::app) fn replace_output(&mut self, ctx: &egui::Context, text: String) {
        let id = editor_id(self.editor);
        let folded_focus = ctx.memory(|m| m.has_focus(id.with("folded")));
        let mut state = egui::TextEdit::load_state(ctx, id).unwrap_or_default();
        let mut undo = state.undoer();
        if let Some(before) = self.draft.take() {
            undo.add_undo(&(state.cursor.char_range().unwrap_or_default(), before));
        }
        let cursor = egui::text::CCursorRange::default();
        undo.add_undo(&(cursor, text.clone()));
        state.set_undoer(undo);
        state.cursor.set_char_range(Some(cursor));
        state.store(ctx, id);
        self.draft = Some(text);
        self.edits += 1;
        self.cursors.clear();
        self.folds.unfold_all();
        self.editor_positions = None;
        self.find.source_changed();
        if folded_focus {
            ctx.memory_mut(|m| m.request_focus(id));
        }
    }
}

impl App {
    pub(in crate::app) fn conflict_output_editor(
        &self,
        ui: &mut Ui,
        d: &mut DiffUi,
        file: &str,
        editable: bool,
    ) {
        let mut prefs = self.editor_prefs(ui.ctx());
        // The pick builder and suggestions use LF. save_conflict restores the original endings.
        prefs.crlf = false;
        let revision = (d.editor, Some(d.edits));
        let jump = d
            .outline
            .show(ui, file, d.draft.as_deref().unwrap_or_default(), revision);
        if let Some(line) = jump {
            d.go_to.reveal(line);
            d.folds.reveal(line);
            d.outline.open = false;
        }
        let view = FileEditor {
            file,
            base: "",
            generation: d.editor,
            wrap: self.settings.flag("wordWrap", false),
            dark: p().dark,
            prefs: &prefs,
            editable,
            changed: &[],
            removed: &[],
            old_runs: &[],
            jump,
            scroll: None,
            spacers: false,
        };
        file_editor(ui, d, view);
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::app::{StartOptions, repo::Loaded};
    use egui::{Event, Key, Modifiers, RawInput};
    use gitcraft_core::rewrite::ConflictInfo;

    fn key(key: Key, modifiers: Modifiers) -> Event {
        Event::Key {
            key,
            modifiers,
            pressed: true,
            physical_key: None,
            repeat: false,
        }
    }

    #[test]
    fn headless_conflict_output_finds_jumps_edits_and_undoes_without_crossing_sessions() {
        let ctx = egui::Context::default();
        let cc = eframe::CreationContext::_new_kittest(ctx.clone());
        let mut app = App::new(
            &cc,
            StartOptions::default(),
            crate::settings::Store::in_memory(),
        );
        let tab = app.repo_tab_id("conflict-tools-fixture");
        app.activate(tab);
        let file = "fixture.rs";
        let info = ConflictInfo {
            working: Some("<<<<<<< HEAD\nmine\n=======\ntheirs\n>>>>>>> branch\n".into()),
            marker_size: 7,
            ..Default::default()
        };
        let repo = app.repo_mut(tab).unwrap();
        repo.ui.conflict = Some(file.into());
        repo.conflict_ui.file = file.into();
        repo.conflict_ui.editor = crate::app::unique_id();
        repo.conflict_ui.info = Some(Loaded::Ready(info.clone()));
        let render = |app: &mut App, events: Vec<Event>| {
            let mut out = ctx.run_ui(
                RawInput {
                    events,
                    screen_rect: Some(egui::Rect::from_min_size(
                        egui::Pos2::ZERO,
                        egui::vec2(1200.0, 760.0),
                    )),
                    ..Default::default()
                },
                |ui| {
                    app.dispatch_keys(ui.ctx());
                    let mut repo = app.repos.remove(&tab).unwrap();
                    app.conflict_view(ui, tab, &mut repo, file, &mut Vec::new());
                    app.repos.insert(tab, repo);
                },
            );
            out.textures_delta.clear();
        };
        let command = Modifiers {
            ctrl: !cfg!(target_os = "macos"),
            mac_cmd: cfg!(target_os = "macos"),
            command: true,
            ..Default::default()
        };
        render(&mut app, vec![]);
        assert!(app.open_file_find(false));
        assert!(!app.open_file_find(true));
        let c = &mut app.repo_mut(tab).unwrap().conflict_ui;
        c.find.open = false;
        c.base = Some(info);
        let original = "first\n\u{3b1}beta\n";
        c.begin_manual(original.into());
        let id = editor_id(c.manual.as_ref().unwrap().editor);
        let revision = c.revision;
        render(&mut app, vec![]);
        app.open_go_to_line(tab);
        render(&mut app, vec![]);
        render(&mut app, vec![Event::Text("2:2".into())]);
        render(&mut app, vec![key(Key::Enter, Modifiers::NONE)]);
        render(&mut app, vec![]);
        assert_eq!(app.repo(tab).unwrap().conflict_ui.revision, revision);
        assert!(ctx.memory(|m| m.has_focus(id)));
        render(&mut app, vec![Event::Text("X".into())]);
        let c = &app.repo(tab).unwrap().conflict_ui;
        assert_eq!(
            c.manual.as_ref().unwrap().draft.as_deref(),
            Some("first\n\u{3b1}Xbeta\n")
        );
        assert!(c.revision > revision);
        render(&mut app, vec![key(Key::F, command)]);
        assert!(
            app.repo(tab)
                .unwrap()
                .conflict_ui
                .manual
                .as_ref()
                .unwrap()
                .find
                .open
        );
        render(&mut app, vec![Event::Text("beta".into())]);
        assert_eq!(
            app.repo(tab)
                .unwrap()
                .conflict_ui
                .manual
                .as_ref()
                .unwrap()
                .find
                .hit()
                .unwrap()
                .line,
            1
        );
        render(&mut app, vec![key(Key::Escape, Modifiers::NONE)]);
        assert!(
            !app.repo(tab)
                .unwrap()
                .conflict_ui
                .manual
                .as_ref()
                .unwrap()
                .find
                .open
        );
        let c = &mut app.repo_mut(tab).unwrap().conflict_ui;
        c.saving = true;
        render(&mut app, vec![Event::Text("ignored".into())]);
        let c = &mut app.repo_mut(tab).unwrap().conflict_ui;
        c.saving = false;
        assert_eq!(
            c.manual.as_ref().unwrap().draft.as_deref(),
            Some("first\n\u{3b1}Xbeta\n")
        );
        ctx.memory_mut(|m| m.request_focus(id.with("folded")));
        c.manual
            .as_mut()
            .unwrap()
            .replace_output(&ctx, "suggestion".into());
        assert!(ctx.memory(|m| m.has_focus(id)));
        render(&mut app, vec![]);
        render(&mut app, vec![key(Key::Z, command)]);
        let c = &mut app.repo_mut(tab).unwrap().conflict_ui;
        assert_eq!(
            c.manual.as_ref().unwrap().draft.as_deref(),
            Some("first\n\u{3b1}Xbeta\n")
        );
        c.end_manual();
        c.begin_manual("new session".into());
        let fresh = editor_id(c.manual.as_ref().unwrap().editor);
        assert_ne!(id, fresh);
        render(&mut app, vec![]);
        ctx.memory_mut(|m| m.request_focus(fresh));
        render(&mut app, vec![key(Key::Z, command)]);
        assert_eq!(
            app.repo(tab)
                .unwrap()
                .conflict_ui
                .manual
                .as_ref()
                .unwrap()
                .draft
                .as_deref(),
            Some("new session")
        );
        assert!(app.repo(tab).unwrap().diff_ui.draft.is_none());
    }
}
