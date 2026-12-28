//! The Image view of a picture change: the two versions side by side, one swiped over the
//! other, faded in (onion skin), or measured against the other (difference).

use egui::{Align2, Color32, CornerRadius, FontId, Key, Sense, Stroke, StrokeKind, Ui, Vec2, pos2, vec2};
use gitcraft_core::files::ImageKind;

use super::{App, Icon, Kind, Later, Tip as _, format_file_size, icons, p, text, widgets};
use crate::app::theme::{ACCENT, radius, size, space};

/// A side's picture texture, as egui's bytes loader has it so far.
type Texture = Option<Result<egui::load::TexturePoll, egui::load::LoadError>>;

/// The modes of the Image view, as the `diffImageMode` preference stores them.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(crate) enum ImageMode {
    #[default]
    Side,
    Swipe,
    Onion,
    Difference,
}

impl ImageMode {
    /// The mode a stored preference names, Side by side when it names none.
    fn of(stored: &str) -> Self {
        match stored {
            "swipe" => Self::Swipe,
            "onion" => Self::Onion,
            "difference" => Self::Difference,
            _ => Self::Side,
        }
    }

    /// The name the preference stores the mode under.
    fn stored(self) -> &'static str {
        match self {
            Self::Side => "side",
            Self::Swipe => "swipe",
            Self::Onion => "onion",
            Self::Difference => "difference",
        }
    }

    /// The mode at a position in the mode control.
    fn at(index: usize) -> Self {
        match index {
            1 => Self::Swipe,
            2 => Self::Onion,
            3 => Self::Difference,
            _ => Self::Side,
        }
    }

    /// The mode's position in the mode control.
    fn index(self) -> usize {
        match self {
            Self::Side => 0,
            Self::Swipe => 1,
            Self::Onion => 2,
            Self::Difference => 3,
        }
    }
}

/// What a cached difference was computed from: both sides' content hashes and the
/// sensitivity it compared with. Any of them changing asks for a new comparison.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) struct DifferenceKey {
    pub(crate) old: u64,
    pub(crate) new: u64,
    pub(crate) threshold: u8,
    pub(crate) max_texture_side: usize,
}

/// One version of the picture: an [`egui::Image`] over its bytes, which Difference mode
/// decodes again, plus what the labels and the comparison need to know.
pub(super) struct ImageSide {
    pub(super) image: egui::Image<'static>,
    /// The picture's pixel size: from the file header for a raster, from the scene for an
    /// SVG. `None` only when the bytes read as neither.
    pub(super) dimensions: Option<(u32, u32)>,
    /// The bytes behind the data URL: their length is the file size, their hash keys the
    /// cached difference, and an SVG side renders from them again at a shared size.
    pub(super) bytes: std::sync::Arc<[u8]>,
    /// The hash of [`Self::bytes`].
    pub(super) hash: u64,
    vector: bool,
}

impl ImageSide {
    pub(super) fn read(key: &str, side: &str, url: &str) -> Option<Self> {
        use std::hash::{Hash, Hasher};
        let bytes: std::sync::Arc<[u8]> = data_url_bytes(url)?.into();
        let mut hash = std::collections::hash_map::DefaultHasher::new();
        bytes.hash(&mut hash);
        let hash = hash.finish();
        let vector = is_svg(key, &bytes);
        let uri = format!("bytes://{key}-{side}-{hash:016x}{}", if vector { ".svg" } else { "" });
        let dimensions = if vector {
            super::image_compare::svg_size(&bytes)
        } else {
            image::ImageReader::new(std::io::Cursor::new(&*bytes))
                .with_guessed_format().ok().and_then(|reader| reader.into_dimensions().ok())
        };
        let image = egui::Image::from_bytes(uri, bytes.clone()).fit_to_fraction(Vec2::splat(1.0));
        Some(Self { image, dimensions, bytes, hash, vector })
    }

    fn texture(&self, ui: &Ui) -> egui::load::TextureLoadResult {
        let max_side = ui.input(|input| input.max_texture_side);
        if !self.vector && let Some((width, height)) = self.dimensions
            && (width as usize > max_side || height as usize > max_side)
        {
            return Err(egui::load::LoadError::Loading(tr!("diff-image-too-large", width = width, height = height)));
        }
        let preview_side = max_side.min(1024) as f32;
        self.image.load_for_size(ui.ctx(), Vec2::splat(preview_side / ui.pixels_per_point()))
    }
}

/// Whether a picture's URI should end in `.svg`, so egui renders it with its SVG loader:
/// the file is an SVG by name, or its head holds an `<svg` tag.
fn is_svg(key: &str, bytes: &[u8]) -> bool {
    key.to_ascii_lowercase().ends_with(".svg")
        || bytes.iter().take(2048).copied().collect::<Vec<u8>>().windows(4).any(|w| w.eq_ignore_ascii_case(b"<svg"))
}

/// The bytes of a `data:` URL holding base64.
fn data_url_bytes(url: &str) -> Option<Vec<u8>> {
    use base64::Engine;
    let (_, data) = url.split_once(";base64,")?;
    base64::engine::general_purpose::STANDARD.decode(data).ok()
}

/// What the Image view keeps between frames: the zoom and pan shared by every mode, the
/// onion skin's fade, the swipe divider's place, and the difference sensitivity.
#[derive(Clone)]
struct CompareState {
    zoom_percent: Option<u16>,
    pan: Vec2,
    /// Onion skin: how much of the "after" picture shows over the "before" one, in percent.
    opacity: u8,
    /// Swipe: where the divider sits across the canvas, 0 = all "before", 1 = all "after".
    split: f32,
    /// Difference: how large a difference per colour channel still counts as unchanged.
    threshold: u8,
}

impl Default for CompareState {
    fn default() -> Self {
        Self { zoom_percent: None, pan: Vec2::ZERO, opacity: 50, split: 0.5, threshold: 16 }
    }
}

/// The radius of the swipe divider's round handle.
const HANDLE: f32 = 10.0;

/// The Image view: a mode control and the zoom controls every mode shares, then the
/// picture itself in the mode the `diffImageMode` preference picked.
pub(super) fn show(ui: &mut Ui, app: &App, tab: u64, key: &str, images: &[Option<ImageSide>; 2], later: &mut Vec<Later>) {
    let id = ui.scope_id().with(("compare-images", tab, key));
    let mut state = ui.data_mut(|data| data.get_temp::<CompareState>(id)).unwrap_or_default();
    let both = images.iter().all(Option::is_some);
    let chosen = ImageMode::of(&app.settings.string("diffImageMode", "side"));
    // A comparison needs both versions; with one missing, the sides show side by side.
    let mode = if both { chosen } else { ImageMode::Side };

    ui.horizontal_wrapped(|ui| {
        ui.spacing_mut().item_spacing.x = space::XS;
        let needs_both = tr!("diff-needs-both-versions");
        let modes = [
            (None, tr!("diff-side-by-side"), true, ""),
            (None, tr!("diff-swipe"), both, needs_both),
            (None, tr!("diff-onion-skin"), both, needs_both),
            (None, tr!("diff-difference"), both, needs_both),
        ];
        if let Some(i) = widgets::segmented_choices(ui, id.with("mode"), None, size::CONTROL_SM, &modes, mode.index()) {
            let picked = ImageMode::at(i);
            if picked != chosen {
                let stored = picked.stored();
                later.push(Box::new(move |app: &mut App| app.settings.set("diffImageMode", stored)));
            }
        }
        ui.add_space(space::SM);
        if widgets::toggle_chip(ui, state.zoom_percent.is_none(), None, tr!("diff-fit"), size::CONTROL_SM).clicked() {
            state.zoom_percent = None;
            state.pan = Vec2::ZERO;
        }
        if widgets::button(ui, Kind::Default, None, tr!("diff-actual-size"), size::CONTROL_SM, true).tip(tr!("diff-show-one-image-pixel-per-screen")).clicked() {
            state.zoom_percent = Some(100);
            state.pan = Vec2::ZERO;
        }
        let mut zoom = state.zoom_percent.unwrap_or(100);
        let zoom_slider = egui::Slider::new(&mut zoom, 10..=400).suffix("%").text(tr!("diff-linked-zoom")).show_value(state.zoom_percent.is_some());
        if ui.add(zoom_slider).changed() {
            state.zoom_percent = Some(zoom);
        }
        if mode == ImageMode::Onion {
            ui.add_space(space::SM);
            ui.add(egui::Slider::new(&mut state.opacity, 0..=100).suffix("%").text(tr!("diff-after-opacity")));
        }
        if mode == ImageMode::Difference && both {
            ui.add_space(space::SM);
            ui.add(egui::Slider::new(&mut state.threshold, 0..=255).text(tr!("diff-image-sensitivity")))
                .tip(tr!("diff-image-sensitivity-tip"));
        }
    });
    ui.add_space(space::SM);

    if mode == ImageMode::Difference {
        difference(ui, &mut state, app, tab, key, images, later);
        ui.data_mut(|data| data.insert_temp(id, state));
        return;
    }
    // Resolve the cached textures at a bounded SVG raster size. Raster image sizes use the
    // file headers, so fit and 100 % are independent of the panel width and desktop scaling.
    let textures = images.each_ref().map(|side| side.as_ref().map(|side| side.texture(ui)));
    let sizes = std::array::from_fn::<_, 2, _>(|index| {
        images[index].as_ref().and_then(|side| side.dimensions)
            .map(|(width, height)| vec2(width as f32, height as f32))
            .or_else(|| textures[index].as_ref()?.as_ref().ok()?.size())
            .unwrap_or(Vec2::ZERO)
    });

    match mode {
        ImageMode::Side | ImageMode::Onion => sides(ui, &mut state, images, &textures, &sizes, mode == ImageMode::Onion),
        ImageMode::Swipe => swipe(ui, id, &mut state, &textures, &sizes),
        ImageMode::Difference => unreachable!("Difference uses only the comparison texture"),
    }
    ui.data_mut(|data| data.insert_temp(id, state));
}

/// What a side's caption reads: its name, its pixel size and its file size.
fn describe(images: &[Option<ImageSide>; 2], index: usize) -> String {
    let name = if index == 0 { tr!("diff-before") } else { tr!("diff-after") };
    match images[index].as_ref() {
        None => name.to_owned(),
        Some(side) => {
            let bytes = format_file_size(side.bytes.len() as u64);
            match side.dimensions {
                Some((width, height)) => format!("{name}  ·  {width} × {height} px  ·  {bytes}"),
                None => format!("{name}  ·  {bytes}"),
            }
        }
    }
}

/// The draw scale (fit to the canvas, or the chosen zoom) and how far the picture may pan.
fn fit_and_pan(state: &CompareState, world: Vec2, canvas: Vec2, ppp: f32) -> (f32, Vec2) {
    let usable = (canvas - Vec2::splat(2.0 * space::MD)).max(Vec2::splat(1.0));
    let fit = (usable.x / world.x.max(1.0)).min(usable.y / world.y.max(1.0));
    let scale = state.zoom_percent.map(|zoom| f32::from(zoom) / 100.0 / ppp).unwrap_or(fit);
    let pan_limit = ((world * scale - canvas) * 0.5).max(Vec2::ZERO);
    (scale, pan_limit)
}

/// The canvas height left under the view's controls: the caption row where one is drawn,
/// plus the spacing around it.
fn canvas_height(ui: &Ui, caption_row: bool) -> f32 {
    (ui.available_height() - space::SM - if caption_row { size::CONTROL_XS } else { 0.0 }).max(1.0)
}

/// Side by side, and the onion skin (one canvas, the "after" picture faded over the
/// "before" one by the opacity slider).
fn sides(ui: &mut Ui, state: &mut CompareState, images: &[Option<ImageSide>; 2], textures: &[Texture; 2], sizes: &[Vec2; 2], onion: bool) {
    let c = p();
    let world = sizes[0].max(sizes[1]);
    let width = ui.available_width();
    let canvas_width = if onion { width.max(1.0) } else { ((width - space::SM) / 2.0).max(1.0) };
    let canvas = vec2(canvas_width, canvas_height(ui, true));
    let (scale, pan_limit) = fit_and_pan(state, world, canvas, ui.pixels_per_point());
    let mut rectangles = Vec::with_capacity(2);
    ui.horizontal_top(|ui| {
        ui.spacing_mut().item_spacing.x = space::SM;
        let panels = if onion { 1 } else { 2 };
        for index in 0..panels {
            ui.vertical(|ui| {
                ui.allocate_ui_with_layout(vec2(canvas_width, size::CONTROL_XS), egui::Layout::left_to_right(egui::Align::Center), |ui| {
                    let heading = if onion { format!("{}     /     {}", describe(images, 0), describe(images, 1)) } else { describe(images, index) };
                    ui.add(egui::Label::new(egui::RichText::new(&heading).size(text::SMALL).color(c.fg2)).truncate()).tip(heading);
                });
                let (rect, response) = ui.allocate_exact_size(canvas, Sense::drag());
                if pan_limit != Vec2::ZERO {
                    state.pan += response.drag_delta();
                    response.on_hover_cursor(egui::CursorIcon::Grab).tip(tr!("diff-drag-to-pan-both-images"));
                }
                rectangles.push(rect);
            });
        }
    });
    state.pan = state.pan.clamp(-pan_limit, pan_limit);
    let versions = Versions { textures, sizes };
    for (index, rect) in rectangles.into_iter().enumerate() {
        let painter = ui.painter().with_clip_rect(rect);
        paint_image_backdrop(&painter, rect);
        let origin = rect.center() + state.pan - world * scale * 0.5;
        let which: &[usize] = if onion { &[0, 1] } else if index == 0 { &[0] } else { &[1] };
        let fade = if onion { Some(f32::from(state.opacity) / 100.0) } else { None };
        versions.draw(&painter, rect, origin, which, scale, fade);
        painter.rect_stroke(rect, CornerRadius::same(radius::SM), Stroke::new(1.0, c.white(0.1)), StrokeKind::Inside);
    }
}

/// The two versions' textures and pixel sizes, what every mode draws from.
struct Versions<'a> {
    textures: &'a [Texture; 2],
    sizes: &'a [Vec2; 2],
}

impl Versions<'_> {
    /// The versions' pictures in `which` (side indexes), over one canvas rect.
    fn draw(&self, painter: &egui::Painter, rect: egui::Rect, origin: egui::Pos2, which: &[usize], scale: f32, fade: Option<f32>) {
        for &side in which {
            match &self.textures[side] {
                Some(Ok(egui::load::TexturePoll::Ready { texture })) => {
                    let tint = fade.filter(|_| side == 1).map_or(Color32::WHITE, |opacity| Color32::WHITE.gamma_multiply(opacity));
                    painter.image(texture.id, egui::Rect::from_min_size(origin, self.sizes[side] * scale),
                        egui::Rect::from_min_max(pos2(0.0, 0.0), pos2(1.0, 1.0)), tint);
                }
                state => {
                    let message = match state {
                        None => tr!("diff-no-image"),
                        Some(Ok(_)) => tr!("diff-loading-image"),
                        Some(Err(_)) => tr!("diff-could-not-preview-this-image"),
                    };
                    painter.text(rect.center(), Align2::CENTER_CENTER, message, FontId::proportional(text::SMALL), p().fg3);
                }
            }
        }
    }
}

/// A swipe comparison: one canvas, "before" across it all, "after" only right of the
/// divider. The divider is a slider: drag anywhere on the canvas to move it, hold Shift
/// and drag to pan, or focus the canvas and use the arrow keys.
fn swipe(ui: &mut Ui, id: egui::Id, state: &mut CompareState, textures: &[Texture; 2], sizes: &[Vec2; 2]) {
    let c = p();
    let world = sizes[0].max(sizes[1]);
    let canvas = vec2(ui.available_width().max(1.0), canvas_height(ui, false));
    let (scale, pan_limit) = fit_and_pan(state, world, canvas, ui.pixels_per_point());
    let (rect, _) = ui.allocate_exact_size(canvas, Sense::hover());
    let response = ui.interact(rect, id.with("swipe"), Sense::click_and_drag() | Sense::FOCUSABLE);
    response.widget_info(|| egui::WidgetInfo::slider(true, f64::from(state.split), tr!("diff-swipe-position")));
    ui.ctx().accesskit_node_builder(response.id, |node| node.set_description(tr!("diff-swipe-how-to")));
    let pan = ui.input(|i| i.modifiers.shift);
    if response.dragged() {
        if pan {
            state.pan += response.drag_delta();
        } else {
            state.split = (state.split + response.drag_delta().x / canvas.x).clamp(0.0, 1.0);
        }
    }
    if response.has_focus() {
        let (left, right) = ui.input(|i| (i.key_pressed(Key::ArrowLeft), i.key_pressed(Key::ArrowRight)));
        if left || right {
            state.split = (state.split + if right { 0.05 } else { -0.05 }).clamp(0.0, 1.0);
        }
    }
    let response = response.on_hover_cursor(if pan { egui::CursorIcon::Grab } else { egui::CursorIcon::ResizeHorizontal });
    let response = response.tip(tr!("diff-swipe-how-to"));
    widgets::focus_ring(ui, &response, rect, CornerRadius::same(radius::SM));

    state.pan = state.pan.clamp(-pan_limit, pan_limit);
    let versions = Versions { textures, sizes };
    let painter = ui.painter().with_clip_rect(rect);
    paint_image_backdrop(&painter, rect);
    let origin = rect.center() + state.pan - world * scale * 0.5;
    versions.draw(&painter, rect, origin, &[0], scale, None);
    let divider = rect.left() + rect.width() * state.split;
    let after = painter.with_clip_rect(egui::Rect::from_min_max(pos2(divider, rect.top()), rect.max));
    versions.draw(&after, rect, origin, &[1], scale, None);
    // A thin accent line with a round handle, lit while taken hold of.
    let lit = response.hovered() || response.dragged();
    let handle = pos2(divider, rect.center().y);
    painter.line_segment([pos2(divider, rect.top()), pos2(divider, rect.bottom())], Stroke::new(2.0, ACCENT));
    painter.circle_filled(handle, HANDLE, if lit { ACCENT } else { c.app });
    if !lit {
        painter.circle_stroke(handle, HANDLE, Stroke::new(2.0, ACCENT));
    }
    let knob = 2.0 * (HANDLE - 4.0);
    icons::paint(ui, egui::Rect::from_center_size(handle, Vec2::splat(knob)), Icon::ArrowLeftRight, knob, if lit { c.white(1.0) } else { c.fg2 });
    // Which half is which, over the picture's top corners.
    corner_label(&painter, rect, Align2::LEFT_TOP, tr!("diff-before"));
    corner_label(&painter, rect, Align2::RIGHT_TOP, tr!("diff-after"));
}

/// A small label over a corner of the swipe canvas, on a chip of the app's own background
/// so it reads over any picture.
fn corner_label(painter: &egui::Painter, rect: egui::Rect, at: Align2, text: &str) {
    let c = p();
    let galley = painter.layout_no_wrap(text.to_owned(), FontId::proportional(text::SMALL), c.fg2);
    let chip = space::XS;
    let at = match at {
        Align2::LEFT_TOP => pos2(rect.left() + space::SM, rect.top() + space::SM),
        _ => pos2(rect.right() - space::SM - galley.size().x, rect.top() + space::SM),
    };
    let chip_rect = egui::Rect::from_min_size(at - vec2(chip, chip / 2.0), galley.size() + vec2(2.0 * chip, chip));
    painter.rect_filled(chip_rect, CornerRadius::same(radius::SM), c.app.gamma_multiply(0.8));
    painter.galley(at, galley, c.fg2);
}

/// The difference: both versions decoded off the UI thread and compared, shown as a
/// picture where unchanged pixels fade the "before" version and changed ones are painted
/// in the accent colour. While the newest comparison runs, the last one stays on show.
fn difference(ui: &mut Ui, state: &mut CompareState, app: &App, tab: u64, key: &str, images: &[Option<ImageSide>; 2], later: &mut Vec<Later>) {
    let (Some(old), Some(new)) = (&images[0], &images[1]) else { return };
    let max_texture_side = ui.input(|input| input.max_texture_side);
    let wanted = DifferenceKey { old: old.hash, new: new.hash, threshold: state.threshold, max_texture_side };
    let entry = app.diffs.get(&(tab, key.to_owned()));
    let computed = entry.and_then(|entry| entry.difference.as_ref());
    if !computed.is_some_and(|(key, _)| *key == wanted) && !app.image_comparison_running {
        let (tab, key) = (tab, key.to_owned());
        later.push(Box::new(move |app: &mut App| app.want_image_difference(tab, key, wanted)));
    }
    // While the newest comparison runs, the last one stays on show.
    let shown = computed.filter(|(key, _)| key.max_texture_side <= max_texture_side);
    let c = p();
    match shown {
        Some((shown_key, Ok(result))) => {
            let world = vec2(result.width() as f32, result.height() as f32);
            let canvas = vec2(ui.available_width().max(1.0), canvas_height(ui, false));
            let (scale, pan_limit) = fit_and_pan(state, world, canvas, ui.pixels_per_point());
            // Retain one uploaded mask for the window, rather than one in each file's view state.
            // Its key belongs to the displayed result, which may be for the previous threshold.
            let id = egui::Id::unique("gitcraft-image-difference-texture");
            let cached = ui.data_mut(|data| data.get_temp::<(DifferenceKey, egui::TextureHandle)>(id));
            let texture = match cached {
                Some((key, texture)) if key == *shown_key => texture,
                _ => {
                    let image = egui::ColorImage::from_rgba_unmultiplied([result.width() as usize, result.height() as usize], result.mask_rgba());
                    let texture = ui.ctx().load_texture("image-difference", image, egui::TextureOptions::LINEAR);
                    ui.data_mut(|data| data.insert_temp(id, (*shown_key, texture.clone())));
                    texture
                }
            };
            let (rect, response) = ui.allocate_exact_size(canvas, Sense::drag());
            if pan_limit != Vec2::ZERO {
                state.pan += response.drag_delta();
                response.on_hover_cursor(egui::CursorIcon::Grab).tip(tr!("diff-drag-to-pan"));
            }
            state.pan = state.pan.clamp(-pan_limit, pan_limit);
            let painter = ui.painter().with_clip_rect(rect);
            paint_image_backdrop(&painter, rect);
            let origin = rect.center() + state.pan - world * scale * 0.5;
            painter.image(texture.id(), egui::Rect::from_min_size(origin, world * scale),
                egui::Rect::from_min_max(pos2(0.0, 0.0), pos2(1.0, 1.0)), Color32::WHITE);
            painter.rect_stroke(rect, CornerRadius::same(radius::SM), Stroke::new(1.0, c.white(0.1)), StrokeKind::Inside);
            difference_notes(ui, result);
        }
        Some((_, Err(error))) => {
            widgets::note(ui, &tr!("diff-could-not-compare-images", error = error));
        }
        None => {
            widgets::loading(ui, tr!("diff-comparing-images"));
        }
    }
}

/// What the difference says under its picture: how much changed, and what that count
/// covers.
fn difference_notes(ui: &mut Ui, result: &super::image_compare::Difference) {
    if result.changed() == 0 {
        widgets::note(ui, tr!("diff-images-identical"));
    } else {
        let percent = format!("{:.1}", result.changed() as f64 * 100.0 / result.total().max(1) as f64);
        widgets::note(ui, &tr!("diff-image-pixels-changed", count = result.changed(), percent = percent));
    }
    if result.size_mismatch() {
        widgets::note(ui, tr!("diff-image-different-sizes"));
    }
    if result.downscaled() {
        widgets::note(ui, tr!("diff-image-compared-reduced"));
    }
}

/// Decodes both versions and measures their difference, off the UI thread. Both SVG sides
/// render at one shared size, the larger of the two intrinsic sizes, so equal scenes
/// compare equal whatever size each file declares.
pub(crate) fn compare(old: &[u8], new: &[u8], kind: ImageKind, wanted: DifferenceKey) -> Result<super::image_compare::Difference, String> {
    let (old, new) = match kind {
        ImageKind::Raster => {
            let old = super::image_compare::decode(old, ImageKind::Raster, None)?;
            let new = super::image_compare::decode(new, ImageKind::Raster, None)?;
            (old, new)
        }
        ImageKind::Vector => {
            let shared = match (super::image_compare::svg_size(old), super::image_compare::svg_size(new)) {
                (Some((old_width, old_height)), Some((new_width, new_height))) => Some((old_width.max(new_width), old_height.max(new_height))),
                _ => None,
            };
            let old = super::image_compare::decode(old, ImageKind::Vector, shared)?;
            let new = super::image_compare::decode(new, ImageKind::Vector, shared)?;
            (old, new)
        }
    };
    super::image_compare::difference(&old, &new, wanted.threshold, highlight(), wanted.max_texture_side)
}

/// The colour changed pixels are painted in: the theme's accent, at full strength, so it
/// reads over the faded picture in the dark and light themes alike.
fn highlight() -> [u8; 4] {
    let [red, green, blue, _] = ACCENT.to_array();
    [red, green, blue, 255]
}

/// A checkerboard behind transparent images, one shade either side of the canvas.
pub(super) fn paint_image_backdrop(painter: &egui::Painter, rect: egui::Rect) {
    let cell = 16.0;
    let c = p();
    let (a, b) = (c.app.lerp_to_gamma(c.white(1.0), 0.06), c.app.lerp_to_gamma(c.white(1.0), 0.02));
    painter.rect_filled(rect, CornerRadius::ZERO, b);
    for row in 0..(rect.height() / cell).ceil() as usize {
        for col in (row % 2..(rect.width() / cell).ceil() as usize).step_by(2) {
            let at = pos2(rect.left() + col as f32 * cell, rect.top() + row as f32 * cell);
            painter.rect_filled(egui::Rect::from_min_size(at, Vec2::splat(cell)), CornerRadius::ZERO, a);
        }
    }
}
