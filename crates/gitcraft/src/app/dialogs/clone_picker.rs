//! Repository choices live only for this dialog and connection.
use super::super::widgets::Tip;
use super::{App, CloneRepos, Dialog, NEXT_TOKEN, Value, Values, hosting};
use gitcraft_core::hosting_api::{self, HostedRepo};

#[derive(Default)]
pub(super) struct Picker {
    source: String,
    manual: String,
    request: u64,
    query: String,
    pub(super) connecting: bool,
    pub(super) state: State,
}

#[derive(Clone, Default, PartialEq)]
pub(super) enum State {
    #[default]
    Loading,
    Disconnected,
    Failed(String),
    Ready(Vec<Choice>),
}

impl State {
    /// What to keep for the session: a failed read is retried from Refresh instead.
    fn cached(&self) -> Option<CloneRepos> {
        match self {
            State::Ready(repos) => Some(CloneRepos::Ready(repos.clone())),
            State::Disconnected => Some(CloneRepos::Disconnected),
            State::Failed(_) | State::Loading => None,
        }
    }
}

#[derive(Clone, PartialEq)]
pub(in crate::app) struct Choice {
    name: String,
    search: String,
    private: bool,
    url: String,
}

impl Choice {
    /// A choice restored from the on-disk copy of the lists: its address was checked when it was
    /// first read, and the searchable form of its name is rebuilt.
    pub(in crate::app) fn from_stored(name: String, url: String, private: bool) -> Choice {
        Choice { search: name.to_lowercase(), name, private, url }
    }
}

impl From<&Choice> for super::hosted_disk::StoredRepo {
    fn from(choice: &Choice) -> Self {
        super::hosted_disk::StoredRepo::of(choice.name.clone(), choice.url.clone(), choice.private)
    }
}

fn choice(repo: HostedRepo) -> Option<Choice> {
    // Azure and Bitbucket can include a username. GitCraft already supplies
    // authentication separately. Keep only reviewable web clone addresses.
    let mut url = url::Url::parse(&repo.https_url).ok()?;
    if url.password().is_some() || repo.https_url.chars().any(char::is_control) {
        return None;
    }
    url.set_username("").ok()?;
    let url = gitcraft_core::session::clone_url(url.as_str())?;
    let name = if repo.full_name.trim().is_empty() {
        repo.name
    } else {
        repo.full_name
    };
    if name.trim().is_empty() {
        return None;
    }
    Some(Choice {
        search: name.to_lowercase(),
        name,
        private: repo.private,
        url,
    })
}

fn load(service: &str) -> Result<State, String> {
    if !hosting::has_connection(service)? {
        return Ok(State::Disconnected);
    }
    let mut repos: Vec<_> = hosting_api::repositories(service)?
        .into_iter()
        .filter_map(choice)
        .collect();
    repos.sort_by(|a, b| a.search.cmp(&b.search).then(a.url.cmp(&b.url)));
    repos.dedup_by(|a, b| a.url == b.url);
    Ok(State::Ready(repos))
}

impl Picker {
    pub(super) fn manual() -> Self {
        Self {
            source: "url".into(),
            ..Self::default()
        }
    }

    pub(super) fn reset(&mut self, values: &mut Values) {
        self.request = 0;
        self.query.clear();
        self.state = State::Loading;
        if self.source != "url" {
            values.0.remove("url");
        }
    }

    fn switch(&mut self, source: &str, values: &mut Values) {
        if self.source == "url" {
            self.manual = values.text("url");
        }
        self.source = source.to_owned();
        self.reset(values);
        if source == "url" {
            values
                .0
                .insert("url".into(), Value::Text(std::mem::take(&mut self.manual)));
        }
    }

    pub(super) fn matches(&self, source: &str) -> bool {
        self.source == source
    }

    pub(super) fn hosted(&self) -> bool {
        self.source != "url"
    }

    /// What the sidebar header shows for `source`: Refresh only waits for a list that can be read
    /// again; connect is there while no clone is running.
    pub(super) fn header_actions(&self, source: &str, busy: bool) -> super::sources::Actions {
        let hosted = self.hosted() && self.matches(source);
        super::sources::Actions {
            refresh: hosted && !busy && !matches!(self.state, State::Loading | State::Disconnected),
            connect: hosted && !busy,
            disconnected: matches!(self.state, State::Disconnected),
        }
    }

    pub(super) fn draw(&mut self, ui: &mut egui::Ui, values: &mut Values, width: f32) {
        let State::Ready(repos) = &self.state else {
            return;
        };
        let current = values.text("url");
        let shown = repos
            .iter()
            .find(|r| r.url == current)
            .map_or_else(|| tr!("dialogs-select").to_owned(), |r| r.name.clone());
        let mut selected = None;
        let combo = super::super::widgets::combo(("clone-repositories", self.request))
            .close_behavior(egui::PopupCloseBehavior::CloseOnClickOutside)
            .width((width - 8.0).max(1.0))
            .height(310.0)
            .truncate()
            .selected_text(shown)
            .show_ui(ui, |ui| {
                ui.set_width((width - 26.0).max(80.0));
                let input = ui.add(
                    egui::TextEdit::singleline(&mut self.query)
                        .desired_width(f32::INFINITY)
                        .hint_text(tr!("repo-search-repositories")),
                );
                if !input.has_focus() && !input.lost_focus() {
                    input.request_focus();
                }
                let query = self.query.trim().to_lowercase();
                let mut any = false;
                for item in repos.iter().filter(|r| r.search.contains(&query)) {
                    any = true;
                    let label = if item.private {
                        tr!(
                            "dialogs-private-repository-choice",
                            name = item.name.as_str()
                        )
                    } else {
                        item.name.clone()
                    };
                    let response = ui
                        .add(egui::Button::selectable(current == item.url, label).truncate())
                        .tip(&item.url);
                    if response.clicked() {
                        selected = Some(item.url.clone());
                        ui.close();
                    }
                }
                if !any {
                    ui.label(tr!("workspaces-no-repositories-match-the-filter"));
                }
            });
        if combo.inner.is_none() {
            self.query.clear();
        }
        if let Some(url) = selected {
            values.0.insert("url".into(), Value::Text(url));
        }
        let url = values.text("url");
        if !url.is_empty() {
            ui.add(egui::Label::new(&url).truncate())
                .tip(&url);
        }
    }
}

impl App {
    pub(super) fn update_clone_source(&mut self, dialog: &mut Dialog) {
        let Some(picker) = &mut dialog.clone_picker else {
            return;
        };
        let Some((_, source)) = &dialog.sidebar else {
            return;
        };
        if !picker.matches(source) {
            picker.switch(source, &mut dialog.values);
            dialog.error = None;
            dialog.clone_suggestion = None;
        }
        if !picker.hosted() || picker.connecting || dialog.busy.is_some() {
            return;
        }
        // A list read this session is shown at once, whatever picker is asking.
        if let Some(cached) = self.clone_repos.get(source.as_str()) {
            if *cached != picker.state {
                picker.state = cached.state();
            }
            return;
        }
        // One read per service at a time; a read that failed waits for Refresh (its request stays set).
        if picker.request != 0 || self.clone_repos.reading(source.as_str()) {
            return;
        }
        let request = NEXT_TOKEN.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        picker.request = request;
        let generation = self.clone_repos.generation();
        let source = source.clone();
        self.clone_repos.begin(&source, request);
        let disk = self.hosted_disk_generation(&source);
        self.spawn(move || {
            let disk_generation = disk.and_then(|reply| reply.recv_timeout(std::time::Duration::from_secs(1)).ok());
            let state = load(&source).unwrap_or_else(State::Failed);
            super::super::Msg::Apply(Box::new(move |app| {
                app.clone_repos_loaded(&source, generation, request, disk_generation, state);
            }))
        });
    }

    /// A read for `source` finished: keep it for the session unless it failed or a connect or
    /// disconnect (an older generation) overtook it, and give it to any open picker for the service.
    fn clone_repos_loaded(&mut self, source: &str, generation: u64, request: u64, disk_generation: Option<super::hosted_disk::Generation>, state: State) {
        if !self.clone_repos.finish(source, generation, request) {
            return;
        }
        if let Some(cached) = state.cached() {
            self.clone_repos.insert(source, cached);
        }
        // The same answer is mirrored into the on-disk copy, where the preference asks for it.
        if let (Some(generation), State::Ready(repos)) = (disk_generation, &state) {
            self.keep_hosted_repos(generation, source, repos);
        }
        // The read also says whether the service's account is connected, which the sources badge
        // counts without a scan of its own.
        match &state {
            State::Ready(_) => self.merge_dialog_connection(source, true),
            State::Disconnected => self.merge_dialog_connection(source, false),
            State::Failed(_) | State::Loading => {}
        }
        if let Some(d) = self.dialog.as_mut()
            && let Some(picker) = &mut d.clone_picker
            && picker.matches(source)
        {
            picker.state = state;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn repo(name: &str, url: &str) -> HostedRepo {
        HostedRepo {
            full_name: name.into(),
            https_url: url.into(),
            ..Default::default()
        }
    }

    #[test]
    fn clone_picker_accepts_web_urls_without_embedding_account_details() {
        let item = choice(repo(
            "group/sub/project",
            "https://user@example.org/group/sub/project.git",
        ))
        .unwrap();
        assert_eq!(item.url, "https://example.org/group/sub/project.git");
        for address in [
            "",
            "../folder",
            "file:///some/path",
            "https://user:secret@example.org/r",
            "https://example.org/r?token=test",
        ] {
            assert!(choice(repo("team/project", address)).is_none());
        }
    }

    #[test]
    fn clone_picker_switch_invalidates_selection_and_restores_manual_draft() {
        let mut picker = Picker::manual();
        let mut values = Values::default();
        values.0.insert(
            "url".into(),
            Value::Text("git@example.org:mine/repo".into()),
        );
        picker.switch("github", &mut values);
        assert!(values.text("url").is_empty());
        picker.request = 55;
        picker.query = "old".into();
        values.0.insert(
            "url".into(),
            Value::Text("https://github.com/example/project.git".into()),
        );
        picker.switch("gitlab", &mut values);
        assert_eq!(picker.request, 0);
        assert!(values.text("url").is_empty() && picker.query.is_empty());
        picker.switch("url", &mut values);
        assert_eq!(values.text("url"), "git@example.org:mine/repo");
    }

    #[test]
    fn headless_clone_picker_filters_and_selects_the_right_namespace() {
        let ctx = egui::Context::default();
        let cc = eframe::CreationContext::_new_kittest(ctx.clone());
        let mut app = App::new(&cc, Default::default(), crate::settings::Store::in_memory());
        app.clone_dialog("");
        let d = app.dialog.as_mut().unwrap();
        d.sidebar.as_mut().unwrap().1 = "github".into();
        let picker = d.clone_picker.as_mut().unwrap();
        picker.switch("github", &mut d.values);
        picker.request = 42;
        let expected = "https://github.com/team/demo.git";
        picker.state = State::Ready(vec![
            choice(repo("other/demo", "https://github.com/other/demo.git")).unwrap(),
            choice(repo("team/demo", expected)).unwrap(),
        ]);
        let render = |app: &mut App, events| {
            let mut out = ctx.run_ui(
                egui::RawInput {
                    screen_rect: Some(egui::Rect::from_min_size(
                        egui::Pos2::ZERO,
                        egui::vec2(1160.0, 860.0),
                    )),
                    events,
                    ..Default::default()
                },
                |_| app.draw_dialog(&ctx),
            );
            out.textures_delta.clear();
            out.shapes
                .into_iter()
                .filter_map(|shape| match shape.shape {
                    egui::Shape::Text(t) => Some((
                        t.galley.text().to_owned(),
                        t.visual_bounding_rect().center(),
                    )),
                    _ => None,
                })
                .collect::<std::collections::HashMap<_, _>>()
        };
        let click = |app: &mut App, pos| {
            let button = |pressed| egui::Event::PointerButton {
                pos,
                button: egui::PointerButton::Primary,
                pressed,
                modifiers: egui::Modifiers::NONE,
            };
            render(app, vec![egui::Event::PointerMoved(pos), button(true)]);
            render(app, vec![button(false)]);
        };
        render(&mut app, vec![]);
        let labels = render(&mut app, vec![]);
        click(&mut app, labels[tr!("dialogs-select")]);
        render(&mut app, vec![]);
        render(&mut app, vec![egui::Event::Text("TEAM".into())]);
        let labels = render(&mut app, vec![]);
        assert!(!labels.contains_key("other/demo"));
        click(&mut app, labels["team/demo"]);
        let dialog = app.dialog.as_ref().unwrap();
        assert_eq!(dialog.values.text("url"), expected);
        assert!(dialog.values.flag("submodules"));
        let token = dialog.token;
        app.dialog.as_mut().unwrap().busy = Some(tr!("dialogs-cloning").into());
        app.refresh_init_connection("github");
        app.cloned(token, String::new(), Err("offline".into()));
        assert!(app.dialog.as_ref().unwrap().busy.is_none());
        assert!(app.dialog.as_ref().unwrap().values.text("url").is_empty());
    }

    /// An app with the Clone dialog open and `source` chosen, as a click on the sidebar row would.
    fn picker_app(source: &str) -> (App, egui::Context) {
        let ctx = egui::Context::default();
        ctx.enable_accesskit();
        let cc = eframe::CreationContext::_new_kittest(ctx.clone());
        let mut app = App::new(&cc, Default::default(), crate::settings::Store::in_memory());
        app.clone_dialog("");
        let mut d = app.dialog.take().unwrap();
        d.sidebar.as_mut().unwrap().1 = source.into();
        let picker = d.clone_picker.as_mut().unwrap();
        picker.switch(source, &mut d.values);
        // A scan marker keeps the renders below from reading the accounts in the background.
        d.connections_request = 1;
        app.dialog = Some(d);
        (app, ctx)
    }

    fn render_accesskit(
        app: &mut App,
        ctx: &egui::Context,
        events: Vec<egui::Event>,
    ) -> Vec<(egui::accesskit::NodeId, egui::accesskit::Node)> {
        let mut out = ctx.run_ui(
            egui::RawInput {
                screen_rect: Some(egui::Rect::from_min_size(
                    egui::Pos2::ZERO,
                    egui::vec2(1160.0, 860.0),
                )),
                events,
                ..Default::default()
            },
            |_| app.draw_dialog(ctx),
        );
        out.textures_delta.clear();
        out.platform_output.accesskit_update.expect("accessibility tree").nodes
    }


    /// Where the accessible control named `label` sits, to click it.
    fn node_at(tree: &[(egui::accesskit::NodeId, egui::accesskit::Node)], label: &str) -> egui::Pos2 {
        let (_, node) = tree
            .iter()
            .find(|(_, node)| node.label() == Some(label))
            .unwrap_or_else(|| panic!("no accessible control named {label}"));
        let bounds = node.bounds().expect("control bounds");
        egui::pos2(
            ((bounds.x0 + bounds.x1) / 2.0) as f32,
            ((bounds.y0 + bounds.y1) / 2.0) as f32,
        )
    }

    fn click_at(app: &mut App, ctx: &egui::Context, pos: egui::Pos2) {
        let button = |pressed| egui::Event::PointerButton {
            pos,
            button: egui::PointerButton::Primary,
            pressed,
            modifiers: egui::Modifiers::NONE,
        };
        render_accesskit(app, ctx, vec![egui::Event::PointerMoved(pos), button(true)]);
        render_accesskit(app, ctx, vec![button(false)]);
    }

    #[test]
    fn a_cached_list_fills_the_picker_without_a_new_request() {
        let (mut app, _ctx) = picker_app("github");
        let expected = "https://github.com/team/demo.git";
        app.clone_repos.insert(
            "github",
            CloneRepos::Ready(vec![choice(repo("team/demo", expected)).unwrap()]),
        );
        let mut d = app.dialog.take().unwrap();
        app.update_clone_source(&mut d);
        {
            let picker = d.clone_picker.as_ref().unwrap();
            let State::Ready(repos) = &picker.state else {
                panic!("the cache did not fill the picker");
            };
            assert_eq!(repos.len(), 1);
            assert_eq!(repos[0].url, expected);
            assert_eq!(picker.request, 0, "the cache answers without a request");
        }
        assert!(!app.clone_repos.reading("github"));
        // The frames after it keep reading from the cache instead of asking the service again.
        app.update_clone_source(&mut d);
        let picker = d.clone_picker.as_ref().unwrap();
        assert_eq!(picker.request, 0);
        assert!(!app.clone_repos.reading("github"));
    }
    #[test]
    fn refresh_and_connection_events_forget_only_that_service() {
        let (mut app, ctx) = picker_app("github");
        let list = || {
            CloneRepos::Ready(vec![choice(repo(
                "team/demo",
                "https://github.com/team/demo.git",
            ))
            .unwrap()])
        };
        app.clone_repos.insert("github", list());
        app.clone_repos.insert("gitlab", CloneRepos::Disconnected);
        // A read marker keeps the renders below from asking the service.
        app.clone_repos.begin("github", 777);
        // A first frame warms the context up; it paints nothing of the dialog yet. The cache
        // fills the picker while it warms, so the header shows Refresh.
        render_accesskit(&mut app, &ctx, vec![]);
        let tree = render_accesskit(&mut app, &ctx, vec![]);
        click_at(&mut app, &ctx, node_at(&tree, tr!("dialogs-refresh-repositories")));
        {
            let d = app.dialog.as_ref().unwrap();
            let picker = d.clone_picker.as_ref().unwrap();
            assert!(matches!(picker.state, State::Loading), "refresh reads again");
            assert_eq!(picker.request, 0);
        }
        assert!(!app.clone_repos.get("github").is_some(), "refresh forgets the service");
        assert!(matches!(app.clone_repos.get("gitlab"), Some(CloneRepos::Disconnected)));
        assert!(app.clone_repos.reading("github"), "no second read started");
        // A connection event for a service forgets just that service, and its picker reads again.
        app.clone_repos.insert("github", list());
        {
            let d = app.dialog.as_mut().unwrap();
            let picker = d.clone_picker.as_mut().unwrap();
            picker.state = State::Ready(vec![
                choice(repo("team/demo", "https://github.com/team/demo.git")).unwrap(),
            ]);
            picker.request = 9;
        }
        app.refresh_init_connection("gitlab");
        assert!(!app.clone_repos.get("gitlab").is_some());
        assert!(app.clone_repos.get("github").is_some());
        app.refresh_init_connection("github");
        assert!(!app.clone_repos.get("github").is_some());
        let d = app.dialog.as_ref().unwrap();
        let picker = d.clone_picker.as_ref().unwrap();
        assert!(matches!(picker.state, State::Loading) && picker.request == 0);
    }

    #[test]
    fn a_connection_change_clears_every_cached_list() {
        let (mut app, _ctx) = picker_app("github");
        app.clone_repos.insert(
            "github",
            CloneRepos::Ready(vec![choice(repo(
                "team/demo",
                "https://github.com/team/demo.git",
            ))
            .unwrap()]),
        );
        app.clone_repos.insert("gitlab", CloneRepos::Disconnected);
        app.clone_repos.begin("azure", 3);
        let generation = app.clone_repos.generation();
        app.hosting_changed();
        assert!(
            !app.clone_repos.get("github").is_some() && !app.clone_repos.get("gitlab").is_some() && !app.clone_repos.get("azure").is_some(),
            "the whole cache is cleared"
        );
        assert_ne!(app.clone_repos.generation(), generation, "reads in flight are now of an older generation");
        // The read that was running when the accounts changed cannot refill the cache.
        app.clone_repos_loaded(
            "azure",
            generation,
            3,
            None,
            State::Ready(vec![choice(repo(
                "org/demo",
                "https://azure.example.org/org/demo.git",
            ))
            .unwrap()]),
        );
        assert!(!app.clone_repos.get("azure").is_some(), "the stale read cannot refill the cache");
        assert!(!app.clone_repos.reading("azure"), "the stale read released its place");
        // A read of the new generation is kept.
        app.clone_repos.begin("gitlab", 4);
        app.clone_repos_loaded("gitlab", app.clone_repos.generation(), 4, None, State::Disconnected);
        assert!(matches!(app.clone_repos.get("gitlab"), Some(CloneRepos::Disconnected)));
    }

    #[test]
    fn a_failed_read_is_never_cached_or_retried_on_its_own() {
        let (mut app, _ctx) = picker_app("github");
        {
            let d = app.dialog.as_mut().unwrap();
            d.clone_picker.as_mut().unwrap().request = 42;
        }
        // A read for the picker is in flight, and it fails.
        app.clone_repos.begin("github", 42);
        app.clone_repos_loaded("github", app.clone_repos.generation(), 42, None, State::Failed("offline".into()));
        assert!(!app.clone_repos.get("github").is_some(), "failures are never cached");
        assert!(!app.clone_repos.reading("github"), "the failed read released its place");
        assert!(matches!(
            app.dialog.as_ref().unwrap().clone_picker.as_ref().unwrap().state,
            State::Failed(_)
        ));
        // The picker does not start another read by itself; only Refresh does.
        let mut d = app.dialog.take().unwrap();
        app.update_clone_source(&mut d);
        assert!(!app.clone_repos.reading("github"));
        assert!(matches!(d.clone_picker.as_ref().unwrap().state, State::Failed(_)));
    }

    #[test]
    fn the_sidebar_header_shows_actions_for_hosted_sources_only() {
        let (mut app, ctx) = picker_app("github");
        app.clone_repos.insert(
            "github",
            CloneRepos::Ready(vec![choice(repo(
                "team/demo",
                "https://github.com/team/demo.git",
            ))
            .unwrap()]),
        );
        // A read marker keeps the renders below from asking the service.
        app.clone_repos.begin("github", 777);
        let refresh = tr!("dialogs-refresh-repositories");
        let connect = tr!("dialogs-manage-connection");
        // A first frame warms the context up; it paints nothing of the dialog yet. The cache
        // fills the picker while it warms, so the header shows Refresh.
        render_accesskit(&mut app, &ctx, vec![]);
        let tree = render_accesskit(&mut app, &ctx, vec![]);
        assert!(tree.iter().any(|(_, node)| node.label() == Some(refresh)), "Refresh sits in the header");
        assert!(tree.iter().any(|(_, node)| node.label() == Some(connect)), "connect sits in the header");
        // Refresh forgets the service's cached list and reads it again.
        click_at(&mut app, &ctx, node_at(&tree, refresh));
        {
            let d = app.dialog.as_ref().unwrap();
            let picker = d.clone_picker.as_ref().unwrap();
            assert!(!app.clone_repos.get("github").is_some(), "refresh forgets the service");
            assert!(matches!(picker.state, State::Loading) && picker.request == 0);
        }
        // A disconnected source offers connecting, not refreshing.
        {
            let d = app.dialog.as_mut().unwrap();
            d.clone_picker.as_mut().unwrap().state = State::Disconnected;
        }
        let tree = render_accesskit(&mut app, &ctx, vec![]);
        assert!(!tree.iter().any(|(_, node)| node.label() == Some(refresh)));
        assert!(tree.iter().any(|(_, node)| node.label() == Some(tr!("dialogs-connect-account"))));
        // The URL source shows no header actions at all.
        {
            let d = app.dialog.as_mut().unwrap();
            d.sidebar.as_mut().unwrap().1 = "url".into();
        }
        let tree = render_accesskit(&mut app, &ctx, vec![]);
        assert!(!tree.iter().any(|(_, node)| node.label() == Some(refresh) || node.label() == Some(connect)));
    }

    /// While the repositories load, the form shows the turning arc with "Fetching data…" under it,
    /// centred in the body, and screen readers hear the label from a ProgressIndicator.
    #[test]
    fn the_loading_state_paints_a_labelled_centred_indicator() {
        let (mut app, ctx) = picker_app("github");
        // A read marker keeps the renders below from asking the service, so it stays Loading.
        app.clone_repos.begin("github", 777);
        let label = tr!("dialogs-fetching-data");
        let mut render = || {
            let mut out = ctx.run_ui(
                egui::RawInput {
                    screen_rect: Some(egui::Rect::from_min_size(
                        egui::Pos2::ZERO,
                        egui::vec2(1160.0, 860.0),
                    )),
                    ..Default::default()
                },
                |_| app.draw_dialog(&ctx),
            );
            out.textures_delta.clear();
            let text = out
                .shapes
                .iter()
                .filter_map(|shape| match &shape.shape {
                    egui::Shape::Text(t) => Some((t.galley.text().to_owned(), t.visual_bounding_rect())),
                    _ => None,
                })
                .collect::<Vec<_>>();
            let nodes = out
                .platform_output
                .accesskit_update
                .expect("accessibility tree")
                .nodes;
            (text, nodes)
        };
        // A first frame warms the context up; it paints nothing of the dialog yet.
        render();
        let (text, nodes) = render();
        let painted = text
            .iter()
            .find(|(t, _)| t == label)
            .map(|(_, rect)| *rect)
            .unwrap_or_else(|| panic!("the loading label is painted under the arc"));
        let indicator = nodes
            .iter()
            .find(|(_, node)| node.label() == Some(label))
            .unwrap_or_else(|| panic!("the loading label is announced to screen readers"));
        assert_eq!(indicator.1.role(), egui::Role::ProgressIndicator);
        // The indicator centres itself in the room the form has left: its bounds are that room, a
        // body-wide column (not the 195 px sidebar), and the label sits on its middle line,
        // hanging under the arc in the middle of the room.
        let bounds = indicator.1.bounds().expect("indicator bounds");
        let (bounds_center_x, bounds_center_y, bounds_width, bounds_height) = (
            ((bounds.x0 + bounds.x1) / 2.0) as f32,
            ((bounds.y0 + bounds.y1) / 2.0) as f32,
            (bounds.x1 - bounds.x0) as f32,
            (bounds.y1 - bounds.y0) as f32,
        );
        assert!(bounds_width > 300.0, "the indicator fills the form column, not the sidebar");
        assert!(
            (painted.center().x - bounds_center_x).abs() < 1.0,
            "the label sits on the indicator's middle line"
        );
        let hang = painted.center().y - bounds_center_y;
        assert!(hang > 0.0 && hang < bounds_height / 4.0, "the label hangs under the centred arc, not at an edge");
    }

    /// The form's heading starts at the same y for every source, so switching sources doesn't
    /// move it: Clone with URL and a hosted source with a cached list draw it at one height.
    #[test]
    fn the_form_intro_starts_at_the_same_y_for_every_source() {
        let (mut app, ctx) = picker_app("url");
        // A cached list for github fills the picker without asking the service.
        app.clone_repos.insert(
            "github",
            CloneRepos::Ready(vec![choice(repo("team/demo", "https://github.com/team/demo.git")).unwrap()]),
        );
        let intro = tr!("dialogs-clone-a-repo");
        let texts = |app: &mut App| {
            let mut out = ctx.run_ui(
                egui::RawInput {
                    screen_rect: Some(egui::Rect::from_min_size(egui::Pos2::ZERO, egui::vec2(1160.0, 860.0))),
                    ..Default::default()
                },
                |_| app.draw_dialog(&ctx),
            );
            out.textures_delta.clear();
            out.shapes.iter().filter_map(|shape| match &shape.shape {
                egui::Shape::Text(t) if shape.clip_rect.contains_rect(t.visual_bounding_rect()) => {
                    Some((t.galley.text().to_owned(), t.visual_bounding_rect()))
                }
                _ => None,
            })
            .collect::<Vec<_>>()
        };
        let top = |texts: &[(String, egui::Rect)]| {
            texts.iter().find(|(t, _)| t == intro).map(|(_, r)| r.top())
                .unwrap_or_else(|| panic!("the form's heading is painted"))
        };
        // A first frame warms the context up; it paints nothing of the dialog yet.
        texts(&mut app);
        let url = top(&texts(&mut app));
        app.dialog.as_mut().unwrap().sidebar.as_mut().unwrap().1 = "github".into();
        texts(&mut app);
        let github = top(&texts(&mut app));
        assert_eq!(url, github, "the heading starts at the same height for every source");
    }

    /// The dialog keeps one height whatever its state shows or which source is chosen, so switching
    /// sources or waiting for a list doesn't move it; the form scrolls instead.
    #[test]
    fn the_dialog_keeps_one_height_in_its_states_and_sources() {
        let (mut app, ctx) = picker_app("github");
        // A read marker keeps the renders below from asking the service, so it stays Loading.
        app.clone_repos.begin("github", 777);
        let footer = |app: &mut App, ctx: &egui::Context| {
            render_accesskit(app, ctx, vec![]);
            ctx.data(|d| d.get_temp::<egui::Rect>(egui::Id::NULL.with("dialog_footer")))
                .expect("footer rect")
        };
        let loading = footer(&mut app, &ctx);
        // With room on the screen, the body is the design height exactly: the loading indicator
        // fills it, so its bounds say how tall the body is.
        let indicator_height = {
            let mut out = ctx.run_ui(
                egui::RawInput {
                    screen_rect: Some(egui::Rect::from_min_size(
                        egui::Pos2::ZERO,
                        egui::vec2(1160.0, 1200.0),
                    )),
                    ..Default::default()
                },
                |_| app.draw_dialog(&ctx),
            );
            out.textures_delta.clear();
            let nodes = out.platform_output.accesskit_update.expect("accessibility tree").nodes;
            nodes
                .iter()
                .find(|(_, node)| node.label() == Some(tr!("dialogs-fetching-data")))
                .expect("the loading indicator")
                .1
                .bounds()
                .expect("indicator bounds")
                .height() as f32
        };
        assert_eq!(indicator_height, super::super::PICKER_BODY_HEIGHT, "the body is the design height when the screen has the room");
        {
            let d = app.dialog.as_mut().unwrap();
            d.clone_picker.as_mut().unwrap().state = State::Disconnected;
        }
        assert_eq!(footer(&mut app, &ctx), loading, "Disconnected keeps the dialog's height");
        {
            let d = app.dialog.as_mut().unwrap();
            d.clone_picker.as_mut().unwrap().state = State::Ready(Vec::new());
        }
        assert_eq!(footer(&mut app, &ctx), loading, "Ready keeps the dialog's height");
        {
            let d = app.dialog.as_mut().unwrap();
            d.sidebar.as_mut().unwrap().1 = "url".into();
        }
        assert_eq!(footer(&mut app, &ctx), loading, "the URL source keeps the dialog's height");
    }
}

