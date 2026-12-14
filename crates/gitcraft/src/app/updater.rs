//! Automatic updates: check GitHub Releases at start-up and every hour while GitCraft is open,
//! keep a verified download ready, and refresh it again before installing.
//! File > Check for Update works with the automatic checks turned off.

use super::{App, Msg, VERSION};
use gitcraft_core::updates::{self, Update};
use std::path::PathBuf;
use std::sync::Arc;
use std::sync::atomic::{AtomicU32, Ordering};
use std::time::{Duration, Instant};

pub const CHECK_EVERY: Duration = Duration::from_secs(60 * 60);

#[derive(Clone, Debug, PartialEq, Default)]
pub enum Phase {
    #[default]
    Idle,
    Checking,
    None,
    Downloading,
    Ready,
    Installing,
    Failed,
}

#[derive(Default)]
pub struct UpdateState {
    pub phase: Phase,
    ready: Option<Prepared>,
    generation: u64,
    /// Download progress in percent (`u32::MAX`: unknown).
    pub percent: Arc<AtomicU32>,
    pub error: Option<String>,
    pub checked_at: Option<Instant>,
}

#[derive(Clone)]
struct Prepared {
    update: Update,
    file: PathBuf,
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum Request {
    Automatic,
    Manual,
    Install,
}

enum Refresh {
    Current,
    Reuse,
    Download(Update),
}

// Compare with the running version first (updates::check), then with the
// verified download. Only an explicit manual check can reconcile a rolled-back
// feed with the cache. That path verifies the replacement and never installs it.
fn refresh(request: Request, ready: Option<&Prepared>, latest: Option<Update>, valid: impl FnOnce(&std::path::Path, &Update) -> bool) -> Result<Refresh, String> {
    let Some(cached) = ready else {
        return Ok(latest.map_or(Refresh::Current, Refresh::Download));
    };
    let Some(latest) = latest else {
        return if request == Request::Manual { Ok(Refresh::Current) } else { Err(tr!("app-update-unconfirmed").into()) };
    };
    if request != Request::Manual && updates::is_newer(&latest.version, &cached.update.version) {
        return Err(tr!("app-update-unconfirmed").into());
    }
    if cached.update.version == latest.version && cached.update.signature == latest.signature
        && cached.update.url == latest.url && valid(&cached.file, &latest) {
        return Ok(Refresh::Reuse);
    }
    Ok(Refresh::Download(latest))
}

impl UpdateState {
    pub(super) fn version(&self) -> &str {
        self.ready.as_ref().map_or("", |p| p.update.version.trim_start_matches('v'))
    }

    fn replace_ready(&mut self, next: Option<Prepared>) {
        if let Some(old) = std::mem::replace(&mut self.ready, next) {
            gitcraft_core::runtime().spawn_blocking(move || {
                if std::fs::remove_file(&old.file).is_ok()
                    && let Some(dir) = old.file.parent() {
                    let _ = std::fs::remove_dir(dir);
                }
            });
        }
    }

    fn busy(&self) -> bool {
        matches!(self.phase, Phase::Checking | Phase::Downloading | Phase::Installing)
    }

    fn due(&self) -> bool {
        !self.busy() && self.checked_at.is_none_or(|t| t.elapsed() >= CHECK_EVERY)
    }

    fn failed(&mut self, error: String) {
        self.error = Some(error);
        self.phase = if self.ready.is_some() { Phase::Ready } else { Phase::Failed };
    }

    pub fn percent(&self) -> Option<u32> {
        let p = self.percent.load(Ordering::Relaxed);
        (p <= 100).then_some(p)
    }

    /// Whether the installer is running. Editors stay read-only so text typed after the save
    /// prompt cannot be lost when the window closes for the new version.
    pub fn installing(&self) -> bool {
        self.phase == Phase::Installing
    }
}

impl App {
    /// Run the hourly check when it is due. Development builds only check when asked, so they
    /// don't offer to replace themselves with the published release.
    pub(super) fn schedule_updates(&mut self, ctx: &egui::Context) {
        if cfg!(debug_assertions) || self.screenshot.is_some() || !self.settings.flag("autoUpdate", true) || self.update.busy() {
            return;
        }
        if self.update.due() {
            self.refresh_update(Request::Automatic);
        } else if let Some(t) = self.update.checked_at {
            ctx.request_repaint_after(CHECK_EVERY.saturating_sub(t.elapsed()));
        }
    }

    pub(crate) fn check_for_updates(&mut self) {
        self.refresh_update(Request::Manual);
    }

    pub(crate) fn install_update(&mut self) {
        if self.update.phase == Phase::Ready && self.update.ready.is_some() {
            self.refresh_update(Request::Install);
        }
    }

    fn refresh_update(&mut self, request: Request) {
        if self.update.busy() || self.screenshot.is_some() { return; }
        self.update.generation = self.update.generation.wrapping_add(1);
        self.update.checked_at = Some(Instant::now());
        if let Err(e) = updates::can_install() {
            if request != Request::Automatic {
                self.toast_category(e, super::NoticeCategory::Updates);
            }
            return;
        }
        self.update.phase = Phase::Checking;
        self.update.error = None;
        let cached = self.update.ready.clone();
        self.spawn(move || {
            let result = updates::check(VERSION)
                .and_then(|latest| refresh(request, cached.as_ref(), latest, updates::matches_download));
            Msg::Apply(Box::new(move |app| app.update_checked(request, result)))
        });
    }

    fn update_checked(&mut self, request: Request, result: Result<Refresh, String>) {
        match result {
            Ok(Refresh::Current) => {
                self.update.replace_ready(None);
                self.update.phase = Phase::None;
                if request == Request::Manual {
                    self.toast(true, tr!("app-gitcraft-is-the-newest-version", version = VERSION));
                }
            }
            Ok(Refresh::Reuse) => self.update_ready(request),
            Ok(Refresh::Download(update)) => {
                if request == Request::Automatic && !self.settings.flag("autoUpdate", true) {
                    self.update.phase = if self.update.ready.is_some() { Phase::Ready } else { Phase::Idle };
                    return;
                }
                self.download_update(request, update);
            }
            Err(e) => {
                if request != Request::Automatic {
                    self.toast_category(tr!("app-could-not-check-for-updates", error = e), super::NoticeCategory::Updates);
                }
                self.update.failed(e);
            }
        }
    }

    fn download_update(&mut self, request: Request, update: Update) {
        self.update.phase = Phase::Downloading;
        self.update.percent.store(u32::MAX, Ordering::Relaxed);
        let (percent, wake) = (self.update.percent.clone(), self.ctx.clone());
        self.spawn(move || {
            let result = updates::download(&update, move |p| {
                percent.store(p.unwrap_or(u32::MAX), Ordering::Relaxed);
                wake.request_repaint();
            });
            Msg::Apply(Box::new(move |app| app.update_downloaded(request, update, result)))
        });
    }

    fn update_downloaded(&mut self, request: Request, update: Update, result: Result<PathBuf, String>) {
        match result {
            Ok(file) => {
                // Publish version and file together, only after signature verification.
                self.update.replace_ready(Some(Prepared { update, file }));
                self.update_ready(request);
            }
            Err(e) => {
                if request != Request::Automatic {
                    self.toast_category(tr!("app-the-update-could-not-be-downloaded", error = e), super::NoticeCategory::Updates);
                }
                self.update.failed(e);
            }
        }
    }

    fn update_ready(&mut self, request: Request) {
        self.update.phase = Phase::Ready;
        if request == Request::Install {
            if self.dialog.is_some() || self.leaving.is_some() || self.close_pending || self.discarding {
                self.toast_category(tr!("app-update-retry-when-idle"), super::NoticeCategory::Updates);
                return;
            }
            self.confirm_install(self.update.generation);
        } else if request == Request::Manual {
            self.toast(true, tr!("app-an-update-is-ready-restart-gitcraft"));
        }
    }

    /// Ask about current edits after the network round trip. Never carry
    /// permission to discard a draft through a background download.
    fn confirm_install(&mut self, generation: u64) {
        // An hourly check or a Git job can start while the save prompt is open.
        if self.update.phase != Phase::Ready || self.update.generation != generation {
            self.discarding = false;
            self.toast_category(tr!("app-update-unconfirmed"), super::NoticeCategory::Updates);
            return;
        }
        if !self.busy_repos.is_empty() {
            self.discarding = false;
            self.toast_category(tr!("app-update-retry-when-idle"), super::NoticeCategory::Updates);
            return;
        }
        let Some(prepared) = self.update.ready.clone() else {
            self.discarding = false;
            return;
        };
        if self.ask_unsaved(Vec::new(), false, Box::new(move |app| app.confirm_install(generation))) {
            return;
        }
        if let Err(e) = self.settings.flush() {
            self.discarding = false;
            self.toast_category(tr!("app-could-not-save-preferences-before-restarting", error = e), super::NoticeCategory::Updates);
            return;
        }
        // Discard only authorizes the final window shutdown. Keep normal unsaved-text protection
        // while the installer waits for administrator permission, so closing a tab cannot drop
        // text that the failure path would otherwise keep.
        let drafts = self.shutdown_drafts();
        self.discarding = false;
        // Asking for administrator permission and running a DEB or RPM transaction can take a
        // while, so keep the installer away from the window thread.
        self.update.phase = Phase::Installing;
        self.spawn(move || {
            let installed = updates::install(&prepared.file);
            Msg::Apply(Box::new(move |app: &mut App| {
                match installed {
                    Ok(true) => {
                        // Let the new version take the window over instead of handing its launch
                        // to this one.
                        if let Some(p) = app.primary.as_mut() {
                            p.shutdown();
                        }
                        if let Err(e) = updates::relaunch() {
                            app.discarding = false;
                            app.update.phase = Phase::Ready;
                            app.resume_launches();
                            app.toast_category(e, super::NoticeCategory::Updates);
                            return;
                        }
                        app.finish_shutdown(&drafts);
                    }
                    // The Windows installer is scheduled to run once this process has closed.
                    Ok(false) => {
                        if let Some(p) = app.primary.as_mut() {
                            p.shutdown();
                        }
                        app.finish_shutdown(&drafts);
                    }
                    Err(e) => {
                        app.discarding = false;
                        app.update.phase = Phase::Ready;
                        app.toast_category(tr!("app-the-update-could-not-be-installed", error = e), super::NoticeCategory::Updates);
                    }
                }
            }))
        });
    }

    /// The window stays open after all: it takes launches from other copies again.
    fn resume_launches(&mut self) {
        if let Some(p) = self.primary.as_mut() {
            p.resume();
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn release(version: &str) -> Update {
        Update {
            version: version.into(),
            url: format!("https://example.invalid/{version}/installer"),
            signature: format!("signature-{version}"),
            notes: String::new(),
        }
    }

    fn ready() -> UpdateState {
        UpdateState {
            phase: Phase::Ready,
            ready: Some(Prepared { update: release("0.1.71"), file: "cached-installer".into() }),
            checked_at: Some(Instant::now() - CHECK_EVERY),
            ..Default::default()
        }
    }

    #[test]
    fn hourly_checks_continue_while_ready_without_overlapping_jobs() {
        let mut state = ready();
        assert!(state.due());
        for phase in [Phase::Checking, Phase::Downloading, Phase::Installing] {
            state.phase = phase;
            assert!(!state.due());
        }
        state.phase = Phase::Ready;
        state.checked_at = Some(Instant::now());
        assert!(!state.due());
    }

    #[test]
    fn latest_release_supersedes_the_ready_one_without_intermediate_installs() {
        let state = ready();
        let latest = release("0.1.75");
        let next = refresh(Request::Install, state.ready.as_ref(), Some(latest.clone()), |_, _| panic!("wrong version")).unwrap();
        assert!(matches!(next, Refresh::Download(u) if u == latest));
        assert_eq!(state.version(), "0.1.71");
        for feed in [None, Some(release("0.1.70"))] {
            assert!(refresh(Request::Install, state.ready.as_ref(), feed, |_, _| true).is_err());
        }
    }

    #[test]
    fn manual_check_can_recover_after_a_stable_release_is_withdrawn() {
        let state = ready();
        let cache = state.ready.as_ref();
        let older = release("0.1.70");
        assert!(refresh(Request::Automatic, cache, Some(older.clone()), |_, _| true).is_err());
        let result = refresh(Request::Manual, cache, Some(older.clone()), |_, _| true);
        assert!(matches!(result, Ok(Refresh::Download(u)) if u == older));
    }

    #[test]
    fn headless_manual_check_clears_withdrawn_update_only_after_confirming_current() {
        let cc = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&cc, Default::default(), crate::settings::Store::in_memory());
        let temp = tempfile::tempdir().unwrap();
        app.update = ready();
        app.update.ready.as_mut().unwrap().file = temp.path().join("old");
        app.update_checked(Request::Manual, Err("missing feed".into()));
        assert_eq!(app.update.phase, Phase::Ready);
        let current = refresh(Request::Manual, app.update.ready.as_ref(), None, |_, _| true);
        app.update_checked(Request::Manual, current);
        assert_eq!(app.update.phase, Phase::None);
        assert!(app.update.ready.is_none());
    }

    #[test]
    fn headless_busy_repo_blocks_install_before_and_after_confirmation() {
        let cc = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&cc, Default::default(), crate::settings::Store::in_memory());
        app.update = ready();
        app.busy_repos.push("fetch".into());
        app.update_ready(Request::Install);
        assert_eq!(app.update.phase, Phase::Ready);
        assert!(!app.toasts.is_empty());
        app.discarding = true;
        app.confirm_install(app.update.generation);
        assert!(!app.discarding);
        assert_eq!(app.update.phase, Phase::Ready);
    }

    #[test]
    fn headless_later_failed_check_invalidates_discard_for_same_package() {
        let cc = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&cc, Default::default(), crate::settings::Store::in_memory());
        app.update = ready();
        let generation = app.update.generation;
        app.update.generation += 1;
        app.update_checked(Request::Automatic, Err("offline".into()));
        app.discarding = true;
        app.confirm_install(generation);
        assert!(!app.discarding);
        assert_eq!(app.update.phase, Phase::Ready);
        assert_eq!(app.update.version(), "0.1.71");
    }

    #[test]
    fn reuse_requires_the_same_asset_and_valid_bytes() {
        let state = ready();
        let cache = state.ready.as_ref();
        let mut same = release("0.1.71");
        same.notes = "updated notes".into();
        assert!(matches!(refresh(Request::Install, cache, Some(same.clone()), |_, _| true), Ok(Refresh::Reuse)));
        assert!(matches!(refresh(Request::Install, cache, Some(same.clone()), |_, _| false), Ok(Refresh::Download(_))));
        same.signature = "replaced".into();
        assert!(matches!(refresh(Request::Install, cache, Some(same), |_, _| true), Ok(Refresh::Download(_))));
    }

    #[test]
    fn install_refresh_failure_never_starts_the_old_installer() {
        let cc = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&cc, Default::default(), crate::settings::Store::in_memory());
        app.update = ready();
        app.update.phase = Phase::Checking;
        app.update_checked(Request::Install, Err("offline".into()));
        assert_eq!(app.update.phase, Phase::Ready);
        assert_eq!(app.update.version(), "0.1.71");
        app.update.phase = Phase::Downloading;
        app.update_downloaded(Request::Install, release("0.1.75"), Err("unavailable".into()));
        assert_eq!(app.update.phase, Phase::Ready);
        assert_eq!(app.update.version(), "0.1.71");
        assert_eq!(app.update.ready.unwrap().file, PathBuf::from("cached-installer"));
    }

    #[test]
    fn headless_install_refresh_uses_new_download_and_prompts_for_current_edits() {
        let cc = eframe::CreationContext::_new_kittest(egui::Context::default());
        let mut app = App::new(&cc, Default::default(), crate::settings::Store::in_memory());
        let temp = tempfile::tempdir().unwrap();
        app.update = ready();
        app.update.ready.as_mut().unwrap().file = temp.path().join("old");
        app.update.phase = Phase::Downloading;
        let tab = app.repo_tab_id("update-draft");
        let draft = &mut app.repo_mut(tab).unwrap().diff_ui;
        draft.target = Some(crate::app::repo::DiffTarget {
            source: gitcraft_core::git::DiffSource::Unstaged, file: "edit.txt".into(), untracked: false, parent: None,
        });
        draft.editing = true;
        draft.draft = Some("changed during download".into());
        let file = temp.path().join("new");
        app.update_downloaded(Request::Install, release("0.1.75"), Ok(file.clone()));
        assert!(app.dialog.is_some());
        assert_eq!(app.update.phase, Phase::Ready);
        assert_eq!(app.update.version(), "0.1.75");
        assert_eq!(app.update.ready.as_ref().unwrap().file, file);
        assert!(app.repo(tab).unwrap().diff_ui.draft.is_some());
    }
}
