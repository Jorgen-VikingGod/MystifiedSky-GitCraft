//! Installed VS Code color themes. Discovery and parsing run off the UI thread.
mod catalog;

use super::{
    App, Msg,
    theme::{self, Palette},
};
use catalog::{Entry, Loaded};
use egui::Color32;
use std::sync::{
    Arc, RwLock,
    atomic::{AtomicU64, Ordering},
};

#[derive(Default)]
pub(super) struct Catalog {
    pub entries: Option<Arc<Vec<Entry>>>,
    scanning: bool,
    request: Option<(String, bool)>,
    version: u64,
    pub missing: bool,
}

struct Active {
    syntax: Arc<syntect::highlighting::Theme>,
    palette: Option<Palette>,
    selection: Option<Color32>,
}

static ACTIVE: RwLock<Option<Active>> = RwLock::new(None);
static REVISION: AtomicU64 = AtomicU64::new(0);

pub(super) fn revision() -> u64 {
    REVISION.load(Ordering::Acquire)
}

pub(super) fn syntax() -> Option<Arc<syntect::highlighting::Theme>> {
    ACTIVE
        .read()
        .ok()?
        .as_ref()
        .map(|active| active.syntax.clone())
}

pub(super) fn palette(fallback: Palette) -> Palette {
    ACTIVE
        .read()
        .ok()
        .and_then(|guard| guard.as_ref()?.palette)
        .unwrap_or(fallback)
}

pub(super) fn selection() -> Option<Color32> {
    ACTIVE.read().ok()?.as_ref()?.selection
}

impl Active {
    fn clear_window(&mut self) -> bool {
        let changed = self.palette.is_some() || self.selection.is_some();
        self.palette = None;
        self.selection = None;
        changed
    }

    fn new(data: Loaded, dark: bool, window: bool) -> Self {
        let color = |key: &str| {
            data.colors
                .get(key)
                .copied()
                .or(match key {
                    "editor.background" => data.syntax.settings.background,
                    "editor.selectionBackground" => data.syntax.settings.selection,
                    _ => None,
                })
                .map(|c| Color32::from_rgba_unmultiplied(c.r, c.g, c.b, c.a))
        };
        let selection = window
            .then(|| color("editor.selectionBackground"))
            .flatten();
        let palette = window.then(|| {
            let mut p = Palette::of(if dark {
                theme::Theme::Dark
            } else {
                theme::Theme::Light
            });
            p.app = color("editor.background").unwrap_or(p.app);
            p.fg = color("editor.foreground").unwrap_or(p.fg);
            p.panel = color("sideBar.background").unwrap_or(p.panel);
            p.field = color("input.background").unwrap_or(p.field);
            p.tabs = color("editorGroupHeader.tabsBackground").unwrap_or(p.tabs);
            p.titlebar = color("titleBar.activeBackground").unwrap_or(p.titlebar);
            p.selrow = color("list.activeSelectionBackground").unwrap_or(p.selrow);
            p
        });
        Self {
            syntax: Arc::new(data.syntax),
            palette,
            selection,
        }
    }
}

impl App {
    pub(super) fn scan_vs_themes(&mut self) {
        if self.vs_themes.scanning {
            return;
        }
        self.vs_themes.scanning = true;
        self.spawn(|| {
            let entries = Arc::new(catalog::scan());
            Msg::Apply(Box::new(move |app| {
                app.vs_themes.entries = Some(entries);
                app.vs_themes.scanning = false;
                app.vs_themes.request = None;
                app.sync_vs_theme();
            }))
        });
    }

    pub(super) fn sync_vs_theme(&mut self) {
        let id = self.settings.string("vscodeTheme", "");
        let window = self.settings.flag("vscodeWindow", false);
        if id.is_empty() && self.vs_themes.request.is_none() && syntax().is_none() {
            self.vs_themes.missing = false;
            return;
        }
        if !id.is_empty() && self.vs_themes.entries.is_none() {
            self.scan_vs_themes();
            return;
        }
        if self
            .vs_themes
            .request
            .as_ref()
            .is_some_and(|(key, w)| *key == id && *w == window)
        {
            return;
        }
        // Restore native window colors even if the syntax reload stalls.
        if !window {
            let changed = ACTIVE
                .write()
                .unwrap_or_else(|e| e.into_inner())
                .as_mut()
                .is_some_and(Active::clear_window);
            if changed {
                theme::refresh(&self.ctx);
                self.ctx.request_repaint();
            }
        }
        self.vs_themes.version += 1;
        let version = self.vs_themes.version;
        let entry = self
            .vs_themes
            .entries
            .as_ref()
            .and_then(|entries| entries.iter().find(|e| e.id == id))
            .cloned();
        self.vs_themes.request = Some((id.clone(), window));
        self.vs_themes.missing = false;
        let Some(entry) = entry else {
            self.vs_themes.missing = !id.is_empty();
            self.install_vs_theme(None);
            return;
        };
        self.spawn(move || {
            let loaded = entry
                .load()
                .map(|theme| Active::new(theme, entry.dark, window));
            Msg::Apply(Box::new(move |app| {
                if app.vs_themes.version == version {
                    app.vs_themes.missing = loaded.is_none();
                    app.install_vs_theme(loaded);
                }
            }))
        });
    }

    fn install_vs_theme(&mut self, active: Option<Active>) {
        *ACTIVE.write().unwrap_or_else(|e| e.into_inner()) = active;
        REVISION.fetch_add(1, Ordering::Release);
        // Invalidate color data only. Keep the open file, draft, generation and Git reads.
        for cache in self.diffs.values_mut() {
            cache.hl = None;
            cache.hunk_hl = None;
            cache.highlighting = None;
        }
        theme::refresh(&self.ctx);
        self.ctx.request_repaint();
    }
}
