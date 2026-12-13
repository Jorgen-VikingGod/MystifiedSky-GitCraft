//! Automatic updates: check GitHub Releases at start-up and every hour while GitCraft is open,
//! download a newer version in the background and offer "Update Ready (Restart GitCraft)".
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
    pub update: Option<Update>,
    pub file: Option<PathBuf>,
    /// Download progress in percent (`u32::MAX`: unknown).
    pub percent: Arc<AtomicU32>,
    pub error: Option<String>,
    pub checked_at: Option<Instant>,
    busy: bool,
}

impl UpdateState {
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
        if cfg!(debug_assertions) || self.screenshot.is_some() || !self.settings.flag("autoUpdate", true) || self.update.phase == Phase::Ready || self.update.busy {
            return;
        }
        let due = self.update.checked_at.is_none_or(|t| t.elapsed() >= CHECK_EVERY);
        if due {
            self.check_for_updates(false);
        } else if let Some(t) = self.update.checked_at {
            ctx.request_repaint_after(CHECK_EVERY.saturating_sub(t.elapsed()));
        }
    }

    /// Look for a newer release; when one is found, download it (in the background when
    /// automatic downloads are on, or because this was asked for).
    pub(crate) fn check_for_updates(&mut self, manual: bool) {
        if self.update.busy || self.screenshot.is_some() {
            return;
        }
        if self.update.phase == Phase::Ready {
            if manual {
                self.toast(true, tr!("app-an-update-is-ready-restart-gitcraft"));
            }
            return;
        }
        if let Err(e) = updates::can_install() {
            self.update.checked_at = Some(Instant::now());
            if manual {
                self.toast_category(e, super::NoticeCategory::Updates);
            }
            return;
        }
        self.update.busy = true;
        self.update.checked_at = Some(Instant::now());
        self.update.phase = Phase::Checking;
        self.update.error = None;
        self.spawn(move || {
            let r = updates::check(VERSION);
            Msg::Apply(Box::new(move |app: &mut App| {
                app.update.busy = false;
                match r {
                    Ok(None) => {
                        app.update.phase = Phase::None;
                        if manual {
                            app.toast(true, tr!("app-gitcraft-is-the-newest-version", version = VERSION));
                        }
                    }
                    Ok(Some(u)) => {
                        app.update.update = Some(u);
                        if manual || app.settings.flag("autoUpdate", true) {
                            app.download_update(manual);
                        } else {
                            app.update.phase = Phase::Idle;
                        }
                    }
                    Err(e) => {
                        app.update.phase = Phase::Failed;
                        if manual {
                            app.toast_category(tr!("app-could-not-check-for-updates", error = e), super::NoticeCategory::Updates);
                        }
                        app.update.error = Some(e);
                    }
                }
            }))
        });
    }

    fn download_update(&mut self, manual: bool) {
        let Some(update) = self.update.update.clone() else { return };
        self.update.busy = true;
        self.update.phase = Phase::Downloading;
        self.update.percent.store(u32::MAX, Ordering::Relaxed);
        let (percent, wake) = (self.update.percent.clone(), self.ctx.clone());
        self.spawn(move || {
            let r = updates::download(&update, move |p| {
                percent.store(p.unwrap_or(u32::MAX), Ordering::Relaxed);
                wake.request_repaint();
            });
            Msg::Apply(Box::new(move |app: &mut App| {
                app.update.busy = false;
                match r {
                    Ok(file) => {
                        app.update.file = Some(file);
                        app.update.phase = Phase::Ready;
                    }
                    Err(e) => {
                        app.update.phase = Phase::Failed;
                        if manual {
                            app.toast_category(tr!("app-the-update-could-not-be-downloaded", error = e), super::NoticeCategory::Updates);
                        }
                        app.update.error = Some(e);
                    }
                }
            }))
        });
    }

    /// "Update Ready (Restart GitCraft)": install, then start the new version.
    pub(crate) fn install_update(&mut self, _ctx: &egui::Context) {
        if self.update.phase != Phase::Ready || self.update.busy {
            return;
        }
        let Some(file) = self.update.file.clone() else { return };
        // Save or Discard first; Discard leaves the text in place until GitCraft has closed, so
        // a failure below keeps it.
        if self.ask_unsaved(Vec::new(), false, Box::new(|app: &mut App| {
            let ctx = app.ctx.clone();
            app.install_update(&ctx);
        })) {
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
        self.update.busy = true;
        self.update.phase = Phase::Installing;
        self.spawn(move || {
            let installed = updates::install(&file);
            Msg::Apply(Box::new(move |app: &mut App| {
                app.update.busy = false;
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
