//! The editor minimap: a zoomed-out copy of the text right of it, two points per row and a
//! fraction of a point per character, in the editor's syntax colours. Behind the text it marks
//! added, modified and removed lines, search matches and conflicts. Right-edge lanes show staged
//! and unstaged changes. A slider covers the rows
//! the editor shows. Clicking or dragging moves the slider and the wheel scrolls the editor.
//!
//! Adapted from rustext's code editor minimap (`crates/rustext-egui/src/code_editor/minimap.rs`
//! at b306fe6, GPL-3.0-only, <https://github.com/zeuros/rustext>), the same licence as GitCraft.

use super::{ACCENT, BAD, GOOD, git_gutter::Change, p, split_view::Scroll};
use crate::app::highlight::Runs;
use egui::epaint::text::Glyph;
use egui::{Color32, Id, Rect, Sense, Stroke, StrokeKind, Ui, pos2, vec2};

/// Width of the minimap, in points.
pub(super) const WIDTH: f32 = 90.0;

/// Height of a minimap row, in points.
const ROW_HEIGHT: f32 = 2.0;

/// Columns the minimap shows; longer rows are cut.
const COLUMNS: usize = 120;

/// Space around the columns, in points.
const PADDING: f32 = 3.0;

/// Width of the lane at the left edge that marks changed lines and conflict markers.
const LANE: f32 = 2.0;

/// The narrowest editor that still gets a minimap beside it.
const MIN_BODY: f32 = 4.0 * WIDTH;

/// What a minimap row marks besides its text.
#[derive(Clone, Copy, Default)]
pub(super) struct Mark {
    /// Fills the whole row behind the text.
    pub tint: Option<Color32>,
    /// Fills the lane at the left edge.
    pub lane: Option<Color32>,
    /// The row's line has a search match.
    pub found: bool,
    /// Staged, then unstaged, at the right edge. A row may have both.
    pub git: [bool; 2],
}

impl Mark {
    fn line(change: Change) -> Color32 {
        match change {
            Change::Added => GOOD,
            Change::Modified => ACCENT,
            Change::Removed => BAD,
        }
    }

    pub(super) fn source(status: [Option<Change>; 2], fallback: impl FnOnce() -> Option<Change>) -> Self {
        let lane = status[1].or(status[0]).or_else(fallback).map(Self::line);
        Self {
            lane,
            tint: lane.map(|color| color.gamma_multiply(0.25)),
            git: status.map(|kind| kind.is_some()),
            ..Default::default()
        }
    }
}

/// One visual row of the editor, as the minimap draws it.
pub(super) struct Row<'a> {
    pub glyphs: &'a [Glyph],
    /// The syntax colours of the row's line, in bytes of the line.
    pub runs: Option<&'a Runs>,
    /// Bytes of the line before the row's first glyph: non-zero for a wrapped continuation.
    pub byte: usize,
    pub mark: Mark,
}

/// Splits `body` into the editor and the minimap right of it, unless the minimap is off or the
/// editor would be too narrow.
pub(super) fn reserve(mut body: Rect, on: bool) -> (Rect, Option<Rect>) {
    if !on || body.width() < MIN_BODY {
        return (body, None);
    }
    let minimap = Rect::from_min_max(pos2(body.right() - WIDTH, body.top()), body.max);
    body.max.x = minimap.left();
    (body, Some(minimap))
}

/// Where the rows and the slider are, for `rows` editor rows scrolled as `scroll` describes.
#[derive(Clone, Copy, Debug, PartialEq)]
struct Layout {
    /// The first editor row at the top of the minimap.
    first_row: usize,
    /// The slider's top, from the minimap's top.
    slider_top: f32,
    slider_height: f32,
    /// Height of the minimap's rows, at most the minimap's height.
    span: f32,
}

fn layout(height: f32, rows: usize, scroll: Scroll) -> Layout {
    let content = rows as f32 * ROW_HEIGHT;
    let span = content.min(height).max(0.0);
    let slider_height = if scroll.total > 0.0 {
        (scroll.viewport / scroll.total * content).clamp(ROW_HEIGHT.min(span), span)
    } else {
        span
    };
    let fraction = fraction(scroll);
    // When the rows are taller than the minimap, the minimap scrolls with the editor, so the
    // slider always covers the rows the editor shows.
    let hidden = (rows as f32 - span / ROW_HEIGHT).max(0.0);
    Layout {
        first_row: (fraction * hidden).round() as usize,
        slider_top: fraction * (span - slider_height),
        slider_height,
        span,
    }
}

fn fraction(scroll: Scroll) -> f32 {
    let max = (scroll.total - scroll.viewport).max(0.0);
    if max > 0.0 {
        (scroll.top / max).clamp(0.0, 1.0)
    } else {
        0.0
    }
}

/// The editor offset that puts the slider's top at `slider_top`.
fn offset_for(layout: Layout, scroll: Scroll, slider_top: f32) -> f32 {
    let travel = layout.span - layout.slider_height;
    let fraction = if travel > 0.0 {
        (slider_top / travel).clamp(0.0, 1.0)
    } else {
        0.0
    };
    fraction * (scroll.total - scroll.viewport).max(0.0)
}

fn geometry_id(id: Id) -> Id {
    id.with("geometry")
}

/// Handles the pointer on the minimap with the editor's geometry from the last frame, before the
/// editor shows, so a drag moves the text in the same frame. Returns the new scroll offset.
pub(super) fn interact(ui: &Ui, id: Id, rect: Rect, git: bool) -> Option<f32> {
    let response = ui.interact(rect, id, Sense::click_and_drag());
    response.widget_info(|| {
        egui::WidgetInfo::labeled(egui::Role::Slider, ui.is_enabled(), tr!("diff-minimap"))
    });
    let response = if git {
        response.on_hover_ui(|ui| { ui.label(tr!("diff-minimap-status")); })
    } else {
        response
    };
    let (rows, scroll) = ui.data(|data| data.get_temp::<(usize, Scroll)>(geometry_id(id)))?;
    let layout = layout(rect.height(), rows, scroll);
    let grip_id = id.with("grip");
    if response.is_pointer_button_down_on()
        && ui.input(|input| input.pointer.primary_pressed())
        && let Some(pointer) = response.interact_pointer_pos()
    {
        let top = rect.top() + layout.slider_top;
        let grab = if (top..=top + layout.slider_height).contains(&pointer.y) {
            pointer.y - top
        } else {
            layout.slider_height / 2.0
        };
        ui.data_mut(|data| data.insert_temp(grip_id, grab));
    }
    if (response.clicked() || response.dragged())
        && let Some(pointer) = response.interact_pointer_pos()
    {
        let grab = ui
            .data(|data| data.get_temp::<f32>(grip_id))
            .unwrap_or(layout.slider_height / 2.0);
        return Some(offset_for(layout, scroll, pointer.y - rect.top() - grab));
    }
    if response.hovered() {
        let wheel = ui.input(|input| input.smooth_scroll_delta().y);
        if wheel != 0.0 {
            return Some(scroll.clamp(scroll.top - wheel));
        }
    }
    None
}

/// Paints the minimap for `rows` editor rows, `row` giving each one, and remembers the geometry
/// for the next frame's [`interact`].
pub(super) fn paint<'a>(
    ui: &Ui,
    id: Id,
    rect: Rect,
    rows: usize,
    scroll: Scroll,
    ink: Color32,
    row: impl Fn(usize) -> Row<'a>,
) {
    ui.data_mut(|data| data.insert_temp(geometry_id(id), (rows, scroll)));
    let colors = p();
    let painter = ui.painter().with_clip_rect(rect.intersect(ui.clip_rect()));
    painter.rect_filled(rect, 0, colors.field);
    painter.vline(rect.left(), rect.y_range(), Stroke::new(1.0, colors.line));
    let layout = layout(rect.height(), rows, scroll);
    let left = rect.left() + LANE + PADDING;
    let column = (rect.width() - 3.0 * LANE - 2.0 * PADDING) / COLUMNS as f32;
    let shown = (rect.height() / ROW_HEIGHT) as usize + 1;
    for index in layout.first_row..(layout.first_row + shown).min(rows) {
        let top = rect.top() + (index - layout.first_row) as f32 * ROW_HEIGHT;
        let band = |from: f32, to: f32, color: Color32| {
            painter.rect_filled(
                Rect::from_min_max(pos2(from, top), pos2(to, top + ROW_HEIGHT)),
                0,
                color,
            );
        };
        let Row {
            glyphs,
            runs,
            byte,
            mark,
        } = row(index);
        if let Some(tint) = mark.tint {
            band(rect.left() + 1.0, rect.right(), tint);
        }
        if mark.found {
            band(rect.left() + 1.0, rect.right(), ACCENT.gamma_multiply(0.55));
        }
        if let Some(lane) = mark.lane {
            band(rect.left() + 1.0, rect.left() + 1.0 + LANE, lane);
        }
        let middle = rect.right() - LANE;
        if mark.git[0] {
            band(middle - LANE, middle, GOOD);
        }
        if mark.git[1] {
            band(middle, rect.right(), ACCENT);
        }
        paint_text(glyphs.iter().map(|glyph| glyph.chr), runs, byte, ink, |from, to, color| {
            let x = |at: usize| left + at as f32 * column;
            painter.rect_filled(
                Rect::from_min_size(pos2(x(from), top), vec2(x(to) - x(from), ROW_HEIGHT - 0.5)),
                0,
                color.gamma_multiply(0.7),
            );
        });
    }
    let slider = Rect::from_min_size(
        pos2(rect.left() + 1.0, rect.top() + layout.slider_top),
        vec2(rect.width() - 1.0, layout.slider_height),
    );
    let focused = ui.memory(|memory| memory.has_focus(id));
    painter.rect_filled(slider, 1.0, colors.fg.gamma_multiply(0.12));
    painter.rect_stroke(
        slider,
        1.0,
        Stroke::new(
            1.0,
            if focused {
                ACCENT
            } else {
                colors.fg.gamma_multiply(0.3)
            },
        ),
        StrokeKind::Inside,
    );
}

/// Calls `run` for each run of non-blank characters of one colour, in columns of the row.
fn paint_text(
    chars: impl Iterator<Item = char>,
    runs: Option<&Runs>,
    mut byte: usize,
    ink: Color32,
    mut run: impl FnMut(usize, usize, Color32),
) {
    let color_at = |byte: usize| {
        runs.and_then(|runs| {
            runs.iter()
                .find(|(_, range)| range.contains(&byte))
                .map(|(color, _)| *color)
        })
        .unwrap_or(ink)
    };
    let mut open: Option<(usize, Color32)> = None;
    let mut end = 0;
    for (at, chr) in chars.take(COLUMNS).enumerate() {
        end = at + 1;
        let color = (!chr.is_whitespace()).then(|| color_at(byte));
        byte += chr.len_utf8();
        match (open, color) {
            (Some((_, current)), Some(color)) if current == color => {}
            (Some((start, current)), _) => {
                run(start, at, current);
                open = color.map(|color| (at, color));
            }
            (None, color) => open = color.map(|color| (at, color)),
        }
    }
    if let Some((start, color)) = open {
        run(start, end, color);
    }
}

/// Whether the characters of a row start a Git conflict marker line.
pub(super) fn conflict_marker(mut chars: impl Iterator<Item = char>) -> bool {
    let Some(first) = chars.next().filter(|c| matches!(c, '<' | '=' | '>' | '|')) else {
        return false;
    };
    let run = 1 + chars.by_ref().take(6).take_while(|c| *c == first).count();
    run == 7 && chars.next().is_none_or(|c| first != '=' && c == ' ')
}

#[cfg(test)]
mod tests {
    use super::*;

    fn scroll(top: f32, viewport: f32, total: f32) -> Scroll {
        Scroll {
            top,
            viewport,
            total,
        }
    }

    #[test]
    fn modified_rows_are_distinct_even_without_git_lanes() {
        let mark = |kind| Mark::source([None, None], || Some(kind));
        assert_eq!(mark(Change::Added).lane, Some(GOOD));
        assert_eq!(mark(Change::Modified).lane, Some(ACCENT));
        assert_eq!(mark(Change::Removed).lane, Some(BAD));
        assert_eq!(mark(Change::Modified).git, [false, false]);
    }

    #[test]
    fn headless_million_line_minimap_only_visits_visible_rows_and_keeps_both_git_lanes() {
        let ctx = egui::Context::default();
        let rect = Rect::from_min_size(pos2(0.0, 0.0), vec2(WIDTH, 400.0));
        let visited = std::cell::Cell::new(0);
        let mut output = ctx.run_ui(egui::RawInput { screen_rect: Some(rect), ..Default::default() }, |ui| {
            visited.set(0);
            paint(ui, ui.scope_id(), rect, 1_000_000, scroll(9_999_500.0, 1_000.0, 20_000_000.0), Color32::WHITE, |index| {
                visited.set(visited.get() + 1);
                assert!((499_900..=500_100).contains(&index));
                let mark = if index == 500_000 {
                    let status = [Some(Change::Added), Some(Change::Modified)];
                    Mark { found: true, ..Mark::source(status, || None) }
                } else {
                    Mark::default()
                };
                Row { glyphs: &[], runs: None, byte: 0, mark }
            });
        });
        output.textures_delta.clear();
        assert_eq!(visited.get(), 201);
        let painted = |x, color| output.shapes.iter().any(|shape| matches!(
            &shape.shape, egui::Shape::Rect(r) if r.fill == color && r.rect.left() == x && r.rect.top() == 200.0
        ));
        assert!(painted(1.0, ACCENT));
        assert!(painted(WIDTH - 2.0 * LANE, GOOD));
        assert!(painted(WIDTH - LANE, ACCENT));
    }

    #[test]
    fn short_documents_map_rows_one_to_one() {
        // 100 rows of 20 points: the minimap is 200 points tall, shorter than its 400.
        let at = |top| layout(400.0, 100, scroll(top, 500.0, 2000.0));
        assert_eq!(at(0.0).first_row, 0);
        assert_eq!(at(0.0).span, 200.0);
        assert_eq!(at(0.0).slider_height, 50.0);
        assert_eq!(at(0.0).slider_top, 0.0);
        assert_eq!(at(1500.0).slider_top, 150.0);
        // The slider's top row is the editor's first visible row: 750 / 20 = row 37.5.
        assert_eq!(at(750.0).slider_top / ROW_HEIGHT, 37.5);
    }

    #[test]
    fn long_documents_scroll_the_minimap_with_the_slider_on_the_visible_rows() {
        // 10,000 rows of 20 points in a 400 point minimap that shows 200 rows.
        let total = 200_000.0;
        let viewport = 1000.0;
        for top in [0.0, 37_000.0, 99_500.0, total - viewport] {
            let layout = layout(400.0, 10_000, scroll(top, viewport, total));
            let first_visible = top / 20.0;
            let under_slider = layout.first_row as f32 + layout.slider_top / ROW_HEIGHT;
            assert!(
                (under_slider - first_visible).abs() <= 1.0,
                "{top}: {under_slider} vs {first_visible}"
            );
        }
    }

    #[test]
    fn dragging_the_slider_inverts_its_position() {
        let at = scroll(0.0, 1000.0, 200_000.0);
        let layout = layout(400.0, 10_000, at);
        let travel = layout.span - layout.slider_height;
        assert_eq!(offset_for(layout, at, 0.0), 0.0);
        assert_eq!(offset_for(layout, at, travel), 199_000.0);
        assert_eq!(offset_for(layout, at, travel / 2.0), 99_500.0);
        assert_eq!(offset_for(layout, at, -50.0), 0.0);
        assert_eq!(offset_for(layout, at, travel + 50.0), 199_000.0);
    }

    #[test]
    fn a_document_that_fits_does_not_scroll() {
        let at = scroll(0.0, 1000.0, 400.0);
        let layout = layout(400.0, 20, at);
        assert_eq!(layout.slider_height, layout.span);
        assert_eq!(offset_for(layout, at, 30.0), 0.0);
    }

    #[test]
    fn the_editor_needs_room_for_a_minimap() {
        let body = Rect::from_min_size(pos2(0.0, 0.0), vec2(800.0, 300.0));
        let (editor, minimap) = reserve(body, true);
        assert_eq!(editor.right(), 800.0 - WIDTH);
        assert_eq!(minimap.map(|rect| rect.width()), Some(WIDTH));
        assert_eq!(reserve(body, false), (body, None));
        let narrow = Rect::from_min_size(pos2(0.0, 0.0), vec2(MIN_BODY - 1.0, 300.0));
        assert_eq!(reserve(narrow, true), (narrow, None));
    }

    #[test]
    fn text_runs_follow_colours_and_skip_blanks() {
        let red = Color32::RED;
        let runs: Runs = vec![(red, 4..5)];
        let mut seen = Vec::new();
        paint_text("ab  cd".chars(), Some(&runs), 0, Color32::WHITE, |a, b, c| {
            seen.push((a, b, c))
        });
        assert_eq!(seen, [(0, 2, Color32::WHITE), (4, 5, red), (5, 6, Color32::WHITE)]);
    }

    #[test]
    fn conflict_markers_are_recognised() {
        for marker in ["<<<<<<< HEAD", "=======", ">>>>>>> feature", "||||||| base"] {
            assert!(conflict_marker(marker.chars()), "{marker}");
        }
        for text in ["<<<<<< HEAD", "========", "a <<<<<<<", "<<<<<<<HEAD", ""] {
            assert!(!conflict_marker(text.chars()), "{text}");
        }
    }
}
