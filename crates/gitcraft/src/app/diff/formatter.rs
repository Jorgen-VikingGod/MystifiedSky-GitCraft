//! Format the editor's current buffer on request. The returned text is previewed
//! before it can become a draft. Only the existing Save action writes the file.
use super::{App, FileVersions, Kind, Loaded, diff_key, editor_id};
use crate::app::dialogs::{Body, Dialog};

fn source_matches(
    source: &str,
    draft: Option<&str>,
    versions: Option<&Loaded<FileVersions>>,
) -> bool {
    let effective = draft.or_else(|| match versions {
        Some(Loaded::Ready(file)) => file.new.as_deref(),
        _ => None,
    });
    effective == Some(source)
}

fn endings(text: &str) -> String {
    let mut lf = 0;
    let mut crlf = 0;
    for line in text.split_inclusive('\n') {
        if line.ends_with("\r\n") {
            crlf += 1;
        } else if line.ends_with('\n') {
            lf += 1;
        }
    }
    let final_break = if text.ends_with('\n') {
        tr!("diff-formatter-final-newline")
    } else {
        tr!("diff-formatter-no-final-newline")
    };
    tr!(
        "diff-formatter-endings",
        lf = lf,
        crlf = crlf,
        final_break = final_break
    )
}

pub(super) fn start(app: &mut App, tab: u64, editor: u64, edits: u64, source: String) {
    let executable = app.settings.string("formatterPath", "");
    let args = app.settings.string("formatterArgs", "");
    let Some(repo) = app.repo_mut(tab) else {
        return;
    };
    let diff = &mut repo.diff_ui;
    if !diff.editing
        || diff.saving
        || diff.formatting_editor == Some(editor)
        || diff.editor != editor
        || diff.edits != edits
    {
        return;
    }
    diff.formatting_editor = Some(editor);
    let token = diff.token.clone();
    app.spawn(move || {
        let result = gitcraft_core::external::format_buffer(&executable, &args, &source);
        crate::app::Msg::Apply(Box::new(move |app| {
            let Some(repo) = app.repo_mut(tab).filter(|r| r.diff_ui.editor == editor) else {
                return;
            };
            repo.diff_ui.formatting_editor = None;
            let current = move |app: &App, source: &str| {
                app.active == tab
                    && !app.update.installing()
                    && app.repo(tab).is_some_and(|repo| {
                        let d = &repo.diff_ui;
                        d.editing
                            && !d.saving
                            && d.editor == editor
                            && d.edits == edits
                            && d.token == token
                            && repo.ui.diff == d.target
                            && d.target.as_ref().is_some_and(|target| {
                                let versions = app
                                    .diffs
                                    .get(&(tab, diff_key(target, d.allow_large)))
                                    .and_then(|entry| entry.versions.as_ref());
                                source_matches(source, d.draft.as_deref(), versions)
                            })
                    })
            };
            if !current(app, &source) || app.dialog.is_some() {
                return;
            }
            let formatted = match result {
                Err(error) => {
                    app.dialog = Some(Dialog::info(tr!("diff-formatter-error"), &error));
                    return;
                }
                Ok(text) if text == source => {
                    app.toast(true, tr!("diff-formatter-unchanged"));
                    return;
                }
                Ok(text) => text,
            };
            let before = endings(&source);
            let after = endings(&formatted);
            let rows: Vec<_> = formatted.lines().map(str::to_owned).collect();
            let body = Body::Custom(Box::new(move |_, ui| {
                ui.label(tr!("diff-formatter-review"));
                ui.label(tr!(
                    "diff-formatter-endings-before",
                    details = before.as_str()
                ));
                ui.label(tr!(
                    "diff-formatter-endings-after",
                    details = after.as_str()
                ));
                egui::ScrollArea::both().max_height(380.0).show_rows(
                    ui,
                    ui.text_style_height(&egui::TextStyle::Monospace),
                    rows.len(),
                    |ui, range| {
                        for row in &rows[range] {
                            ui.add(egui::Label::new(egui::RichText::new(row).monospace()).extend());
                        }
                    },
                );
                false
            }));
            app.dialog = Some(
                Dialog::new(tr!("diff-formatter-title"), body)
                    .width(700.0)
                    .choice(tr!("diff-formatter-apply"), Kind::Primary, move |app, _| {
                        if !current(app, &source) {
                            app.toast(false, tr!("diff-the-editor-changed-review-the-file"));
                            return;
                        }
                        let id = editor_id(editor);
                        let mut state =
                            egui::TextEdit::load_state(&app.ctx, id).unwrap_or_default();
                        let mut undo = state.undoer();
                        undo.add_undo(&(state.cursor.char_range().unwrap_or_default(), source));
                        let cursor = egui::text::CCursorRange::default();
                        undo.add_undo(&(cursor, formatted.clone()));
                        state.set_undoer(undo);
                        state.cursor.set_char_range(Some(cursor));
                        state.store(&app.ctx, id);
                        if let Some(repo) = app.repo_mut(tab) {
                            let d = &mut repo.diff_ui;
                            d.draft = Some(formatted);
                            d.edits += 1;
                            d.cursors.clear();
                            d.folds.unfold_all();
                            d.editor_positions = None;
                            d.find.source_changed();
                        }
                    }),
            );
        }))
    });
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn formatter_checks_current_text_even_if_the_editor_id_did_not_change() {
        let loaded = Loaded::Ready(FileVersions {
            new: Some("latest".into()),
            ..Default::default()
        });
        assert!(!source_matches("earlier", None, Some(&loaded)));
        assert!(!source_matches("earlier", None, Some(&Loaded::Loading)));
        assert!(source_matches("latest", None, Some(&loaded)));
        assert!(source_matches("draft", Some("draft"), Some(&loaded)));
        assert!(!source_matches("latest", Some("draft"), Some(&loaded)));
    }

    #[test]
    fn formatter_preview_distinguishes_invisible_changes() {
        assert_ne!(endings("x\r\n"), endings("x\n"));
        assert_ne!(endings("x\n"), endings("x"));
        assert_ne!(endings("x\nx"), endings("x\n"));
    }
}
