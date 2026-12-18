//! The AI buttons: commit and stash messages, explaining a commit or branch, composing commits
//! and merging a conflict. Each request runs with a snapshot of Preferences > AI; untracked files
//! are listed for review before they are sent.

use super::App;
use super::dialogs::Dialog;
use super::widgets::Kind;
use gitcraft_core::actions::{Action, RecomposeSource};
use gitcraft_core::ai::{self, AiConfig, ComposedCommit};
use gitcraft_core::ai_context::{self, PreviewKind};
use serde_json::{Value, json};
use std::path::Path;

pub(super) const CONNECTION_FIELDS: [&str; 6] = ["endpoint", "cliPath", "cliConfigDir", "defaultModel", "responseFormat", "models"];

/// What an AI request produced, and where it goes.
pub enum AiOutput {
    CommitMessage { path: String, before: super::repo::Draft, message: ai::GeneratedCommitMessage, review: bool },
    StashTitle { tab: u64, before: String, text: String },
    /// `key` names what was explained (a commit, or a branch at its tip) for the recent explanations kept.
    Explain { key: Option<String>, title: String, text: String },
    Compose { tab: u64, commits: Vec<ComposedCommit>, source: Option<RecomposeSource>, snapshot: [u8; 32] },
    Merge { tab: u64, file: String, editor: u64, revision: u64, text: String, notes: Vec<ai::ConflictNote> },
    PullText { tab: u64, request: u64, title: String, body: String },
}

/// A request that may need the untracked files reviewed first.
#[derive(Clone, Copy)]
enum Reviewed {
    Commit,
    Stash,
    Compose,
}

pub(super) struct PendingCommitMessage {
    path: String,
    before: super::repo::Draft,
    summary: String,
    description: String,
}

impl App {
    pub(super) fn show_pending_commit_ai(&mut self) {
        if self.dialog.is_some() { return; }
        let Some(PendingCommitMessage { path, before, summary, description }) = self.pending_commit_ai.pop_front() else { return; };
        let mut text = format!("{summary}\n\n{description}");
        if self.draft(&path) != before {
            text.push_str(tr!("ai-your-draft-changed-while-this-was"));
        }
        self.dialog = Some(Dialog::new(tr!("ai-generated-commit-message"), super::dialogs::Body::Text(text))
            .choice(tr!("ai-use-generated-message"), Kind::Default, move |app, _| {
                let mut draft = app.draft(&path);
                draft.summary = summary;
                draft.description = description;
                app.set_draft(&path, draft);
            }));
    }

    /// Preferences > AI > Enable AI. While it is off, the interface offers nothing that uses AI.
    pub(crate) fn ai_on(&self) -> bool {
        self.ai_config().enabled
    }

    /// Older releases see an unconfigured Custom connection. Never silently
    /// redirect a request to a previously saved server on downgrade. An explicit
    /// Custom URL entered by an older release takes precedence on return.
    pub(super) fn ai_settings(&self) -> Value {
        let mut saved = self.settings.get::<Value>("ai").filter(Value::is_object).unwrap_or_else(|| json!({}));
        // An older provider switch archives the blank compatibility fields
        // over connections.custom. Its selector preserves unknown entries.
        if saved["connections"]["custom"]["endpoint"] == ""
            && saved["connections"]["customBeforePreset"].is_object()
        {
            saved["connections"]["custom"] = saved["connections"]["customBeforePreset"].clone();
        }
        if saved["provider"] == "custom"
            && saved["endpoint"] == ""
            && let Some(id @ ("lm_studio" | "llama_cpp")) = saved["connections"]["activePreset"].as_str()
            && let Some(connection) = saved["connections"][id].as_object()
        {
            let id = id.to_owned();
            let connection = connection.clone();
            let defaults = serde_json::to_value(AiConfig::default()).unwrap_or_default();
            for field in CONNECTION_FIELDS {
                saved[field] = connection.get(field).unwrap_or(&defaults[field]).clone();
            }
            saved["provider"] = json!(id);
        }
        // Older selectors only keep known fields in each provider's record,
        // but preserve sibling entries in connections across a round trip.
        let provider = saved["provider"].as_str().unwrap_or("anthropic");
        if let Some(hash) = saved["connections"]["endpointHashes"][provider].as_str() {
            saved["originalEndpointHash"] = json!(hash);
        }
        saved
    }

    pub(super) fn set_ai_settings(&mut self, mut saved: Value) {
        if let Some(hash) = saved.as_object_mut().and_then(|obj| obj.remove("originalEndpointHash")).filter(Value::is_string) {
            let provider = saved["provider"].as_str().unwrap_or("anthropic").to_owned();
            if !saved["connections"].is_object() {
                saved["connections"] = json!({});
            }
            if !saved["connections"]["endpointHashes"].is_object() {
                saved["connections"]["endpointHashes"] = json!({});
            }
            saved["connections"]["endpointHashes"][&provider] = hash;
        }
        if let Some(id @ ("lm_studio" | "llama_cpp")) = saved["provider"].as_str() {
            let id = id.to_owned();
            let mut current = json!({});
            if !saved["connections"].is_object() {
                saved["connections"] = json!({});
            }
            let defaults = serde_json::to_value(AiConfig::default()).unwrap_or_default();
            for field in CONNECTION_FIELDS {
                current[field] = saved.get(field).unwrap_or(&defaults[field]).clone();
                saved[field] = defaults[field].clone();
            }
            if saved["connections"]["custom"].is_object() {
                saved["connections"]["customBeforePreset"] = saved["connections"]["custom"].clone();
            }
            saved["connections"][&id] = current;
            saved["connections"]["activePreset"] = json!(id);
            saved["provider"] = json!("custom");
        } else if let Some(connections) = saved.get_mut("connections").and_then(Value::as_object_mut) {
            connections.remove("activePreset");
            connections.remove("customBeforePreset");
        }
        self.settings.set("ai", saved);
    }

    /// Preferences > AI as the backend reads it.
    pub(crate) fn ai_config(&self) -> AiConfig {
        serde_json::from_value(self.ai_settings()).unwrap_or_default()
    }

    /// Run one AI request away from the window, with a busy note and Stop AI.
    fn ai_run(&mut self, label: &str, job: impl FnOnce() -> Result<AiOutput, String> + Send + 'static) {
        self.ai_run_for(label, None, job);
    }

    fn ai_run_for(&mut self, label: &str, commit_tab: Option<u64>, job: impl FnOnce() -> Result<AiOutput, String> + Send + 'static) {
        self.ai_requests += 1;
        let id = format!("ai-{}", self.ai_requests);
        self.ai_reads.push(id.clone());
        self.ai_label = Some(label.to_owned());
        let config = self.ai_config();
        let read = id.clone();
        self.spawn(move || {
            let result = gitcraft_core::read_jobs::scope_for(Some(read), std::time::Duration::from_secs(300), || ai::with_config(config, job));
            super::Msg::Ai { id, commit_tab, result: Box::new(result) }
        });
    }

    pub(crate) fn stop_ai(&mut self) {
        for id in std::mem::take(&mut self.ai_reads) {
            gitcraft_core::read_jobs::cancel(&id);
        }
        self.ai_label = None;
        // A stopped AI merge no longer keeps the conflict editor busy.
        for r in self.repos.values_mut() {
            r.conflict_ui.ai_busy = false;
        }
    }

    pub(crate) fn ai_done(&mut self, id: String, commit_tab: Option<u64>, result: Result<AiOutput, String>) {
        // A request stopped with Stop AI changes nothing, whatever it brings back.
        if !self.ai_reads.contains(&id) {
            return;
        }
        self.ai_reads.retain(|r| *r != id);
        if self.ai_reads.is_empty() {
            self.ai_label = None;
        }
        let out = match result {
            Ok(out) => out,
            Err(e) => {
                if let Some(tab) = commit_tab {
                    return self.commit_ai_failed(tab, e);
                }
                if gitcraft_core::ai::mentions_settings(&e) {
                    self.open_prefs(Some("ai"));
                }
                return self.toast(false, e);
            }
        };
        match out {
            AiOutput::CommitMessage { path, before, message, review } => {
                let ai::GeneratedCommitMessage { summary, description, local_fallback } = message;
                if local_fallback {
                    self.toast(true, tr!("ai-the-ai-size-limit-was-reached"));
                }
                let now = self.draft(&path);
                if review || now != before {
                    self.pending_commit_ai.push_back(PendingCommitMessage { path, before, summary, description });
                    self.show_pending_commit_ai();
                } else {
                    let mut d = now;
                    d.summary = summary;
                    d.description = description;
                    self.set_draft(&path, d);
                }
            }
            AiOutput::StashTitle { tab, before, text } => {
                // A title typed while this was generated is kept unless the generated one is chosen.
                let now = self.repo(tab).map(|r| r.work.stash_message.clone()).unwrap_or_default();
                if now == before {
                    if let Some(r) = self.repo_mut(tab) {
                        r.work.stash_message = text;
                    }
                } else {
                    let shown = tr!("ai-your-stash-title-changed-while-this", text = text);
                    self.dialog = Some(Dialog::new(tr!("ai-generated-stash-title"), super::dialogs::Body::Text(shown)).choice(tr!("ai-use-generated-title"), Kind::Default, move |app, _| {
                        if let Some(r) = app.repo_mut(tab) {
                            r.work.stash_message = text;
                        }
                    }));
                }
            }
            AiOutput::Explain { key, title, text } => {
                let text = tr!("ai-generated-using-your-selected-ai-connection", text = text);
                // The last few explanations are kept, so asking again shows them without another request.
                if let Some(key) = key {
                    self.explanations.retain(|(k, ..)| *k != key);
                    self.explanations.push_front((key, title.clone(), text.clone()));
                    self.explanations.truncate(5);
                }
                self.dialog = Some(Dialog::info(&title, &text));
            }
            AiOutput::Compose { tab, commits, source, snapshot } => {
                let n = commits.len();
                let list = commits.iter().enumerate().map(|(i, c)| format!("{}. {}\n{}", i + 1, c.summary, c.files.iter().map(|f| format!("     {f}")).collect::<Vec<_>>().join("\n"))).collect::<Vec<_>>().join("\n\n");
                self.dialog = Some(Dialog::confirm_with(&tr!("ai-create-commits-title", count = n), &tr!("ai-create-commits-list", list = list), &tr!("ai-create-commits-button", count = n), false, move |app, _| app.act(tab, Action::Reviewed { snapshot, action: Box::new(Action::ComposeCommits { commits, source }) })));
            }
            AiOutput::Merge { tab, file, editor, revision, text, notes } => self.ai_merged(tab, &file, editor, revision, Ok((text, notes))),
            AiOutput::PullText { tab, request, title, body } => self.pr_text_ready(tab, request, title, body),
        }
    }

    fn commit_ai_failed(&mut self, tab: u64, error: String) {
        let error = if error.trim().is_empty() {
            tr!("ai-the-request-returned-no-error-details").into()
        } else {
            gitcraft_core::git::redact_diagnostic(&error)
        };
        if let Some(repo) = self.repo_mut(tab) {
            repo.work.commit_ai_error = Some(error.clone());
        }
        self.toast(false, tr!("ai-could-not-generate-a-commit-message", error = error));
    }

    /// List the untracked files a request would send, ask, then send.
    fn with_reviewed(&mut self, tab: u64, kind: Reviewed) {
        let Some((path, opened)) = self.repo(tab).map(|r| (r.root().to_owned(), r.path.clone())) else { return };
        let preview_kind = match kind {
            Reviewed::Commit => PreviewKind::Commit,
            Reviewed::Stash => PreviewKind::Stash,
            Reviewed::Compose => PreviewKind::Compose,
        };
        self.ai_label = Some(tr!("ai-checking-which-files-to-share").into());
        self.spawn(move || {
            let result = ai_context::preview(Path::new(&path), preview_kind, Path::new(&opened)).map(|p| (p.id, p.files));
            super::Msg::AiPreview { tab, kind: kind as u8, result }
        });
    }

    pub(crate) fn ai_preview(&mut self, tab: u64, kind: u8, result: Result<(Option<u32>, Vec<String>), String>) {
        if self.ai_reads.is_empty() {
            self.ai_label = None;
        }
        let kind = match kind {
            0 => Reviewed::Commit,
            1 => Reviewed::Stash,
            _ => Reviewed::Compose,
        };
        let (id, files) = match result {
            Ok(r) => r,
            Err(e) if matches!(kind, Reviewed::Commit) => return self.commit_ai_failed(tab, e),
            Err(e) => return self.toast(false, e),
        };
        if id.is_none() {
            return self.ai_send(tab, kind, None);
        }
        let text = files.iter().map(|f| format!("\"{}\"", f.replace('"', "\\\""))).collect::<Vec<_>>().join("\n");
        self.dialog = Some(Dialog::new(tr!("ai-send-these-untracked-files-to-ai"), super::dialogs::Body::Text(text)).choice(tr!("ai-send-and-continue"), Kind::Primary, move |app, _| app.ai_send(tab, kind, id)));
    }

    fn ai_send(&mut self, tab: u64, kind: Reviewed, preview: Option<u32>) {
        let Some(path) = self.repo(tab).map(|r| r.root().to_owned()) else { return };
        match kind {
            Reviewed::Commit => {
                let before = self.draft(&path);
                let review = self.ai_config().review_commit_message;
                self.ai_run_for(tr!("ai-writing-a-commit-message"), Some(tab), move || {
                    let dir = Path::new(&path);
                    let files = ai_context::take_preview(dir, PreviewKind::Commit, preview)?;
                    let message = ai::commit_message(dir, None, &files)?;
                    Ok(AiOutput::CommitMessage { path, before, message, review })
                });
            }
            Reviewed::Stash => {
                let before = self.repo(tab).map(|r| r.work.stash_message.clone()).unwrap_or_default();
                self.ai_run(tr!("ai-naming-the-stash"), move || {
                    let dir = Path::new(&path);
                    let files = ai_context::take_preview(dir, PreviewKind::Stash, preview)?;
                    Ok(AiOutput::StashTitle { tab, before, text: ai::stash_message(dir, &files.text)? })
                })
            }
            Reviewed::Compose => self.ai_run(tr!("ai-grouping-your-changes-into-commits"), move || {
                let dir = Path::new(&path);
                let snapshot = gitcraft_core::actions::discard_snapshot(dir, None)?;
                let files = ai_context::take_preview(dir, PreviewKind::Compose, preview)?;
                Ok(AiOutput::Compose { tab, commits: ai::compose(dir, files)?, source: None, snapshot })
            }),
        }
    }

    pub(crate) fn ai_commit_message(&mut self, tab: u64) {
        if let Some(repo) = self.repo_mut(tab) {
            repo.work.commit_ai_error = None;
        }
        self.with_reviewed(tab, Reviewed::Commit);
    }

    pub(super) fn preview_commit_ai_context(&mut self, tab: u64) {
        let Some((path, opened)) = self.repo(tab).map(|repo| (repo.root().to_owned(), repo.path.clone())) else { return };
        let config = self.ai_config();
        self.spawn(move || {
            let review = (|| {
                let dir = Path::new(&path);
                let preview = ai_context::preview(dir, PreviewKind::Commit, Path::new(&opened))?;
                let files = ai_context::take_preview(dir, PreviewKind::Commit, preview.id)?;
                ai::preview_commit_request(dir, &files, &config)
            })();
            super::Msg::Apply(Box::new(move |app: &mut App| {
                if app.active != tab || app.dialog.is_some() || app.repo(tab).is_none_or(|repo| repo.root() != path) {
                    return;
                }
                match review {
                    Ok(text) => {
                        app.dialog = Some(Dialog::new(tr!("ai-review-commit-ai-context"), super::dialogs::Body::Mono(text))
                            .width(740.0).resizable_height(600.0).cancel_label(tr!("ai-close")));
                    }
                    Err(error) => app.toast(false, error),
                }
            }))
        });
    }

    pub(super) fn edit_ai_instruction_preset(&mut self, feature: &'static str, old: Option<String>) {
        use super::dialogs::{Field, FieldKind};
        let config = self.ai_config();
        let existing = config.instruction_presets.get(feature);
        let text = old.as_ref().and_then(|key| existing?.get(key)).map(String::as_str).unwrap_or_default();
        let fields = vec![
            Field::new("name", tr!("ai-preset-name"), FieldKind::Text),
            Field::new("text", tr!("ai-instructions"), FieldKind::Multiline(5)),
        ];
        let original = old.clone();
        let validation_original = old.clone();
        let existing_names: std::collections::HashSet<String> = existing.into_iter().flat_map(|presets| presets.keys().cloned()).collect();
        let mut dialog = Dialog::form(tr!("ai-ai-instruction-preset"), fields, tr!("ai-save-preset"), move |app, values| {
            let name = values.text("name").trim().to_owned();
            let text = values.text("text");
            let mut config = app.ai_config();
            let presets = config.instruction_presets.entry(feature.to_owned()).or_default();
            if presets.contains_key(&name) && original.as_ref() != Some(&name) {
                app.toast(false, tr!("ai-an-instruction-preset-already-has-that"));
                return;
            }
            if let Some(original) = original {
                presets.remove(&original);
            }
            presets.insert(name.clone(), text);
            config.active_instruction_presets.insert(feature.to_owned(), name);
            app.save_instruction_presets(config);
        }).text_value("name", old.as_deref().unwrap_or_default())
            .text_value("text", text)
            .checked(move |values| {
                let name = values.text("name");
                let name = name.trim();
                if name.is_empty() || values.text("text").trim().is_empty() {
                    Some(String::new())
                } else if validation_original.as_deref() != Some(name) && existing_names.contains(name) {
                    Some(tr!("ai-an-instruction-preset-already-has-that").into())
                } else {
                    None
                }
            });
        if let Some(old) = old {
            dialog = dialog.choice(tr!("ai-delete-preset"), Kind::Danger, move |app, _| {
                let mut config = app.ai_config();
                if let Some(presets) = config.instruction_presets.get_mut(feature) {
                    presets.remove(&old);
                }
                if config.active_instruction_presets.get(feature) == Some(&old) {
                    config.active_instruction_presets.remove(feature);
                }
                app.save_instruction_presets(config);
            });
            dialog.choices.swap(0, 1);
        }
        self.dialog = Some(dialog);
    }

    fn save_instruction_presets(&mut self, config: AiConfig) {
        let mut settings = self.settings.get::<serde_json::Value>("ai").filter(serde_json::Value::is_object)
            .unwrap_or_else(|| serde_json::json!({}));
        settings["instructionPresets"] = serde_json::json!(config.instruction_presets);
        settings["activeInstructionPresets"] = serde_json::json!(config.active_instruction_presets);
        self.settings.set("ai", settings);
    }

    pub(crate) fn ai_stash_title(&mut self, tab: u64) {
        self.with_reviewed(tab, Reviewed::Stash);
    }

    pub(crate) fn compose_commits(&mut self, tab: u64) {
        self.with_reviewed(tab, Reviewed::Compose);
    }

    /// A kept explanation for `key`, shown with Explain Again (which asks the AI anew). Returns whether one was kept.
    fn cached_explanation(&mut self, key: &str, again: impl FnOnce(&mut App) + 'static) -> bool {
        let Some((_, title, text)) = self.explanations.iter().find(|(k, ..)| k == key).cloned() else { return false };
        self.dialog = Some(Dialog::confirm_with(&title, &text, tr!("ai-explain-again"), false, move |app, _| again(app)).cancel_label(tr!("ai-close")));
        true
    }

    pub(crate) fn explain_commit(&mut self, tab: u64, sha: &str, summary: &str) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let key = format!("commit:{path}:{sha}");
        let (s2, summary2, k2) = (sha.to_owned(), summary.to_owned(), key.clone());
        if self.cached_explanation(&key, move |app| app.explain_now(tab, k2, ExplainWhat::Commit(s2, summary2))) {
            return;
        }
        self.explain_now(tab, key, ExplainWhat::Commit(sha.to_owned(), summary.to_owned()));
    }

    pub(crate) fn explain_branch(&mut self, tab: u64, branch: &str) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        // Kept by the branch's tip, so a branch that moved is explained again.
        let tip = self.repo(tab).and_then(|r| r.view.as_ref()).and_then(|v| v.data.refs.iter().find(|r| r.name == branch).map(|r| r.sha.clone())).unwrap_or_default();
        let key = format!("branch:{path}:{branch}:{tip}");
        let (b2, k2) = (branch.to_owned(), key.clone());
        if self.cached_explanation(&key, move |app| app.explain_now(tab, k2, ExplainWhat::Branch(b2))) {
            return;
        }
        self.explain_now(tab, key, ExplainWhat::Branch(branch.to_owned()));
    }

    fn explain_now(&mut self, tab: u64, key: String, what: ExplainWhat) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        match what {
            ExplainWhat::Commit(sha, summary) => {
                let title = tr!("ai-explain", summary = summary);
                self.ai_run(tr!("ai-explaining-the-commit"), move || Ok(AiOutput::Explain { key: Some(key), title, text: ai::explain_commit(Path::new(&path), &sha)? }));
            }
            ExplainWhat::Branch(branch) => {
                let title = tr!("ai-what-changes", branch = branch);
                self.ai_run(&tr!("ai-explaining", branch = branch), move || {
                    let dir = Path::new(&path);
                    let base = gitcraft_core::extras::default_target(dir).ok_or(tr!("ai-no-branch-to-compare-with"))?;
                    Ok(AiOutput::Explain { key: Some(key), title, text: ai::explain_branch(dir, &branch, &base)? })
                });
            }
        }
    }

    /// Recompose with AI: the commits after `base` on the checked-out branch are undone (a soft reset, which Undo
    /// reverses) and their changes are composed into new commits with AI. The working folder
    /// must be clean so nothing else is folded in.
    pub(crate) fn recompose_commits(&mut self, tab: u64, base: String, count: usize) {
        let Some(v) = self.repo(tab).and_then(|r| r.view.as_ref()) else { return };
        if !v.data.status.staged.is_empty() || !v.data.status.unstaged.is_empty() {
            return self.toast(false, tr!("ai-commit-or-stash-your-working-changes"));
        }
        let original = v.data.head_sha.clone();
        let text = tr!("ai-recompose-commits-text", count = count);
        self.dialog = Some(Dialog::confirm_with(&tr!("ai-recompose-commits-title", count = count), &text, tr!("ai-recompose"), false, move |app, _| {
            app.recompose_pending = Some((tab, RecomposeSource { base: base.clone(), original }));
            app.act(tab, Action::Reset { sha: base, mode: "soft".into() });
        }));
    }

    /// The soft reset of Recompose with AI finished: compose its changes, or stop if it failed.
    pub(crate) fn recompose_reset_done(&mut self, tab: u64, ok: bool) {
        if !self.recompose_pending.as_ref().is_some_and(|(pending, _)| *pending == tab) {
            return;
        }
        if let Some((_, source)) = self.recompose_pending.take()
            && ok
            && let Some(path) = self.repo(tab).map(|repo| repo.path.clone())
        {
            self.ai_run(tr!("ai-grouping-your-changes-into-commits"), move || {
                let snapshot = gitcraft_core::actions::discard_snapshot(Path::new(&path), None)?;
                let commits = ai::compose_tree(Path::new(&path), &source.base, &source.original)?;
                Ok(AiOutput::Compose { tab, commits, source: Some(source), snapshot })
            });
        }
    }

    /// Explain the uncommitted changes. Not kept: they change as you work.
    pub(crate) fn explain_working(&mut self, tab: u64) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        self.ai_run(tr!("ai-explaining-the-working-changes"), move || Ok(AiOutput::Explain { key: None, title: tr!("ai-explain-working-changes").into(), text: ai::explain_working(Path::new(&path))? }));
    }

    #[allow(clippy::too_many_arguments)]
    pub(crate) fn ai_resolve_conflict(&mut self, tab: u64, base: String, ours: String, theirs: String, file: String, editor: u64, revision: u64) {
        self.ai_run(tr!("ai-merging-both-sides"), move || {
            let (text, notes) = ai::resolve_conflict(&base, &ours, &theirs, &file)?;
            Ok(AiOutput::Merge { tab, editor, revision, text, notes, file })
        });
        if let Some(r) = self.repo_mut(tab) {
            r.conflict_ui.ai_busy = true;
        }
    }

    pub(crate) fn ai_pull_request(&mut self, tab: u64, request: u64, source: String, target: String) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        self.ai_run(tr!("ai-writing-the-pull-request"), move || {
            let (title, body) = ai::pull_request_text(Path::new(&path), &source, &target)?;
            Ok(AiOutput::PullText { tab, request, title, body })
        });
    }
}

/// What an explanation is of.
enum ExplainWhat {
    Commit(String, String),
    Branch(String),
}

#[cfg(test)]
mod tests {
    use super::*;
    use gitcraft_core::actions::ActionResult;
    use std::io::{BufRead, Read, Write};
    use std::time::{Duration, Instant};

    /// A loopback stand-in for an AI server that gives the same commit message every time.
    fn server(requests: usize) -> String {
        let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
        let url = format!("http://{}/v1", listener.local_addr().unwrap());
        std::thread::spawn(move || {
            for stream in listener.incoming().take(requests) {
                let mut stream = std::io::BufReader::new(stream.unwrap());
                let mut length = 0;
                let mut line = String::new();
                loop {
                    line.clear();
                    if stream.read_line(&mut line).unwrap() == 0 || line == "\r\n" { break; }
                    if let Some(value) = line.to_ascii_lowercase().strip_prefix("content-length:") {
                        length = value.trim().parse().unwrap();
                    }
                }
                stream.read_exact(&mut vec![0; length]).unwrap();
                let body = serde_json::json!({ "choices": [{ "finish_reason": "stop", "message": { "content": "{\"summary\":\"Mock summary\",\"description\":\"\"}" } }] }).to_string();
                write!(stream.get_mut(), "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}", body.len()).unwrap();
            }
        });
        url
    }

    fn wait(app: &mut App, what: &str, done: impl Fn(&App) -> bool) {
        let started = Instant::now();
        while !done(app) {
            assert!(started.elapsed() < Duration::from_secs(30), "{what}");
            for msg in app.inbox.take() {
                app.handle(msg);
            }
            std::thread::sleep(Duration::from_millis(10));
        }
    }

    /// The commit box keys its draft by the repository's root, which is not always how the tab's
    /// folder is spelled: Open Repository passes Git's forward slashes on Windows, and a launch
    /// can name a subfolder.
    #[test]
    fn what_is_written_for_the_commit_box_reaches_it_however_the_repository_was_opened() {
        let d = std::env::temp_dir().join(format!("gitcraft-test-draft-key-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&d);
        std::fs::create_dir_all(d.join("sub")).unwrap();
        let git = |args: &[&str]| assert!(gitcraft_core::git::run(&d, args).ok, "{args:?}");
        git(&["init", "-q"]);
        git(&["config", "user.name", "Test"]);
        git(&["config", "user.email", "t@example.com"]);
        std::fs::write(d.join("sub/file.txt"), "one\n").unwrap();
        git(&["add", "-A"]);

        let cc = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&cc, super::super::StartOptions::default(), crate::settings::Store::in_memory());
        app.settings.set("ai", serde_json::json!({ "provider": "custom", "endpoint": server(2), "defaultModel": "local" }));
        let root = gitcraft_core::git::repo_root(&d).unwrap().to_string_lossy().into_owned();
        let subfolder = d.join("sub").to_string_lossy().into_owned();
        for (tab, opened) in [(1, root), (2, subfolder)] {
            let view = gitcraft_core::session::open_repo(&app.engine, &opened, None, None).unwrap();
            let box_key = view.path.clone();
            app.ensure_repo(tab, &opened);
            app.repo_mut(tab).unwrap().view = Some(view);
            app.active = tab;

            app.set_draft(&box_key, Default::default());
            app.ai_commit_message(tab);
            wait(&mut app, &format!("the message never reached the box for {opened}"), |app| {
                if let Some(error) = &app.repo(tab).unwrap().work.commit_ai_error { panic!("{error}"); }
                app.draft(&box_key).summary == "Mock summary"
            });

            // Committing it empties the box.
            app.repo_mut(tab).unwrap().work.submitted = Some(super::super::right::Submitted { draft: app.draft(&box_key), ..Default::default() });
            let commit = Action::Commit { summary: "Mock summary".into(), description: String::new(), amend: false, stage_all: false, skip_hooks: false, strip_comments: false, sign_off: false };
            app.acted(tab, commit, true, None, ActionResult { ok: true, message: String::new() }, false);
            assert!(app.draft(&box_key) == Default::default(), "the committed message stayed in the box for {opened}");

            // A squash merge offers its message to the same box.
            app.pending_drafts.clear();
            app.squash_done(tab, "topic", Some("main"));
            assert_eq!(app.pending_drafts.first().map(|(key, _)| key.as_str()), Some(box_key.as_str()));

            // Discard all asks first, however the repository was opened.
            app.dialog = None;
            app.repo_mut(tab).unwrap().view.as_mut().unwrap().data.status = gitcraft_core::git::try_status(&d).unwrap();
            app.confirm_discard_all(tab);
            wait(&mut app, &format!("Discard all never asked for {opened}"), |app| {
                app.dialog.as_ref().is_some_and(|dialog| dialog.title == tr!("panels-discard-all-changes"))
            });
            app.dialog = None;
        }
        let _ = std::fs::remove_dir_all(&d);
    }
}
