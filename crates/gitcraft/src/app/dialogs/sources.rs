//! The sources sidebar shared by the Clone, New/Init and Add Remote dialogs: its header with
//! the sources badge and its actions, the mark before each source, and the panel a form shows
//! while the chosen service is not ready.

use super::super::fonts;
use super::super::icons::{self, Icon};
use super::super::theme::{self, p};
use super::super::widgets::{self, Tip, Tone};
use egui::{RichText, Sense, Ui, Vec2, pos2, vec2};
use gitcraft_l10n::tr;

/// A header button that was pressed.
pub(super) enum Action {
    /// Open Integrations for the chosen source's service.
    Connect,
    /// Read the chosen source's list again.
    Refresh,
}

/// Which actions the header shows for the chosen source: Refresh reads a list that can be read
/// again, Connect manages (or starts) the account, and `disconnected` tips Connect accordingly.
#[derive(Clone, Copy, Default)]
pub(super) struct Actions {
    pub refresh: bool,
    pub connect: bool,
    pub disconnected: bool,
}

/// The mark before a source's name in the list.
pub(super) fn icon(id: &str) -> Icon {
    match id {
        "url" => Icon::Globe,
        "local" => Icon::Laptop,
        s if s.starts_with("github") => Icon::Github,
        s if s.starts_with("gitlab") => Icon::Gitlab,
        _ => Icon::Cloud,
    }
}

/// The sources header above a sidebar's source list: a cloud mark, the title and a badge
/// counting the hosting services ("N/M" connected once known, in an accent tone when one is),
/// with the actions at the right on one line. Returns the action whose button was pressed.
pub(super) fn sidebar_header(
    ui: &mut Ui,
    token: u64,
    items: &[(String, String, bool)],
    connections: Option<(usize, usize)>,
    actions: Actions,
) -> Option<Action> {
    let c = p();
    let (bar, _) = ui.allocate_exact_size(vec2(ui.available_width(), theme::size::BAR), Sense::hover());
    ui.painter().rect_filled(bar, egui::CornerRadius::ZERO, c.panel2);
    ui.painter().line_segment([bar.right_top(), bar.right_bottom()], egui::Stroke::new(1.0, c.line));
    ui.painter().line_segment([bar.left_bottom(), bar.right_bottom()], egui::Stroke::new(1.0, c.line));
    // The actions sit at the right on one line; Connect keeps its place when Refresh appears.
    let w = widgets::MIN_TARGET;
    let mut right = bar.right() - theme::space::SM;
    let mut pressed = None;
    if actions.connect {
        let tip = if actions.disconnected { tr!("dialogs-connect-account") } else { tr!("dialogs-manage-connection") };
        let rect = egui::Rect::from_min_size(pos2(right - w, bar.center().y - w / 2.0), Vec2::splat(w));
        if widgets::icon_button_at(ui, rect, ui.scope_id().with(("sources_connect", token)), Icon::Plug, tip, true).clicked() {
            pressed = Some(Action::Connect);
        }
        right -= w + theme::space::SM;
    }
    if actions.refresh
        && widgets::icon_button_at(
            ui,
            egui::Rect::from_min_size(pos2(right - w, bar.center().y - w / 2.0), Vec2::splat(w)),
            ui.scope_id().with(("sources_refresh", token)),
            Icon::RotateCcw,
            tr!("dialogs-refresh-repositories"),
            true,
        )
        .clicked()
    {
        pressed = Some(Action::Refresh);
    }
    // The title ends before the badge, and the badge before the buttons.
    let total = items.iter().filter(|(id, _, _)| id != "url" && id != "local").count();
    let (count, tone, tip) = match connections {
        Some((connected, _)) => (
            tr!("dialogs-sources-connected-count", connected = connected, total = total),
            if connected > 0 { Tone::Accent } else { Tone::Neutral },
            tr!("dialogs-sources-connected-tooltip", connected = connected, total = total),
        ),
        None => (total.to_string(), Tone::Neutral, tr!("dialogs-sources").to_owned()),
    };
    let count_galley = widgets::badge_galley(ui, &count, tone);
    let icon_x = bar.left() + theme::space::LG;
    icons::paint(
        ui,
        egui::Rect::from_min_size(pos2(icon_x, bar.center().y - theme::size::ICON / 2.0), Vec2::splat(theme::size::ICON)),
        Icon::Cloud,
        theme::size::ICON,
        theme::ACCENT,
    );
    let text_x = icon_x + theme::size::ICON + theme::space::XS;
    let badge_end = right - theme::space::XS;
    let title = widgets::fit(
        ui,
        tr!("dialogs-sources"),
        fonts::semibold(theme::text::BODY),
        c.white(1.0),
        (badge_end - widgets::badge_width(&count_galley) - theme::space::SM - text_x).max(0.0),
    );
    let title_w = title.size().x;
    ui.painter().galley(pos2(text_x, bar.center().y - title.size().y / 2.0), title, c.white(1.0));
    let badge_rect = widgets::paint_badge(ui.painter(), pos2(text_x + title_w + theme::space::SM, bar.center().y), count_galley, tone);
    // The badge reads its count to the pointer and screen readers.
    let badge = ui.interact(badge_rect, ui.scope_id().with(("sources_badge", token)), Sense::hover());
    badge.widget_info(|| egui::WidgetInfo::labeled(egui::Role::Label, true, &tip));
    badge.tip(&tip);
    pressed
}

/// A message in the form's room while the chosen service is not ready, with the service's name
/// over it when there is one.
pub(super) fn status_panel(ui: &mut Ui, heading: Option<&str>, message: &str) {
    let c = p();
    if let Some(heading) = heading {
        ui.label(RichText::new(heading).font(fonts::semibold(theme::text::TITLE)).color(c.white(1.0)));
        ui.add_space(theme::space::SM);
    }
    ui.add(egui::Label::new(RichText::new(message).size(theme::text::BODY).color(c.fg2)).wrap());
}
