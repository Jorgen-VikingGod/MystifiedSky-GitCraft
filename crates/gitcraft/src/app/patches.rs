//! Patch files: save commits or uncommitted changes as a .patch, and apply one.

use super::{App, Msg};
use super::dialogs::{Body, Dialog, Field, FieldKind, Pick};
use super::widgets::Kind;
use gitcraft_core::actions::Action;
use gitcraft_core::extras::{PatchPreview, preview_patch_file};
use std::path::Path;

/// A file name for a patch from a commit summary.
pub fn patch_name(summary: &str) -> String {
    let mut out = String::new();
    let mut dash = false;
    for ch in summary.to_lowercase().chars() {
        if ch.is_ascii_alphanumeric() {
            out.push(ch);
            dash = false;
        } else if !dash {
            out.push('-');
            dash = true;
        }
    }
    let trimmed: String = out.trim_matches('-').chars().take(52).collect();
    // Windows can't create files named after its devices, even with an extension (`aux.patch`).
    let reserved = matches!(trimmed.as_str(), "con" | "prn" | "aux" | "nul")
        || (trimmed.len() == 4 && (trimmed.starts_with("com") || trimmed.starts_with("lpt")) && trimmed.ends_with(|c: char| ('1'..='9').contains(&c)));
    if trimmed.is_empty() {
        "changes.patch".to_owned()
    } else if reserved {
        format!("patch-{trimmed}.patch")
    } else {
        format!("{trimmed}.patch")
    }
}

/// Write `bytes` to `file`, replacing an existing file only once the new one is completely written.
fn write_replacing(file: &std::path::Path, bytes: &[u8]) -> Result<(), String> {
    let file = if file.parent().is_some_and(|d| d.as_os_str().is_empty()) { std::path::Path::new(".").join(file) } else { file.to_path_buf() };
    gitcraft_core::files::write_replacing(&file, bytes).map_err(|e| format!("Could not save the patch: {e}"))
}

impl App {
    /// Ask where to save the commits `shas` (none: the uncommitted changes) as a patch.
    pub(crate) fn save_patch(&mut self, tab: u64, shas: Vec<String>, name: &str) {
        let dialog = craft_dialogs::FileDialog::save().title("Save patch").file_name(name).filter("Patch", &["patch", "diff"]);
        self.pickers.ask(dialog, Pick::SavePatch(tab, shas));
    }

    pub(crate) fn save_patch_to(&mut self, tab: u64, shas: Vec<String>, file: String) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        self.spawn(move || {
            let result = gitcraft_core::extras::make_patch(std::path::Path::new(&path), &shas).and_then(|bytes| write_replacing(std::path::Path::new(&file), &bytes));
            match result {
                Ok(()) => super::Msg::Toast(true, format!("Patch saved to {file}")),
                Err(e) => super::Msg::Toast(false, e),
            }
        });
    }

    pub(crate) fn save_file_patch(&mut self, tab: u64, file: String, staged: bool, untracked: bool) {
        let name = patch_name(file.rsplit('/').next().unwrap_or(&file));
        let dialog = craft_dialogs::FileDialog::save().title("Save file patch").file_name(name).filter("Patch", &["patch", "diff"]);
        self.pickers.ask(dialog, Pick::SaveFilePatch(tab, file, staged, untracked));
    }

    pub(crate) fn save_file_patch_to(&mut self, tab: u64, file: String, staged: bool, untracked: bool, destination: String) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        self.spawn(move || {
            let result = gitcraft_core::extras::make_file_patch(std::path::Path::new(&path), &file, staged, untracked)
                .and_then(|bytes| write_replacing(std::path::Path::new(&destination), &bytes));
            match result {
                Ok(()) => super::Msg::Toast(true, format!("Patch saved to {destination}")),
                Err(e) => super::Msg::Toast(false, e),
            }
        });
    }

    pub(crate) fn apply_patch(&mut self, tab: u64) {
        let dialog = craft_dialogs::FileDialog::open().title("Choose a patch to preview").filter("Patch", &["patch", "diff"]);
        self.pickers.ask(dialog, Pick::ApplyPatch(tab));
    }

    pub(crate) fn share_private_patch(&mut self, tab: u64, shas: Vec<String>, name: &str) {
        let Some(source) = self.repo(tab).map(|repo| repo.path.clone()) else { return; };
        let fields = vec![
            Field::new("repository", "Private GitHub repository", FieldKind::Text).placeholder("owner/repository"),
            Field::new("branch", "Destination branch", FieldKind::Text),
            Field::new("file", "Patch filename", FieldKind::Text),
        ];
        let form = Body::Form {
            intro: "Choose a private repository that you own or administer. The patch will be added under gitcraft-patches on the selected branch.".into(),
            fields, grid: false,
        };
        self.dialog = Some(Dialog::new("Share a private patch", form).width(530.0)
            .text_value("file", name)
            .choice("Review patch", Kind::Primary, move |app, values| {
                let repository = values.text("repository").trim().to_owned();
                let branch = values.text("branch").trim().to_owned();
                let file = values.text("file").trim().to_owned();
                let dialog = Dialog::new("Share a private patch", Body::Text("Checking the destination and preparing the patch...".into()));
                let token = dialog.token;
                app.dialog = Some(dialog);
                app.spawn(move || {
                    let prepare = || -> Result<_, String> {
                        let dir = std::path::Path::new(&source);
                        let patch = gitcraft_core::extras::make_patch(dir, &shas)?;
                        let files = gitcraft_core::extras::patch_paths(dir, &patch)?;
                        let destination = gitcraft_core::hosting_api::review_private_github_patch(&repository, &branch, &file)?;
                        Ok((patch, files, destination))
                    };
                    let review = prepare();
                    Msg::Apply(Box::new(move |app| {
                        if app.dialog.as_ref().is_none_or(|dialog| dialog.token != token) { return; }
                        app.dialog = None;
                        if app.repo(tab).is_none_or(|repo| repo.path != source) { return; }
                        match review {
                            Ok((patch, files, destination)) => app.confirm_private_patch(patch, files, destination),
                            Err(error) => app.toast(false, error),
                        }
                    }))
                });
            }));
    }

    fn confirm_private_patch(&mut self, bytes: Vec<u8>, files: Vec<String>, destination: gitcraft_core::hosting_api::PrivatePatchDestination) {
        let mut summary = format!(
            "GitHub account     {}\nPrivate repository {}\nBranch             {} ({}…)\nNew file           gitcraft-patches/{}\n\nPeople with access to this repository can read the patch. Upload creates a commit on the destination branch.\n\n{} affected paths · {} bytes\n",
            destination.account, destination.repository, destination.branch, &destination.head[..10], destination.file, files.len(), bytes.len(),
        );
        for file in files {
            summary.push_str(&format!("  {}\n", file.escape_debug()));
        }
        let mut end = bytes.len().min(12_000);
        let truncated = end < bytes.len();
        if truncated && let Err(error) = std::str::from_utf8(&bytes[..end]) && error.error_len().is_none() {
            end = error.valid_up_to();
        }
        let excerpt = String::from_utf8_lossy(&bytes[..end]);
        summary.push_str("\nPatch preview\n\n");
        summary.push_str(&excerpt);
        if matches!(excerpt, std::borrow::Cow::Owned(_)) {
            summary.push_str("\n\nInvalid UTF-8 bytes are shown as replacement characters.");
        }
        if truncated { summary.push_str("\n\nPreview ends here. Local patch export contains the full changes."); }
        self.dialog = Some(Dialog::new("Review private patch upload", Body::Mono(summary)).width(740.0).resizable_height(620.0)
            .choice("Upload patch", Kind::Primary, move |app, _| {
                let dialog = Dialog::new("Share a private patch", Body::Text("Uploading the reviewed patch...".into())).cancel_label("Close");
                let token = dialog.token;
                app.dialog = Some(dialog);
                app.spawn(move || {
                    let uploaded = gitcraft_core::hosting_api::upload_private_github_patch(&destination, &bytes);
                    Msg::Apply(Box::new(move |app| {
                        let owns_dialog = app.dialog.as_ref().is_some_and(|dialog| dialog.token == token);
                        if owns_dialog { app.dialog = None; }
                        match uploaded {
                            Ok(link) if !owns_dialog => app.toast(true, format!("Patch uploaded to {link}")),
                            Ok(link) => {
                                let copy = link.clone();
                                app.dialog = Some(Dialog::new("Patch uploaded", Body::Text(link.clone())).cancel_label("Close")
                                    .choice("Copy link", Kind::Default, move |app, _| app.copy(&copy))
                                    .choice("Open on GitHub", Kind::Primary, move |app, _| app.open_url(&link)));
                            }
                            Err(error) => app.toast(false, error),
                        }
                    }))
                });
            }));
    }

    pub(crate) fn apply_patch_file(&mut self, tab: u64, file: String) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let dialog = Dialog::new("Preview patch", Body::Text("Reading the patch and checking its changes…".into()));
        let token = dialog.token;
        self.show_dialog(dialog);
        self.spawn(move || Msg::PatchPreview { tab, token, result: preview_patch_file(Path::new(&path), Path::new(&file)), file });
    }

    pub(super) fn show_patch_preview(&mut self, tab: u64, token: u64, file: String, result: Result<PatchPreview, String>) {
        if self.dialog.as_ref().is_none_or(|dialog| dialog.token != token) || self.repo(tab).is_none() {
            return;
        }
        let preview = match result {
            Ok(preview) => preview,
            Err(error) => {
                self.show_dialog(Dialog::new("Could not preview patch", Body::Info(error)).cancel_label("Close"));
                return;
            }
        };
        let digest = preview.digest;
        let shown_name = Path::new(&file).file_name().and_then(|name| name.to_str()).unwrap_or(&file).to_owned();
        let full_path = file.clone();
        let label = if preview.mailbox { "Import Commits" } else { "Apply Patch" };
        let body = Body::Custom(Box::new(move |_, ui| {
            let c = super::theme::p();
            ui.add(egui::Label::new(egui::RichText::new(&shown_name).strong()).truncate()).on_hover_text(&full_path);
            if preview.mailbox {
                ui.label("Mailbox patch. Git checks each commit in order as it imports the series.");
            } else if let Some(error) = &preview.direct_error {
                ui.colored_label(super::theme::WARN, "Some changes do not apply directly.");
                ui.label("Git can try a three-way apply, which may leave conflicts to resolve.");
                ui.add(egui::Label::new(egui::RichText::new(error).size(12.0).color(c.fg2)).wrap().selectable(true));
            } else {
                ui.colored_label(super::theme::GOOD, "The direct apply check passed.");
                ui.label("Git checks again when you apply the patch.");
            }
            ui.separator();
            ui.label(egui::RichText::new("Affected files").strong());
            ui.add(egui::Label::new(egui::RichText::new(preview.summary.trim_end()).monospace().size(12.0)).wrap().selectable(true));
            ui.separator();
            ui.label(egui::RichText::new(if preview.excerpt_truncated { "Patch excerpt · first 24 KiB" } else { "Patch contents" }).strong());
            ui.add(egui::Label::new(egui::RichText::new(&preview.excerpt).monospace().size(12.0)).wrap().selectable(true));
            false
        }));
        self.show_dialog(Dialog::new("Preview patch", body).width(780.0)
            .choice("Recheck", Kind::Default, {
                let file = file.clone();
                move |app, _| app.apply_patch_file(tab, file)
            })
            .choice(label, Kind::Primary, move |app, _| app.act(tab, Action::ApplyPatchFile { file, reviewed_digest: Some(digest) })));
    }
}

#[cfg(test)]
mod tests {
    #[test]
    fn patch_names_come_from_the_summary() {
        assert_eq!(super::patch_name("Fix: the login bug!"), "fix-the-login-bug.patch");
        assert_eq!(super::patch_name("!!!"), "changes.patch");
    }

    #[test]
    fn a_patch_replaces_the_old_file_only_when_written() {
        let dir = std::env::temp_dir().join(format!("gitcraft-patch-test-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let file = dir.join("a.patch");
        std::fs::write(&file, "old").unwrap();
        super::write_replacing(&file, b"new").unwrap();
        assert_eq!(std::fs::read_to_string(&file).unwrap(), "new");
        // A folder that doesn't exist: the write fails and leaves nothing behind.
        assert!(super::write_replacing(&dir.join("missing/b.patch"), b"x").is_err());
        assert_eq!(std::fs::read_dir(&dir).unwrap().count(), 1);
        let _ = std::fs::remove_dir_all(&dir);
    }
}
