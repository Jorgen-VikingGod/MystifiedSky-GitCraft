//! What the menus and buttons ask for: prompts for branch and tag names, ref visibility,
//! bisect, history filters, remotes, worktrees, submodules, Gitflow, patches and links.

use super::App;
use super::dialogs::{Body, Dialog, Field, FieldKind, Values};
use super::prefs_ui::Target;
use super::repo::{HistoryMode, HistoryTarget, Selection};
use super::widgets::Kind;
use gitcraft_core::actions::Action;
use gitcraft_core::git::{HistoryFilter, RefKind};
use gitcraft_core::worktrees::{self, CreationCheck, RemovalState};
use std::collections::{BTreeMap, HashMap};
use std::path::Path;

fn s(v: &Values, key: &str) -> String {
    v.text(key).trim().to_owned()
}

struct WorktreeForm {
    folder: String,
    branch: String,
    new_branch: bool,
    start: Option<String>,
}

fn tag_context(path: &str, target: &str) -> Result<(String, String), String> {
    let dir = Path::new(path);
    let revision = gitcraft_core::git::run(dir, &["rev-parse", "--verify", "--end-of-options", &format!("{target}^{{commit}}")]);
    if !revision.ok {
        return Err("Select a commit before creating a tag.".into());
    }
    let commit = gitcraft_core::session::commit_details(path, revision.stdout.trim())?;
    let keys = ["tag.gpgsign", "tag.forcesignannotated", "gpg.format", "user.signingkey"].map(str::to_owned);
    let config = gitcraft_core::prefs::config_get(Some(dir), "", &keys);
    let on = |key: &str| config.get(key).is_some_and(|value| value == "true");
    let configured = |key: &str| config.get(key).map(String::as_str).filter(|value| !value.is_empty());
    let signing = if on("tag.gpgsign") {
        "Git signs all tags"
    } else if on("tag.forcesignannotated") {
        "Git signs annotated tags"
    } else {
        "Git tag signing is off"
    };
    let signing = if on("tag.gpgsign") || on("tag.forcesignannotated") {
        let format = configured("gpg.format").unwrap_or("openpgp");
        let key = configured("user.signingkey").unwrap_or("Git's default key");
        format!("{signing} · {format} · {key}")
    } else {
        signing.to_owned()
    };
    let note = format!("Commit {}\n{}\n\nSigning on open · {signing}", commit.sha, commit.summary);
    Ok((commit.sha, note))
}

fn read_upstream_comparison(dir: &Path, name: String) -> Result<super::repo::UpstreamComparison, String> {
    use gitcraft_core::git;
    let full = format!("refs/heads/{name}");
    let details = git::run(dir, &["for-each-ref", "--count=1",
        "--format=%(refname)%00%(objectname)%00%(upstream)%00%(upstream:short)%00%(upstream:remotename)", "--", &full]);
    if !details.ok {
        return Err(details.message());
    }
    let mut fields = details.stdout.trim_end_matches(['\r', '\n']).split('\0');
    if fields.next() != Some(full.as_str()) {
        return Err(format!("The local branch {name} is no longer available."));
    }
    let Some(local) = fields.next().filter(|value| !value.is_empty()) else {
        return Err(format!("The local branch {name} is no longer available."));
    };
    let Some(upstream_ref) = fields.next().filter(|value| !value.is_empty()) else {
        return Err(format!("{name} has no upstream branch configured."));
    };
    let upstream = fields.next().filter(|value| !value.is_empty()).unwrap_or(upstream_ref);
    let remote = fields.next().filter(|value| !value.is_empty() && *value != ".").map(str::to_owned);
    let tip = git::run(dir, &["rev-parse", "--verify", "--end-of-options", &format!("{upstream_ref}^{{commit}}")]);
    if !tip.ok {
        return Err(format!("The upstream {upstream} is missing locally. Fetch its remote or update the branch's upstream."));
    }
    Ok(super::repo::UpstreamComparison {
        local: (name, local.to_owned()),
        upstream: (upstream.to_owned(), tip.stdout.trim().to_owned()),
        remote,
        fetch_note: String::new(),
    })
}

fn submodule_dialog(tab: u64, file: String, details: gitcraft_core::manage::SubmoduleDetails) -> Dialog {
    let safe_url = gitcraft_core::git::redact_diagnostic(&details.url);
    let status = if details.conflicted {
        "Unresolved gitlink conflict"
    } else {
        match (details.checked_out.as_ref(), details.dirty) {
            (None, _) => "No checkout",
            (Some(_), Some(true)) => "Checkout has local changes",
            (Some(_), Some(false)) => "Checkout is clean",
            (Some(_), None) => "Checkout status unavailable",
        }
    };
    let intro = format!("Path  {file}\nConfigured URL  {safe_url}\n\nRecorded in parent HEAD  {}\nStaged in parent index  {}\nChecked out  {}\n{status}",
        details.recorded.as_deref().unwrap_or("—"), details.staged.as_deref().unwrap_or("—"), details.checked_out.as_deref().unwrap_or("—"));
    let original = details.url.clone();
    Dialog::new("Submodule details", Body::Form {
        intro,
        fields: vec![Field::new("url", "New remote URL", FieldKind::Text).placeholder("Leave empty to inspect only")],
        grid: false,
    }).width(580.0).cancel_label("Close")
        .choice("Review URL Change", Kind::Primary, move |app, values| {
            let url = s(values, "url");
            let destination = gitcraft_core::git::redact_diagnostic(&url);
            let sync = if details.registered {
                "Git will also synchronize the remote URL for this registered submodule."
            } else {
                "Git will use the new URL the next time this submodule is initialized."
            };
            let body = format!(".gitmodules · submodule.{}.url\n\nCurrent\n{safe_url}\n\nNew\n{destination}\n\n{sync}\nThe recorded revision and working files stay as they are.", details.name);
            let action = Action::SubmoduleSetUrl { path: file, config_token: details.config_token, url };
            app.dialog = Some(Dialog::confirm_with("Review submodule URL change", &body, "Update URL", false, move |app, _| app.act(tab, action)).width(580.0));
        })
        .checked(move |values| {
            let url = s(values, "url");
            if url.is_empty() || url == original { return Some(String::new()); }
            gitcraft_core::manage::validate_submodule_url(&url).err()
        })
}

fn history_filter_from_fields(values: &Values) -> HistoryFilter {
    HistoryFilter {
        author: Some(s(values, "author")),
        path: Some(s(values, "path")),
        text: Some(values.text("text")),
        mode: Some(s(values, "mode")),
        from_date: Some(s(values, "from")),
        through_date: Some(s(values, "through")),
    }
}

impl App {
    pub(crate) fn confirm_act(&mut self, tab: u64, title: &str, text: &str, confirm: &str, action: Action) {
        self.dialog = Some(Dialog::confirm_with(title, text, confirm, true, move |app, _| app.act(tab, action)));
    }

    pub(crate) fn copy(&mut self, text: &str) {
        self.ctx.copy_text(text.to_owned());
        self.toast(true, "Copied to clipboard");
    }

    /// A failure also goes to the bell's list.
    pub(super) fn notice_enabled(&self, category: super::NoticeCategory) -> bool {
        category.preference().is_none_or(|key| self.settings.flag(key, true))
    }

    pub(super) fn notify(&mut self, text: &str, repository: Option<(String, String)>, action: Option<&'static str>, category: super::NoticeCategory) {
        if !self.notice_enabled(category) {
            return;
        }
        let title = action.zip(repository.as_ref()).map(|(action, (_, name))| format!("{action} in {name}"));
        self.notices.push(super::Notice { text: text.to_owned(), repository, action, at: chrono::Local::now().timestamp(), read: false, category });
        if self.notices.len() > 100 {
            self.notices.remove(0);
        }
        if self.settings.flag("desktopNotifications", false) && !self.ctx.input(|i| i.focused) {
            super::platform::desktop_notification(title.as_deref().unwrap_or("GitCraft"), text);
        }
    }

    /// A name for a branch or tag, checked by Git as it is typed.
    fn ref_prompt(&mut self, tab: u64, title: &str, label: &str, value: &str, confirm: &str, kind: &'static str, extra: Option<&str>, then: impl Fn(&mut App, &Values) + 'static) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let ref_kind = if kind == "branch" { RefKind::Local } else { RefKind::Tag };
        let names: Vec<String> = self.repo(tab).and_then(|r| r.view.as_ref()).map(|v| {
            v.data.refs.iter().filter(|r| r.kind == ref_kind).map(|r| r.name.clone()).collect()
        }).unwrap_or_default();
        let mut fields = vec![Field::new("value", label, FieldKind::Text)];
        if let Some(extra) = extra {
            fields.push(Field::new("extra", extra, FieldKind::Multiline(5)));
        }
        let cache: std::cell::RefCell<HashMap<String, Option<String>>> = Default::default();
        let mut d = Dialog::new(title, Body::Form { intro: String::new(), fields, grid: false })
            .text_value("value", value)
            .checked(move |v| {
                let name = v.text("value");
                if name.trim().is_empty() {
                    return Some(String::new());
                }
                let normalized = if kind == "branch" { name.trim().replace(' ', "-") } else { name.trim().to_owned() };
                if names.contains(&normalized) {
                    return Some(format!("The {kind} {normalized} already exists."));
                }
                let mut c = cache.borrow_mut();
                let result = c.entry(name.clone()).or_insert_with(|| gitcraft_core::actions::validate_ref_name(Path::new(&path), kind, &name).err());
                result.clone()
            })
            .retry_choice(confirm, Kind::Primary, then);
        d.stay_open = true;
        self.dialog = Some(d);
    }

    pub(crate) fn prompt_branch(&mut self, tab: u64, at: Option<String>, checkout: bool) {
        let title = if at.is_some() { "Create branch here" } else { "Create branch" };
        self.ref_prompt(tab, title, "Branch name", "", "Create Branch", "branch", None, move |app, v| app.act_from_ref_dialog(tab, Action::CreateBranch { name: s(v, "value"), at: at.clone(), checkout }));
    }

    pub(crate) fn prompt_tag(&mut self, tab: u64, at: Option<String>, annotated: bool, name: String) {
        let Some(path) = self.repo(tab).map(|repo| repo.path.clone()) else { return };
        let title = if annotated { "Create annotated tag" } else { "Create tag" };
        let dialog = Dialog::new(title, Body::Text("Reading the target commit and tag signing settings…".into()));
        let token = dialog.token;
        self.show_dialog(dialog);
        self.spawn(move || {
            let context = tag_context(&path, at.as_deref().unwrap_or("HEAD"));
            super::Msg::Apply(Box::new(move |app| {
                if app.dialog.as_ref().is_none_or(|dialog| dialog.token != token) {
                    return;
                }
                let (sha, intro) = match context {
                    Ok(context) => context,
                    Err(error) => {
                        app.show_dialog(Dialog::new(title, Body::Info(error)).cancel_label("Close"));
                        return;
                    }
                };
                app.show_tag_form(tab, title, annotated, &name, sha, intro);
            }))
        });
    }

    pub(super) fn show_tag_form(&mut self, tab: u64, title: &str, annotated: bool, name: &str, sha: String, intro: String) {
        let extra = if annotated { "Annotation message" } else { "Annotation message (optional)" };
        self.ref_prompt(tab, title, "Tag name", name, "Create Tag", "tag", Some(extra), move |app, v| {
            let message = v.text("extra");
            app.act_from_ref_dialog(tab, Action::CreateTag {
                name: s(v, "value"), at: Some(sha.clone()), message: (!message.trim().is_empty()).then_some(message),
            });
        });
        if let Some(dialog) = &mut self.dialog {
            dialog.width = dialog.width.max(550.0);
            if let Body::Form { intro: text, .. } = &mut dialog.body {
                *text = intro;
            }
            if annotated {
                let valid_name = dialog.check.take();
                dialog.check = Some(Box::new(move |values| {
                    valid_name.as_ref().and_then(|check| check(values)).or_else(|| {
                        values.text("extra").trim().is_empty().then(|| "Enter an annotation message.".into())
                    })
                }));
            }
        }
    }

    pub(crate) fn prompt_rename_branch(&mut self, tab: u64, old: &str) {
        let old = old.to_owned();
        self.ref_prompt(tab, &format!("Rename {old}"), "New branch name", &old.clone(), "Rename", "branch", None, move |app, v| app.act_from_ref_dialog(tab, Action::RenameBranch { old: old.clone(), new: s(v, "value") }));
    }

    pub(crate) fn prompt_stash_branch(&mut self, tab: u64, index: usize, sha: String) {
        self.ref_prompt(tab, "Create branch from stash", "Branch name", "", "Create Branch", "branch", None, move |app, v| {
            app.dialog = None;
            app.act(tab, Action::StashBranch { index, expected: Some(sha.clone()), name: s(v, "value") });
        });
    }

    pub(crate) fn prompt_stash(&mut self, tab: u64, mode: &'static str) {
        let title = match mode {
            "keep" => "Stash changes and keep staged",
            "untracked" => "Stash untracked files only",
            _ => "Stash changes",
        };
        let d = Dialog::prompt(title, "Stash title (optional)", "", "Stash", move |app, v| {
            let message = v.text("value").trim().to_owned();
            let action = match mode {
                "keep" => Action::StashKeepIndex { message },
                "untracked" => Action::StashUntracked { message },
                _ => Action::Stash { message },
            };
            app.act(tab, action);
        });
        let mut d = d;
        d.check = None;
        self.dialog = Some(d);
    }

    /// "Set Upstream" for the checked-out branch, when a pull found none.
    pub(crate) fn prompt_upstream(&mut self, tab: u64) {
        let Some(v) = self.repo(tab).and_then(|r| r.view.as_ref()) else { return };
        let Some(head) = v.data.head_branch.clone() else { return };
        if !v.data.refs.iter().any(|r| r.kind == RefKind::Remote) {
            return self.toast(false, "Set an upstream branch before pulling.");
        }
        self.dialog = Some(Dialog::confirm_with("Set an upstream branch?", "Choose the remote branch this local branch should pull from.", "Choose upstream", false, move |app, _| app.prompt_upstream_for(tab, &head)));
    }

    pub(crate) fn compare_branch_upstream(&mut self, tab: u64, name: String) {
        let Some(repo) = self.repo(tab) else { return };
        let path = repo.path.clone();
        let fetch_history = repo.fetch_history.clone();
        let token = Dialog::new("Compare with upstream", Body::Text("Reading the local and upstream branch tips…".into()));
        let request = token.token;
        self.show_dialog(token);
        self.spawn(move || {
            let comparison = read_upstream_comparison(Path::new(&path), name).map(|mut comparison| {
                if let Some(remote) = comparison.remote.as_deref() {
                    comparison.fetch_note = fetch_history.describe(Some(remote));
                }
                comparison
            });
            super::Msg::Apply(Box::new(move |app| {
                if app.dialog.as_ref().is_none_or(|dialog| dialog.token != request) {
                    return;
                }
                match comparison {
                    Ok(comparison) => {
                        app.dialog = None;
                        if let Some(repo) = app.repo_mut(tab).filter(|repo| repo.path == path) {
                            repo.ui.compare_with_upstream(comparison);
                        }
                    }
                    Err(error) => app.show_dialog(Dialog::new("Compare with upstream", Body::Info(error)).cancel_label("Close")),
                }
            }))
        });
    }

    pub(crate) fn prompt_upstream_for(&mut self, tab: u64, branch: &str) {
        let Some(v) = self.repo(tab).and_then(|r| r.view.as_ref()) else { return };
        let Some(r) = v.data.refs.iter().find(|r| r.kind == RefKind::Local && r.name == branch) else { return };
        let mut options: Vec<_> = v.data.refs.iter().filter(|r| r.kind == RefKind::Remote)
            .map(|r| (r.full.clone(), r.name.clone())).collect();
        let guess = options.iter().find(|(_, name)| *name == r.upstream)
            .or_else(|| options.iter().find(|(_, name)| name.ends_with(&format!("/{branch}"))))
            .or_else(|| options.first()).map(|(full, _)| full.clone());
        if options.is_empty() && r.upstream.is_empty() {
            return self.toast(false, "Fetch a remote to list its branches.");
        }
        if !r.upstream.is_empty() {
            options.push((String::new(), "Stop tracking".into()));
        }
        let branch = branch.to_owned();
        let fields = vec![Field::new("value", "Remote branch", FieldKind::Select(options))];
        self.dialog = Some(Dialog::new("Set Upstream", Body::Form { intro: format!("Choose an upstream for {branch}."), fields, grid: false })
            .text_value("value", guess.as_deref().unwrap_or_default())
            .choice("Set Upstream", Kind::Primary, move |app, v| app.act(tab, Action::SetUpstream { branch, upstream: s(v, "value") })));
    }

    /// Hide or solo a ref (`key` "hidden" or "solo"), or show it again.
    pub(crate) fn toggle_ref_list(&mut self, tab: u64, key: &str, full: &str) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let mut all: HashMap<String, Vec<String>> = self.settings.get(key).unwrap_or_default();
        let list = all.entry(path).or_default();
        if let Some(i) = list.iter().position(|x| x == full) {
            list.remove(i);
        } else {
            list.push(full.to_owned());
        }
        self.settings.set(key, all);
        self.load_repo(tab);
    }

    pub(crate) fn set_hidden_many(&mut self, tab: u64, fulls: Vec<String>, hide: bool) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let mut all: HashMap<String, Vec<String>> = self.settings.get("hidden").unwrap_or_default();
        let list = all.entry(path).or_default();
        if hide {
            for f in fulls {
                if !list.contains(&f) {
                    list.push(f);
                }
            }
        } else {
            list.retain(|x| !fulls.contains(x));
        }
        self.settings.set("hidden", all);
        self.load_repo(tab);
    }

    pub(crate) fn clear_solo(&mut self, tab: u64) {
        self.clear_list(tab, "solo");
    }

    pub(crate) fn clear_list(&mut self, tab: u64, key: &str) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let mut all: HashMap<String, Vec<String>> = self.settings.get(key).unwrap_or_default();
        all.insert(path, Vec::new());
        self.settings.set(key, all);
        self.load_repo(tab);
    }

    /// Copy a repository's hidden, soloed and pinned refs to another folder (a new worktree of it).
    pub(crate) fn inherit_view(&mut self, source: &str, target: &str) {
        for key in ["hidden", "solo"] {
            let mut all: HashMap<String, Vec<String>> = self.settings.get(key).unwrap_or_default();
            if let Some(list) = all.get(source).cloned().filter(|l| !l.is_empty()) {
                all.insert(target.to_owned(), list);
                self.settings.set(key, all);
            }
        }
        let mut pinned: HashMap<String, String> = self.settings.get("pinned").unwrap_or_default();
        if let Some(p) = pinned.get(source).cloned() {
            pinned.insert(target.to_owned(), p);
            self.settings.set("pinned", pinned);
        }
    }

    pub(crate) fn toggle_pinned(&mut self, tab: u64, full: &str) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let mut all: HashMap<String, String> = self.settings.get("pinned").unwrap_or_default();
        if all.get(&path).map(String::as_str) == Some(full) {
            all.remove(&path);
        } else {
            all.insert(path, full.to_owned());
        }
        self.settings.set("pinned", all);
        self.load_repo(tab);
    }

    pub(crate) fn run_bisect(&mut self, tab: u64, mode: &str, commit: Option<String>, good: Option<String>) {
        self.act(tab, Action::Bisect { mode: mode.into(), commit, good });
        if let Some(r) = self.repo_mut(tab) {
            r.ui.select(Selection::Wip);
        }
    }

    pub(crate) fn edit_history_filter(&mut self, tab: u64) {
        let current = self.repo(tab).and_then(|r| r.ui.history_filter.clone()).unwrap_or_default();
        self.history_filter_form(tab, current);
    }

    fn history_filter_form(&mut self, tab: u64, current: HistoryFilter) {
        let Some(path) = self.repo(tab).map(|repo| repo.path.clone()) else { return; };
        let fields = vec![
            Field::new("author", "Authors", FieldKind::Multiline(2)).placeholder("Name or email, one per line"),
            Field::new("from", "Committer date from (UTC)", FieldKind::Text).placeholder("YYYY-MM-DD"),
            Field::new("through", "Committer date through (UTC)", FieldKind::Text).placeholder("YYYY-MM-DD"),
            Field::new("path", "File or folder path", FieldKind::Text).placeholder("src/components"),
            Field::new("text", "Changes containing", FieldKind::Text),
            Field::new("mode", "Content search", FieldKind::Select(vec![("text".into(), "Added or removed text".into()), ("regex".into(), "Added or removed lines matching a regular expression".into())])),
        ];
        let mut dialog = Dialog::new("Filter commit history", Body::Form { intro: "Search the selected branches across their full history. Enter one author per line to match any of them.".into(), fields, grid: false })
            .width(510.0)
            .text_value("author", current.author.as_deref().unwrap_or_default())
            .text_value("from", current.from_date.as_deref().unwrap_or_default())
            .text_value("through", current.through_date.as_deref().unwrap_or_default())
            .text_value("path", current.path.as_deref().unwrap_or_default())
            .text_value("text", current.text.as_deref().unwrap_or_default())
            .text_value("mode", current.mode.as_deref().unwrap_or("text"))
            .choice("Save filter…", Kind::Default, move |app, values| {
                let filter = history_filter_from_fields(values);
                if let Err(error) = filter.validate() {
                    app.toast(false, error);
                    return app.history_filter_form(tab, filter);
                }
                if !filter.is_active() {
                    app.toast(false, "Enter at least one history filter before saving.");
                    return app.history_filter_form(tab, filter);
                }
                app.save_history_filter_prompt(tab, filter);
            });
        if !self.saved_history_filters(&path).is_empty() {
            dialog = dialog.choice("Saved filters\u{2026}", Kind::Default, move |app, _| app.saved_history_filter_picker(tab));
        }
        let dialog = dialog.choice("Apply filters", Kind::Primary, move |app, v| {
                let filter = history_filter_from_fields(v);
                if let Err(error) = filter.validate() {
                    app.toast(false, error);
                    return app.history_filter_form(tab, filter);
                }
                app.set_history_filter(tab, filter.is_active().then_some(filter));
            });
        self.dialog = Some(dialog);
    }

    fn saved_history_filters(&self, path: &str) -> BTreeMap<String, HistoryFilter> {
        self.repo_pref(path, "historyFilters").and_then(|value| serde_json::from_value(value).ok()).unwrap_or_default()
    }

    fn save_history_filter_prompt(&mut self, tab: u64, filter: HistoryFilter) {
        let Some(path) = self.repo(tab).map(|repo| repo.path.clone()) else { return; };
        self.dialog = Some(Dialog::prompt("Save history filter", "Filter name", "", "Save and apply", move |app, values| {
            let name = s(values, "value");
            if name.is_empty() || name.chars().count() > 80 {
                app.toast(false, "Enter a filter name of 1 to 80 characters.");
                return app.save_history_filter_prompt(tab, filter);
            }
            let mut saved = app.saved_history_filters(&path);
            if saved.contains_key(&name) {
                app.toast(false, "That name already exists. Choose another name or remove the saved filter.");
                return app.save_history_filter_prompt(tab, filter);
            }
            saved.insert(name, filter.clone());
            app.set_pref(&Target::Repo(path, "historyFilters".into()), serde_json::json!(saved));
            app.set_history_filter(tab, Some(filter));
        }));
    }

    fn saved_history_filter_picker(&mut self, tab: u64) {
        let Some(path) = self.repo(tab).map(|repo| repo.path.clone()) else { return; };
        let saved = self.saved_history_filters(&path);
        let Some(first) = saved.keys().next() else { return; };
        let options = saved.keys().map(|name| (name.clone(), name.clone())).collect();
        let field = Field::new("filter", "Saved filter", FieldKind::Select(options));
        self.dialog = Some(Dialog::new("Saved history filters", Body::Form { intro: "Filters are saved for this repository.".into(), fields: vec![field], grid: false })
            .text_value("filter", first)
            .choice("Delete saved filter", Kind::Danger, move |app, values| {
                let mut saved = app.saved_history_filters(&path);
                saved.remove(&values.text("filter"));
                app.set_pref(&Target::Repo(path, "historyFilters".into()), serde_json::json!(saved));
                app.edit_history_filter(tab);
            })
            .choice("Apply filter", Kind::Primary, move |app, values| {
                if let Some(filter) = saved.get(&values.text("filter")) {
                    if let Err(error) = filter.validate() { return app.toast(false, error); }
                    app.set_history_filter(tab, Some(filter.clone()));
                }
            }));
    }

    pub(crate) fn set_history_filter(&mut self, tab: u64, filter: Option<HistoryFilter>) {
        if let Some(r) = self.repo_mut(tab) {
            r.ui.history_filter = filter;
            r.ui.select(Selection::Wip);
        }
        self.load_repo(tab);
    }

    pub(crate) fn open_history(&mut self, tab: u64, file: &str, mode: HistoryMode) {
        self.open_history_at(tab, file, mode, None);
    }

    pub(crate) fn open_history_at(&mut self, tab: u64, file: &str, mode: HistoryMode, start: Option<String>) {
        if let Some(r) = self.repo_mut(tab) {
            r.ui.history = Some(HistoryTarget { file: file.to_owned(), mode, sha: start.clone(), start });
            r.ui.diff = None;
        }
    }

    pub(crate) fn add_remote(&mut self, tab: u64) {
        self.remote_dialog(tab);
    }

    pub(crate) fn open_remote_details(&mut self, tab: u64, name: String) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let title = format!("Remote details · {name}");
        let dialog = Dialog::new(&title, Body::Text("Reading remote destinations…".into()));
        let token = dialog.token;
        self.show_dialog(dialog);
        self.spawn(move || {
            let destinations = gitcraft_core::manage::remote_destinations(Path::new(&path), &name);
            super::Msg::Apply(Box::new(move |app| {
                if app.dialog.as_ref().is_none_or(|dialog| dialog.token != token) {
                    return;
                }
                let Some(view) = app.repo(tab).and_then(|repo| repo.view.as_ref()) else { return };
                let mut upstreams: Vec<_> = view.data.refs.iter()
                    .filter(|branch| branch.kind == RefKind::Local && super::ctxmenu::split_remote(view, &branch.upstream).is_some_and(|(remote, _)| remote == name))
                    .map(|branch| (branch.name.clone(), branch.upstream.clone(), branch.upstream_gone, view.data.head_branch.as_deref() == Some(branch.name.as_str())))
                    .collect();
                upstreams.sort_by(|a, b| b.3.cmp(&a.3).then_with(|| a.0.cmp(&b.0)));
                let body = Body::Custom(Box::new(move |_, ui| {
                    let c = super::theme::p();
                    let url = |ui: &mut egui::Ui, value: &str| {
                        let shown = gitcraft_core::git::redact_diagnostic(value);
                        ui.add(egui::Label::new(egui::RichText::new(shown).monospace().size(12.0)).wrap().selectable(true));
                    };
                    for (heading, result) in [
                        ("Fetch", destinations.fetch.as_ref().map(std::slice::from_ref)),
                        ("Push", destinations.push.as_deref()),
                    ] {
                        ui.label(egui::RichText::new(heading).strong().size(13.0));
                        match result {
                            Ok(urls) => {
                                for value in urls {
                                    url(ui, value);
                                }
                            }
                            Err(error) => {
                                ui.add(egui::Label::new(egui::RichText::new(error).color(super::theme::WARN)).wrap());
                            }
                        }
                        ui.add_space(6.0);
                    }
                    ui.separator();
                    ui.label(egui::RichText::new("Tracking branches").strong().size(13.0));
                    if upstreams.is_empty() {
                        ui.label(egui::RichText::new("No local branches track this remote.").color(c.fg3));
                    }
                    for (branch, upstream, gone, current) in &upstreams {
                        ui.horizontal_wrapped(|ui| {
                            ui.label(egui::RichText::new(branch).strong());
                            if *current {
                                ui.label(egui::RichText::new("Current").color(c.link).size(11.5));
                            }
                            ui.label("tracks");
                            ui.label(upstream);
                            if *gone {
                                ui.colored_label(super::theme::WARN, "Missing locally");
                            }
                        });
                    }
                    false
                }));
                app.show_dialog(Dialog::new(&title, body).width(620.0).cancel_label("Close")
                    .choice("Edit Remote", Kind::Default, move |app, _| app.edit_remote(tab, &name)));
            }))
        });
    }

    pub(crate) fn edit_remote(&mut self, tab: u64, name: &str) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let fetch = gitcraft_core::manage::configured_remote_url(Path::new(&path), name, false);
        let push = gitcraft_core::manage::configured_remote_url(Path::new(&path), name, true);
        let fields = vec![Field::new("name", "Name", FieldKind::Text), Field::new("url", "Fetch URL", FieldKind::Text),
            Field::new("push", "Push URL", FieldKind::Text).placeholder("Use Git's configured default")];
        let old = name.to_owned();
        let d = Dialog::form("Edit Remote", fields, "Save", move |app, v| app.act(tab, Action::RemoteEdit { name: old, new_name: s(v, "name"), url: s(v, "url"), push_url: s(v, "push") }))
            .text_value("name", name)
            .text_value("url", &fetch)
            .text_value("push", &push)
            .checked(|values| (values.text("url").trim().is_empty()).then(|| "Enter a fetch URL.".into()));
        self.dialog = Some(d);
    }

    pub(crate) fn remove_remote(&mut self, tab: u64, name: &str) {
        self.confirm_act(tab, &format!("Remove {name}?"), "The remote and its remote-tracking branches are removed from this repository. Nothing on the server changes.", "Remove", Action::RemoteRemove { name: name.to_owned() });
    }

    pub(crate) fn add_worktree(&mut self, tab: u64, start: Option<String>) {
        let Some(v) = self.repo(tab).and_then(|r| r.view.as_ref()) else { return };
        let sep = if v.path.contains('\\') { "\\" } else { "/" };
        let parent = v.path.rsplit_once(['/', '\\']).map_or(v.path.as_str(), |(p, _)| p).to_owned();
        let folder = format!("{parent}{sep}{}-worktree", v.name);
        self.worktree_form(tab, WorktreeForm { folder, branch: String::new(), new_branch: true, start }, None);
    }

    fn worktree_form(&mut self, tab: u64, form: WorktreeForm, error: Option<String>) {
        let new_label = match &form.start {
            Some(s) => format!("Create a new branch from {}", s.chars().take(8).collect::<String>()),
            None => "Create this as a new branch from the checked-out commit".into(),
        };
        let fields = vec![
            Field::new("path", "Folder for the worktree", FieldKind::Folder),
            Field::new("branch", "Branch", FieldKind::Text).placeholder("existing branch, or a new branch name"),
            Field::new("new", &new_label, FieldKind::Check),
        ];
        let mut dialog = Dialog::new("Add a new worktree", Body::Form { intro: "A worktree is a second working folder for the same repository, with its own branch checked out.".into(), fields, grid: false })
            .text_value("path", &form.folder)
            .text_value("branch", &form.branch)
            .flag_value("new", form.new_branch)
            .choice("Create Worktree", Kind::Primary, move |app, values| {
                app.review_worktree_creation(tab, WorktreeForm {
                    folder: s(values, "path"),
                    branch: s(values, "branch"),
                    new_branch: values.flag("new"),
                    start: form.start,
                });
            });
        dialog.error = error;
        self.dialog = Some(dialog);
    }

    fn review_worktree_creation(&mut self, tab: u64, form: WorktreeForm) {
        let Some(repo) = self.repo(tab).map(|repo| repo.path.clone()) else { return };
        let dialog = Dialog::new("Add a new worktree", Body::Text("Checking the folder and branch…".into()));
        let token = dialog.token;
        self.dialog = Some(dialog);
        self.spawn(move || {
            let review = worktrees::review_creation(Path::new(&repo), &form.folder, &form.branch, form.new_branch);
            super::Msg::Apply(Box::new(move |app| {
                if !app.finish_worktree_check(token, tab, &repo) { return }
                match review {
                    Ok(CreationCheck::Ready(path)) => app.act(tab, Action::WorktreeAdd {
                        path, branch: form.branch, new_branch: form.new_branch, start: form.start,
                    }),
                    Ok(CreationCheck::Existing { path, message, openable }) => {
                        let mut dialog = Dialog::new("Worktree already exists", Body::Text(message))
                            .choice("Edit Details", Kind::Default, move |app, _| app.worktree_form(tab, form, None));
                        if openable {
                            dialog = dialog.choice("Open Worktree", Kind::Primary, move |app, _| app.open_repo(&path));
                        }
                        app.dialog = Some(dialog);
                    }
                    Err(error) => app.worktree_form(tab, form, Some(error)),
                }
            }))
        });
    }

    pub(crate) fn lock_worktree(&mut self, tab: u64, wt: &str) {
        let wt = wt.to_owned();
        let mut d = Dialog::prompt("Lock worktree", "Message (optional):", "", "Lock", move |app, v| app.act(tab, Action::WorktreeLock { path: wt, message: s(v, "value") }));
        d.check = None;
        self.dialog = Some(d);
    }

    pub(crate) fn remove_worktree(&mut self, tab: u64, wt: &str) {
        self.review_worktree_removal(tab, wt, None);
    }

    /// Remove a worktree and, if chosen, the branch it had checked out: locally, or locally and on its remote.
    pub(crate) fn remove_worktree_and_branch(&mut self, tab: u64, wt: &str, branch: &str) {
        self.review_worktree_removal(tab, wt, Some(branch.to_owned()));
    }

    fn review_worktree_removal(&mut self, tab: u64, path: &str, branch: Option<String>) {
        let Some(repo) = self.repo(tab).map(|repo| repo.path.clone()) else { return };
        let path = path.to_owned();
        let dialog = Dialog::new("Review worktree removal", Body::Text("Checking the folder and its Git status…".into()));
        let token = dialog.token;
        self.dialog = Some(dialog);
        self.spawn(move || {
            let review = worktrees::review_removal(Path::new(&repo), &path);
            super::Msg::Apply(Box::new(move |app| {
                if !app.finish_worktree_check(token, tab, &repo) { return }
                match review {
                    Ok((worktree, state)) => app.confirm_worktree_removal(tab, worktree, state, branch),
                    Err(error) => app.dialog = Some(Dialog::new("Could not check worktree", Body::Text(error))),
                }
            }))
        });
    }

    fn finish_worktree_check(&mut self, token: u64, tab: u64, repo: &str) -> bool {
        if !self.dialog.as_ref().is_some_and(|d| d.token == token) { return false }
        self.dialog = None;
        self.repo(tab).is_some_and(|open| open.path == repo)
    }

    fn confirm_worktree_removal(&mut self, tab: u64, worktree: gitcraft_core::git::Worktree, state: RemovalState, branch: Option<String>) {
        let wt = worktree.path;
        let (intro, stale_only) = match state {
            RemovalState::Locked => {
                let message = format!("This worktree is locked. Unlock it from the Worktrees menu before removing it.\n\n{wt}");
                self.dialog = Some(Dialog::new("Worktree is locked", Body::Text(message)));
                return;
            }
            RemovalState::MissingFolder => (format!("The worktree folder is missing. Only its stale registration will be removed.\n\n{wt}"), true),
            RemovalState::MissingLink => (format!("The Git link is missing. The folder and its files will be kept.\n\n{wt}"), true),
            RemovalState::Connected(status) => {
                let staged = status.staged.len();
                let untracked = status.unstaged.iter().filter(|file| file.status == '?').count();
                let unstaged = status.unstaged.len() - untracked;
                let dirty = staged + unstaged + untracked > 0 || status.conflicted;
                let status = if dirty {
                    let conflicts = if status.conflicted { " · Unresolved conflicts" } else { "" };
                    format!("{staged} staged · {unstaged} unstaged · {untracked} untracked{conflicts}\n\nDeleting these changes requires a separate Force Remove confirmation.")
                } else {
                    "No staged, unstaged, or untracked changes. The folder and its files, including ignored files, will be deleted.".into()
                };
                (format!("{wt}\n\n{status}"), false)
            }
        };
        let label = if stale_only { "Remove Registration" } else { "Remove Worktree" };
        let Some(branch) = branch.filter(|branch| *branch == worktree.branch) else {
            self.dialog = Some(Dialog::confirm_with("Remove worktree?", &format!("{intro}\n\nThe branch will be kept."), label, true, move |app, _| {
                app.act_worktree_removal(tab, Action::WorktreeRemove { path: wt, force: false, stale_only });
            }));
            return;
        };
        let upstream = self.repo(tab).and_then(|r| r.view.as_ref()).and_then(|v| v.data.refs.iter().find(|r| r.kind == gitcraft_core::git::RefKind::Local && r.name == branch).map(|r| r.upstream.clone())).filter(|u| !u.is_empty());
        let mut fields = vec![Field::new("local", &format!("Also delete the branch {branch}"), FieldKind::Check)];
        if let Some(up) = &upstream {
            fields.push(Field::new("remote", &format!("Also delete {up} from the remote"), FieldKind::Check).when("local"));
        }
        let d = Dialog::new("Remove worktree?", Body::Form { intro, fields, grid: false })
            .choice(label, Kind::Danger, move |app, values| {
                let action = if values.flag("local") {
                    Action::WorktreeRemoveAndBranch {
                        path: wt, branch, stale_only, force: false,
                        remote_branch: upstream.filter(|_| values.flag("remote")),
                    }
                } else {
                    Action::WorktreeRemove { path: wt, force: false, stale_only }
                };
                app.act_worktree_removal(tab, action);
            });
        self.dialog = Some(d);
    }

    fn act_worktree_removal(&mut self, tab: u64, action: Action) {
        let target = match &action {
            Action::WorktreeRemove { path, .. } | Action::WorktreeRemoveAndBranch { path, .. } => self.tab_of(path),
            _ => None,
        };
        if target.is_some_and(|target| self.has_unsaved(Some(&[target]))) {
            self.toast(false, "Save or discard open editor changes in the worktree before removing it.");
            return;
        }
        self.act(tab, action);
    }

    pub(super) fn offer_force_worktree_removal(
        &mut self, tab: u64, action: &Action, result: &gitcraft_core::actions::ActionResult,
    ) -> bool {
        if self.dialog.is_some() || self.repo(tab).is_none() {
            return false;
        }
        let Some(action) = action.force_worktree_retry(result) else { return false };
        let (path, branches) = match &action {
            Action::WorktreeRemove { path, .. } => (path, String::new()),
            Action::WorktreeRemoveAndBranch { path, branch, remote_branch, .. } => {
                let mut branches = format!("\n\nLocal branch {branch} will also be deleted.");
                if let Some(remote_branch) = remote_branch {
                    branches.push_str(&format!(" Remote branch {remote_branch} will also be deleted."));
                }
                (path, branches)
            }
            _ => return false,
        };
        let warning = format!(
            "This worktree has local changes. Force removal permanently deletes the folder and all files at:\n\n{path}\n\nStaged changes, unstaged changes, untracked files, and ignored files in this folder will be lost. Commit or back up anything you want to keep before continuing.{branches}"
        );
        self.dialog = Some(Dialog::confirm_with("Force remove worktree?", &warning, "Force Remove", true, move |app, _| {
            app.act_worktree_removal(tab, action);
        }));
        true
    }

    pub(crate) fn add_submodule(&mut self, tab: u64) {
        let fields = vec![Field::new("url", "Remote URL", FieldKind::Text).placeholder("https://github.com/owner/library.git"), Field::new("path", "Path", FieldKind::Text).placeholder("libs/library")];
        self.dialog = Some(Dialog::form("Add Submodule", fields, "Add Submodule", move |app, v| app.act(tab, Action::SubmoduleAdd { url: s(v, "url"), path: s(v, "path") })));
    }

    pub(crate) fn inspect_submodule(&mut self, tab: u64, file: &str) {
        let Some(repo) = self.repo(tab).map(|tab| tab.path.clone()) else { return };
        let loading = Dialog::new("Submodule details", Body::Text("Reading revisions and working tree…".into())).cancel_label("Close");
        let token = loading.token;
        self.dialog = Some(loading);
        let file = file.to_owned();
        self.spawn(move || {
            let result = gitcraft_core::manage::submodule_details(Path::new(&repo), &file);
            super::Msg::Apply(Box::new(move |app| {
                if !app.dialog.as_ref().is_some_and(|dialog| dialog.token == token) {
                    return;
                }
                app.dialog = Some(match result {
                    Ok(details) => submodule_dialog(tab, file, details),
                    Err(error) => Dialog::info("Submodule details", &error),
                });
            }))
        });
    }

    pub(crate) fn init_gitflow(&mut self, tab: u64) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let c = gitcraft_core::manage::gitflow_config(Path::new(&path));
        let title = if c.initialized { "Update Gitflow Config" } else { "Initialize Gitflow" };
        let fields = vec![
            Field::new("master", "Main/Master", FieldKind::Text),
            Field::new("develop", "Develop", FieldKind::Text),
            Field::new("feature", "Feature prefix", FieldKind::Text),
            Field::new("release", "Release prefix", FieldKind::Text),
            Field::new("hotfix", "Hotfix prefix", FieldKind::Text),
            Field::new("versiontag", "Version Tag prefix", FieldKind::Text),
        ];
        let intro = if c.initialized { "Changing these prefixes will cause any existing branches with different prefixes to be ignored by Gitflow." } else { "" };
        let d = Dialog::new(title, Body::Form { intro: intro.into(), fields, grid: false })
            .text_value("master", &c.master)
            .text_value("develop", &c.develop)
            .text_value("feature", &c.feature)
            .text_value("release", &c.release)
            .text_value("hotfix", &c.hotfix)
            .text_value("versiontag", &c.versiontag)
            .choice(title, Kind::Primary, move |app, v| {
                let config = gitcraft_core::manage::GitflowConfig { master: s(v, "master"), develop: s(v, "develop"), feature: s(v, "feature"), release: s(v, "release"), hotfix: s(v, "hotfix"), versiontag: s(v, "versiontag"), initialized: true };
                app.act(tab, Action::GitflowInit { config });
            });
        self.dialog = Some(d);
    }

    pub(crate) fn start_gitflow(&mut self, tab: u64, kind: &'static str) {
        let label = match kind {
            "feature" => "Feature",
            "release" => "Release",
            _ => "Hotfix",
        };
        let field = if kind == "feature" { "Feature name".to_owned() } else { format!("{label} version") };
        self.dialog = Some(Dialog::prompt(&format!("Start {label}"), &field, "", &format!("Start {label}"), move |app, v| app.act(tab, Action::GitflowStart { kind: kind.into(), name: s(v, "value") })));
    }

    pub(crate) fn finish_gitflow(&mut self, tab: u64, kind: &'static str, name: &str) {
        let label = match kind {
            "feature" => "Feature",
            "release" => "Release",
            _ => "Hotfix",
        };
        let mut fields = vec![Field::new("delete", "Delete branch", FieldKind::Check)];
        if kind != "feature" {
            fields.push(Field::new("tag", "Tag message", FieldKind::Text).placeholder("tag message"));
        }
        let name = name.to_owned();
        let d = Dialog::form(&format!("Finish {label} · {name}"), fields, "Review Finish", move |app, v| {
            let Some(repo) = app.repo(tab) else { return };
            let path = repo.path.clone();
            let keep = !v.flag("delete");
            let tag_message = s(v, "tag");
            app.spawn(move || {
                let reviewed = gitcraft_core::manage::preview_gitflow_finish(Path::new(&path), kind, &name);
                super::Msg::Apply(Box::new(move |app: &mut App| {
                    if app.active != tab || app.dialog.is_some() || app.repo(tab).is_none_or(|repo| repo.path != path) {
                        return;
                    }
                    let reviewed = match reviewed {
                        Ok(reviewed) => reviewed,
                        Err(error) => {
                            app.dialog = Some(Dialog::info("Gitflow finish unavailable", &error));
                            return;
                        }
                    };
                    let title = format!("Review Gitflow finish · {name}");
                    let mut effects = format!("Source · {}\n{}", reviewed.source.branch, reviewed.source.sha);
                    for (index, target) in reviewed.targets.iter().enumerate() {
                        if index == 0 && reviewed.existing_tag_commit.is_some() {
                            effects.push_str(&format!("\n\nPreviously merged into {}", target.branch));
                        } else {
                            effects.push_str(&format!("\n\nMerge into {}\n{}", target.branch, target.sha));
                        }
                        if index == 0 && let Some(tag) = &reviewed.tag {
                            if let Some(existing) = &reviewed.existing_tag_commit {
                                effects.push_str(&format!("\nReuse tag {tag} at {existing}"));
                            } else {
                                effects.push_str(&format!("\nCreate annotated tag {tag} on the merge result."));
                            }
                        }
                    }
                    effects.push_str(if keep { "\n\nKeep the source branch." } else { "\n\nDelete the source branch after the merges succeed." });
                    app.dialog = Some(Dialog::confirm_with(&title, &effects, &format!("Finish {label}"), !keep, move |app, _| {
                        app.act(tab, Action::GitflowFinish { kind: kind.into(), name, keep, tag_message, reviewed: Some(reviewed) });
                    }));
                }))
            });
        })
        .flag_value("delete", true);
        self.dialog = Some(d);
    }

    pub(crate) fn repository_maintenance(&mut self, tab: u64) {
        let d = Dialog::new("Repository maintenance", Body::Text("Optimize local Git data, rebuild the commit graph, or clean up stale remote-tracking branches.".into()))
            .choice("Run garbage collection", Kind::Default, move |app, _| {
                app.dialog = Some(Dialog::confirm_with(
                    "Run Git garbage collection?",
                    "Git may remove unreachable objects according to its configured expiry. Named branches, tags, and stash entries stay available.",
                    "Run maintenance",
                    false,
                    move |app, _| app.act(tab, Action::MaintainRepository { task: "gc".into() }),
                ));
            })
            .choice("Write commit graph", Kind::Default, move |app, _| app.act(tab, Action::MaintainRepository { task: "commitGraph".into() }))
            .choice("Fetch and prune remotes", Kind::Default, move |app, _| app.act(tab, Action::Fetch));
        self.dialog = Some(d);
    }

    pub(crate) fn fetch_more_history(&mut self, tab: u64) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let info = match gitcraft_core::extras::history_fetch_info(Path::new(&path)) {
            Ok(i) => i,
            Err(e) => return self.toast(false, e),
        };
        if info.remotes.is_empty() {
            return self.toast(false, "Add a remote before fetching history.");
        }
        let mut options: Vec<(&str, &str)> = Vec::new();
        if info.shallow {
            options.push(("Fetch 500 more commits", "deepen"));
            options.push(("Fetch all history", "unshallow"));
        }
        if !info.promisor_remotes.is_empty() {
            options.push(("Download filtered objects", "objects"));
        }
        if options.is_empty() {
            return self.toast(true, "This repository already has complete history.");
        }
        let mut d = Dialog::new("Fetch more repository history", Body::Text("Choose how much to download. Full history or filtered objects can be large.".into()));
        for (label, mode) in options {
            let remotes = if mode == "objects" { info.promisor_remotes.clone() } else { info.remotes.clone() };
            d = d.choice(label, Kind::Default, move |app, _| {
                let first = remotes.first().cloned().unwrap_or_default();
                let field = Field::new("remote", "Remote", FieldKind::Select(remotes.iter().map(|r| (r.clone(), r.clone())).collect()));
                let d = Dialog::form(label, vec![field], "Fetch", move |app, v| app.act(tab, Action::FetchHistory { remote: s(v, "remote"), mode: mode.into() })).text_value("remote", &first);
                app.dialog = Some(d);
            });
        }
        self.dialog = Some(d);
    }

    pub(crate) fn recover_discarded(&mut self, tab: u64) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        let backups = match gitcraft_core::discard_backups::list(Path::new(&path)) {
            Ok(b) => b,
            Err(e) => return self.toast(false, e),
        };
        if backups.is_empty() {
            return self.toast(true, "No discarded changes to recover.");
        }
        let options = backups.iter().enumerate().map(|(i, b)| (b.reference.clone(), format!("{} · {}. {}", super::widgets::format_date(b.time as i64, "MM/DD/YYYY h:mm:ss A"), i + 1, b.subject))).collect();
        let first = backups[0].reference.clone();
        let d = Dialog::new("Recover discarded changes", Body::Form { intro: "Restores the files and staging from this backup. If your current changes overlap, Git may refuse the restore or report conflicts.".into(), fields: vec![Field::new("reference", "Backup", FieldKind::Select(options))], grid: false })
            .text_value("reference", &first)
            .choice("Restore", Kind::Primary, move |app, v| app.act(tab, Action::RestoreDiscard { reference: s(v, "reference") }));
        self.dialog = Some(d);
    }

    pub(crate) fn compare_ranges(&mut self, tab: u64) {
        let fields = vec![Field::new("before", "Before", FieldKind::Text).placeholder("base..old-tip"), Field::new("after", "After", FieldKind::Text).placeholder("base..new-tip")];
        let d = Dialog::new("Compare commit ranges", Body::Form { intro: "Compare two versions of a series of commits, such as before and after a rebase.".into(), fields, grid: false }).choice("Compare", Kind::Primary, move |app, v| {
            let Some(path) = app.repo(tab).map(|r| r.path.clone()) else { return };
            let (before, after) = (s(v, "before"), s(v, "after"));
            app.spawn(move || {
                let result = gitcraft_core::extras::range_diff(Path::new(&path), &before, &after).map(|text| if text.trim().is_empty() { "No commits to compare.".into() } else { text });
                super::Msg::Mono { title: format!("Compare commit ranges: {before} → {after}"), result }
            });
        });
        self.dialog = Some(d);
    }

    pub(crate) fn reflog_dialog(&mut self, tab: u64) {
        let Some(path) = self.repo(tab).map(|r| r.path.clone()) else { return };
        match gitcraft_core::extras::reflog(Path::new(&path)) {
            Ok(entries) => {
                let rows = entries.iter().map(|e| (e.message.clone(), format!("{} · {}", e.sha.chars().take(10).collect::<String>(), e.selector))).collect();
                let shas: Vec<String> = entries.iter().map(|e| e.sha.clone()).collect();
                let on_pick = std::rc::Rc::new(move |app: &mut App, i: usize| app.prompt_branch(tab, shas.get(i).cloned(), false));
                let body = Body::Pick { hint: "Search the last 200 entries".into(), filter: String::new(), rows, button: "Create branch here".into(), on_pick };
                self.dialog = Some(Dialog::new("Recover commits from reflog", body).width(740.0).cancel_label("Close"));
            }
            Err(e) => self.toast(false, e),
        }
    }

    pub(crate) fn lfs_track_prompt(&mut self, tab: u64) {
        self.dialog = Some(Dialog::prompt("Track with Git LFS", "Pattern (for example *.psd or assets/**)", "*.psd", "Track", move |app, v| app.act(tab, Action::LfsTrack { pattern: s(v, "value"), lockable: false })));
    }

    pub(crate) fn review_lfs_cache(&mut self, tab: u64) {
        let Some(path) = self.repo(tab).map(|repo| repo.path.clone()) else { return };
        let dialog = Dialog::new("Git LFS cache", Body::Text("Checking the local cache...".into()));
        let token = dialog.token;
        self.dialog = Some(dialog);
        self.spawn(move || {
            let preview = gitcraft_core::manage::preview_lfs_prune(Path::new(&path));
            super::Msg::Apply(Box::new(move |app| app.lfs_cache_review_ready(tab, &path, token, preview)))
        });
    }

    fn lfs_cache_review_ready(&mut self, tab: u64, path: &str, token: u64, preview: Result<gitcraft_core::manage::LfsPrunePreview, String>) {
        if self.dialog.as_ref().is_none_or(|dialog| dialog.token != token) { return; }
        self.dialog = None;
        if self.repo(tab).is_none_or(|repo| repo.path != path) { return; }
        let preview = match preview {
            Ok(preview) => preview,
            Err(message) => return self.toast(false, message),
        };
        if preview.objects.is_empty() {
            self.dialog = Some(Dialog::new("Git LFS cache", Body::Text("Git LFS found no cached objects eligible for cleanup.".into())).cancel_label("Close"));
            return;
        }
        let count = preview.objects.len();
        let objects = if count == 1 { "object" } else { "objects" };
        let size = if preview.bytes >= 1024 * 1024 * 1024 {
            format!("{:.1} GiB", preview.bytes as f64 / (1024.0 * 1024.0 * 1024.0))
        } else if preview.bytes >= 1024 * 1024 {
            format!("{:.1} MiB", preview.bytes as f64 / (1024.0 * 1024.0))
        } else if preview.bytes >= 1024 {
            format!("{:.1} KiB", preview.bytes as f64 / 1024.0)
        } else {
            format!("{} bytes", preview.bytes)
        };
        let estimate = format!("{path}\n\nGit LFS found {count} cached {objects} totaling {size}. Older revisions may need to download these files again.");
        if !preview.supports_verification {
            let message = format!("{estimate}\n\n{} has no Git LFS batch endpoint to verify these backups. The cache can be reviewed here.", preview.remote);
            self.dialog = Some(Dialog::new("Git LFS cache", Body::Text(message)).cancel_label("Close"));
            return;
        }
        let message = format!("{estimate}\n\nBefore clearing the cache, Git LFS checks that every candidate is backed up on {}. If verification fails, the cleanup stops.", preview.remote);
        self.dialog = Some(Dialog::new("Review Git LFS cache cleanup", Body::Text(message))
            .choice("Verify and prune", Kind::Danger, move |app, _| app.act(tab, Action::LfsPrune { preview })));
    }

    /// After a worktree action succeeded: a new worktree opens in a tab of its own, and a removed
    /// one's tab closes.
    pub(crate) fn worktree_done(&mut self, tab: u64, action: &Action) {
        match action {
            Action::WorktreeAdd { path, .. } => {
                // Git resolves a relative folder against the repository, not against GitCraft's own folder.
                let folder = match self.repo(tab) {
                    Some(r) => Path::new(&r.path).join(path),
                    None => Path::new(path).to_path_buf(),
                };
                if folder.is_dir() {
                    let folder = folder.to_string_lossy().into_owned();
                    // The new worktree starts with the source repository's view: hidden, soloed and pinned refs.
                    if let Some(source) = self.repo(tab).map(|r| r.path.clone()) {
                        self.inherit_view(&source, &folder);
                    }
                    self.open_repo(&folder);
                }
            }
            Action::WorktreeRemove { path, .. } | Action::WorktreeRemoveAndBranch { path, .. } => {
                if let Some(t) = self.tab_of(path) {
                    self.close_tab(t);
                }
            }
            _ => {}
        }
    }
}

#[cfg(test)]
#[test]
fn lfs_cache_review_updates_only_its_own_dialog() {
    let cc = eframe::CreationContext::_new_kittest(egui::Context::default());
    let mut app = App::new(&cc, super::StartOptions::default(), crate::settings::Store::in_memory());
    let tab = 42;
    let path = "lfs-cache-fixture";
    app.ensure_repo(tab, path);
    let preview = gitcraft_core::manage::LfsPrunePreview {
        objects: vec![], bytes: 0, remote: "origin".into(), supports_verification: true,
    };
    let loading = Dialog::new("Git LFS cache", Body::Text("Checking".into()));
    let replacement = Dialog::prompt("Other dialog", "Field", "unsaved input", "Save", |_, _| {});
    let replacement_token = replacement.token;
    app.dialog = Some(replacement);
    app.lfs_cache_review_ready(tab, path, loading.token, Ok(preview.clone()));
    assert_eq!(app.dialog.as_ref().unwrap().token, replacement_token);
    let token = loading.token;
    app.dialog = Some(loading);
    app.lfs_cache_review_ready(tab, path, token, Ok(preview));
    assert!(matches!(&app.dialog.as_ref().unwrap().body, Body::Text(text) if text.contains("no cached objects")));
}
