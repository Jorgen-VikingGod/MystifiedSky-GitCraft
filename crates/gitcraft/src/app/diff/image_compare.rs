//! Decoding the two sides of a picture change to pixels and measuring their difference,
//! with no UI of its own: the Image view runs this off the UI thread.

use gitcraft_core::files::ImageKind;
use resvg::tiny_skia;

/// A decoded picture: straight (not premultiplied) RGBA, 4 bytes per pixel, top row first.
pub(crate) struct Pixels {
    width: u32,
    height: u32,
    rgba: Vec<u8>,
    /// The picture was scaled down to stay within [`MAX_PIXELS`], so the comparison sees
    /// fewer pixels than the file holds.
    downscaled: bool,
}

// The Pixels getters below are for the comparison's own tests; the view works on
// [`Difference`].
#[cfg_attr(not(test), allow(dead_code))]
impl Pixels {
    /// The slice of [`Self::rgba`] holding row `y`, or `None` below the picture.
    fn row(&self, y: u32) -> Option<&[u8]> {
        let stride = self.width as usize * 4;
        self.rgba.get(y as usize * stride..(y as usize + 1) * stride)
    }

    /// Width in pixels.
    pub(crate) fn width(&self) -> u32 {
        self.width
    }

    /// Height in pixels.
    pub(crate) fn height(&self) -> u32 {
        self.height
    }

    /// Straight RGBA bytes, `4 * width * height` of them, top row first.
    pub(crate) fn rgba(&self) -> &[u8] {
        &self.rgba
    }

    /// Whether the decode was scaled down to stay within [`MAX_PIXELS`].
    pub(crate) fn downscaled(&self) -> bool {
        self.downscaled
    }
}

/// The pixel budget for each decoded side and the comparison canvas (64 MiB of RGBA).
const MAX_PIXELS: u64 = 16 * 1024 * 1024;

fn canvas_fits(width: u32, height: u32, max_side: usize, max_pixels: u64) -> bool {
    width as usize <= max_side && height as usize <= max_side
        && u64::from(width) * u64::from(height) <= max_pixels
}

/// Decodes picture bytes to pixels, for a change whose kind [`ImageKind`] describes.
/// `svg_size` renders an SVG side at an exact size, so both sides of a comparison can share
/// one; rasters ignore it and use the size their bytes hold. Raster GIFs decode their first
/// frame. The error text describes the failure for the UI.
pub(crate) fn decode(bytes: &[u8], kind: ImageKind, svg_size: Option<(u32, u32)>) -> Result<Pixels, String> {
    decode_capped(bytes, kind, svg_size, MAX_PIXELS)
}

/// [`decode`] with the decode cap as an argument, so tests can exercise the downscale on
/// small pictures.
fn decode_capped(bytes: &[u8], kind: ImageKind, svg_size: Option<(u32, u32)>, max_pixels: u64) -> Result<Pixels, String> {
    match kind {
        ImageKind::Raster => decode_raster(bytes, max_pixels),
        ImageKind::Vector => decode_svg(bytes, svg_size, max_pixels),
    }
}

fn decode_raster(bytes: &[u8], max_pixels: u64) -> Result<Pixels, String> {
    let decoded = image::load_from_memory(bytes).map_err(|error| error.to_string())?;
    let (width, height) = (decoded.width(), decoded.height());
    let downscaled = u64::from(width) * u64::from(height) > max_pixels;
    let decoded = if downscaled {
        let (scaled_width, scaled_height) = scaled_within(width, height, max_pixels);
        decoded.thumbnail(scaled_width, scaled_height)
    } else {
        decoded
    };
    Ok(Pixels { width: decoded.width(), height: decoded.height(), rgba: decoded.into_rgba8().into_raw(), downscaled })
}

fn decode_svg(bytes: &[u8], size: Option<(u32, u32)>, max_pixels: u64) -> Result<Pixels, String> {
    let tree = resvg::usvg::Tree::from_data(bytes, &resvg::usvg::Options::default())
        .map_err(|error| error.to_string())?;
    let intrinsic = tree.size();
    let (width, height) = size.map(|(width, height)| (width.max(1), height.max(1)))
        .unwrap_or_else(|| (intrinsic.width().max(1.0) as u32, intrinsic.height().max(1.0) as u32));
    // A shared comparison size can be huge too: scale it down just like a raster side.
    let downscaled = u64::from(width) * u64::from(height) > max_pixels;
    let (width, height) = if downscaled { scaled_within(width, height, max_pixels) } else { (width, height) };
    let mut pixmap = tiny_skia_pixmap(width, height)?;
    resvg::render(&tree, tiny_skia::Transform::from_scale(
        width as f32 / intrinsic.width(),
        height as f32 / intrinsic.height(),
    ), &mut pixmap.as_mut());
    // tiny-skia stores premultiplied alpha; comparisons and egui pictures want straight alpha.
    let rgba = pixmap.pixels().iter().flat_map(|pixel| {
        let pixel = pixel.demultiply();
        [pixel.red(), pixel.green(), pixel.blue(), pixel.alpha()]
    }).collect();
    Ok(Pixels { width, height, rgba, downscaled })
}

/// A cleared RGBA pixmap, or an explanation when the size is too large for one.
fn tiny_skia_pixmap(width: u32, height: u32) -> Result<tiny_skia::Pixmap, String> {
    tiny_skia::Pixmap::new(width, height)
        .ok_or_else(|| tr!("diff-image-too-large", width = width, height = height))
}

/// The pixel size an SVG scene declares, rounded up: its `width` and `height`, or the
/// proportions of its `viewBox`. `None` when the bytes are not an SVG scene.
pub(crate) fn svg_size(bytes: &[u8]) -> Option<(u32, u32)> {
    let tree = resvg::usvg::Tree::from_data(bytes, &resvg::usvg::Options::default()).ok()?;
    let size = tree.size();
    Some((size.width().ceil().max(1.0) as u32, size.height().ceil().max(1.0) as u32))
}

/// The largest width × height within `max_pixels` that keeps the aspect of the given size.
fn scaled_within(width: u32, height: u32, max_pixels: u64) -> (u32, u32) {
    let (width, height) = (f64::from(width.max(1)), f64::from(height.max(1)));
    // The shorter side still occupies one pixel after rounding.
    let scale = (max_pixels as f64 / (width * height)).sqrt().min(max_pixels as f64 / width.max(height));
    ((width * scale).floor().max(1.0) as u32, (height * scale).floor().max(1.0) as u32)
}

/// The result of [`difference`]: the two sides aligned at the top-left over their union
/// canvas, how many of its pixels changed, and a picture of the change for the UI.
pub(crate) struct Difference {
    width: u32,
    height: u32,
    /// Pixels that changed, out of [`Self::total`].
    changed: u64,
    /// The pixels that were compared: the union canvas' area.
    total: u64,
    /// The change as a picture, straight RGBA, `4 * width * height` bytes: unchanged pixels
    /// show the "before" side faded over transparency (see [`FADE_ALPHA`]), changed pixels
    /// are painted in the highlight colour the UI passes.
    mask_rgba: Vec<u8>,
    /// The sides have different sizes, so they only align at their top-left corner.
    size_mismatch: bool,
    /// A side was scaled down to stay within the decode cap (see [`Pixels::downscaled`]).
    downscaled: bool,
}

impl Difference {
    /// Width of the union canvas in pixels.
    pub(crate) fn width(&self) -> u32 {
        self.width
    }

    /// Height of the union canvas in pixels.
    pub(crate) fn height(&self) -> u32 {
        self.height
    }

    /// How many pixels changed, out of [`Self::total`].
    pub(crate) fn changed(&self) -> u64 {
        self.changed
    }

    /// How many pixels were compared: the union canvas' area.
    pub(crate) fn total(&self) -> u64 {
        self.total
    }

    /// The change picture, straight RGBA, `4 * width * height` bytes, top row first.
    pub(crate) fn mask_rgba(&self) -> &[u8] {
        &self.mask_rgba
    }

    /// Whether the sides have different sizes, so they only align at their top-left corner.
    pub(crate) fn size_mismatch(&self) -> bool {
        self.size_mismatch
    }

    /// Whether a side was scaled down to stay within the decode cap.
    pub(crate) fn downscaled(&self) -> bool {
        self.downscaled
    }
}

/// How much of the "before" picture stays visible in the mask's unchanged pixels: its luma at
/// 30 % opacity. The mask must not hide the highlight colour, so it sits over transparency.
const FADE_OPACITY: f32 = 0.3;
/// [`FADE_OPACITY`] over the full alpha range, rounded (0.3 × 255 = 76.5 → 77).
const FADE_ALPHA: u8 = (255.0 * FADE_OPACITY).round() as u8;

/// A pixel of the "before" picture, faded over transparency: its luma at [`FADE_OPACITY`],
/// Rec. 709 (0.2126 R + 0.7152 G + 0.0722 B), rounded. Its alpha is ignored.
fn faded(pixel: &[u8; 4]) -> [u8; 4] {
    let luma = (0.2126 * f32::from(pixel[0]) + 0.7152 * f32::from(pixel[1]) + 0.0722 * f32::from(pixel[2])).round() as u8;
    [luma, luma, luma, FADE_ALPHA]
}

/// Compares two versions of one picture, aligned at their top-left over the union of both
/// sizes. A pixel counts as changed when it lies outside either picture (only possible when
/// the sizes differ) or when any of its RGBA bytes differs by more than `threshold`, alpha
/// included. `highlight` is the RGBA the mask paints changed pixels with; the UI passes its
/// theme colour. Single-threaded on purpose: the Image view calls this off the UI thread.
pub(crate) fn difference(before: &Pixels, after: &Pixels, threshold: u8, highlight: [u8; 4], max_side: usize) -> Result<Difference, String> {
    let width = before.width.max(after.width);
    let height = before.height.max(after.height);
    if !canvas_fits(width, height, max_side, MAX_PIXELS) {
        return Err(tr!("diff-image-too-large", width = width, height = height));
    }
    let size_mismatch = before.width != after.width || before.height != after.height;
    let mut changed: u64 = 0;
    let mut mask = vec![0u8; width as usize * height as usize * 4];
    let mask_pixels = mask.as_chunks_mut::<4>().0;
    for (y, out_row) in mask_pixels.chunks_exact_mut(width as usize).enumerate() {
        let mut before_row = before.row(y as u32).unwrap_or(&[]).as_chunks::<4>().0.iter();
        let mut after_row = after.row(y as u32).unwrap_or(&[]).as_chunks::<4>().0.iter();
        for out in out_row {
            // A row shorter than the canvas runs out first: those pixels lie outside
            // that picture, which only happens when the sizes differ.
            let (pixel, is_changed) = match (before_row.next(), after_row.next()) {
                (Some(before), Some(after)) if !before.iter().zip(after.iter()).any(|(b, a)| b.abs_diff(*a) > threshold) => (faded(before), false),
                _ => (highlight, true),
            };
            if is_changed { changed += 1; }
            *out = pixel;
        }
    }
    Ok(Difference {
        width,
        height,
        changed,
        total: u64::from(width) * u64::from(height),
        mask_rgba: mask,
        size_mismatch,
        downscaled: before.downscaled || after.downscaled,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A width × height RGBA PNG holding the given pixels, row by row, as a picture file
    /// would arrive.
    fn png(width: u32, height: u32, pixels: &[[u8; 4]]) -> Vec<u8> {
        assert_eq!(pixels.len(), (width * height) as usize);
        let buffer = image::ImageBuffer::from_raw(width, height, pixels.concat()).unwrap();
        let mut bytes = Vec::new();
        image::DynamicImage::ImageRgba8(buffer)
            .write_to(&mut std::io::Cursor::new(&mut bytes), image::ImageFormat::Png).unwrap();
        bytes
    }

    /// Decodes a raster test picture with the normal cap.
    fn raster(width: u32, height: u32, pixels: &[[u8; 4]]) -> Pixels {
        decode(&png(width, height, pixels), ImageKind::Raster, None).unwrap()
    }

    const A: [u8; 4] = [10, 20, 30, 255];
    const B: [u8; 4] = [200, 20, 30, 255];
    const HIGHLIGHT: [u8; 4] = [255, 90, 0, 255];

    #[test]
    fn the_union_must_fit_both_the_pixel_budget_and_texture_limit() {
        assert!(canvas_fits(4, 2, 4, 8));
        assert!(canvas_fits(2, 4, 4, 8));
        assert!(!canvas_fits(4, 4, 4, 8));
        let before = raster(4, 2, &[A; 8]);
        let after = raster(2, 4, &[A; 8]);
        assert!(difference(&before, &after, 0, HIGHLIGHT, 3).is_err());
        assert_eq!(difference(&before, &after, 0, HIGHLIGHT, 4).unwrap().total(), 16);
        assert_eq!(scaled_within(1_000, 1, 100), (100, 1));
    }

    #[test]
    fn identical_pictures_change_nothing() {
        let before = raster(2, 2, &[A, A, A, A]);
        let after = raster(2, 2, &[A, A, A, A]);
        let difference = difference(&before, &after, 0, HIGHLIGHT, usize::MAX).unwrap();
        assert_eq!(difference.changed(), 0);
        assert_eq!(difference.total(), 4);
        assert!(!difference.size_mismatch());
        assert!(!difference.downscaled());
        // Every mask pixel is the faded "before": luma of A at 30 % opacity.
        // 0.2126·10 + 0.7152·20 + 0.0722·30 = 18.596, rounded to 19.
        assert_eq!(difference.mask_rgba(), [19, 19, 19, 77].repeat(4).as_slice());
    }

    #[test]
    fn one_changed_pixel_is_counted_and_highlighted() {
        let before = raster(2, 2, &[A, A, A, A]);
        let after = raster(2, 2, &[A, B, A, A]);
        let difference = difference(&before, &after, 0, HIGHLIGHT, usize::MAX).unwrap();
        assert_eq!(difference.changed(), 1);
        // The changed pixel is painted in the highlight colour, the others stay faded.
        assert_eq!(&difference.mask_rgba()[0..8], [19, 19, 19, 77, 255, 90, 0, 255].as_slice());
    }

    #[test]
    fn threshold_suppresses_small_changes() {
        let quiet = [A[0] + 5, A[1], A[2], A[3]];
        let before = raster(1, 1, &[A]);
        // A difference of exactly 5 is not more than a threshold of 5.
        let after = raster(1, 1, &[quiet]);
        assert_eq!(difference(&before, &after, 5, HIGHLIGHT, usize::MAX).unwrap().changed(), 0);
        assert_eq!(difference(&before, &after, 4, HIGHLIGHT, usize::MAX).unwrap().changed(), 1);
    }

    #[test]
    fn sizes_outside_the_overlap_count_as_changed() {
        let before = raster(2, 2, &[A, A, A, A]);
        let after = raster(3, 3, &[A, A, A, A, A, A, A, A, A]);
        let difference = difference(&before, &after, 0, HIGHLIGHT, usize::MAX).unwrap();
        assert!(difference.size_mismatch());
        assert_eq!((difference.width(), difference.height()), (3, 3));
        assert_eq!(difference.total(), 9);
        // The 5 pixels of the union canvas outside the 2 × 2 overlap are all changed.
        assert_eq!(difference.changed(), 5);
        // Rows on the union canvas, left to right: the 2 × 2 overlap is identical and
        // faded, the rest lies outside the "before" picture and is highlighted.
        let faded = [19u8, 19, 19, 77];
        let mut expected = Vec::new();
        for pixel in [faded, faded, HIGHLIGHT, faded, faded, HIGHLIGHT, HIGHLIGHT, HIGHLIGHT, HIGHLIGHT] {
            expected.extend(pixel);
        }
        assert_eq!(difference.mask_rgba(), expected.as_slice());
    }

    #[test]
    fn transparency_differences_count() {
        let before = raster(1, 1, &[[255, 255, 255, 0]]);
        let after = raster(1, 1, &[[255, 255, 255, 255]]);
        assert_eq!(difference(&before, &after, 0, HIGHLIGHT, usize::MAX).unwrap().changed(), 1);
        // Under a threshold that alpha (255) crosses but the colours do not.
        assert_eq!(difference(&before, &after, 128, HIGHLIGHT, usize::MAX).unwrap().changed(), 1);
    }

    #[test]
    fn svg_decodes_at_its_intrinsic_or_a_given_size() {
        let svg = br##"<svg xmlns="http://www.w3.org/2000/svg" width="10" height="4"><rect width="10" height="4" fill="#ff0000"/></svg>"##;
        let intrinsic = decode(svg, ImageKind::Vector, None).unwrap();
        assert_eq!((intrinsic.width(), intrinsic.height()), (10, 4));
        assert!(!intrinsic.downscaled());
        // Given a size, both sides of a comparison can share it.
        let shared = decode(svg, ImageKind::Vector, Some((23, 7))).unwrap();
        assert_eq!((shared.width(), shared.height()), (23, 7));
        // The red rect fills every pixel; downscaled is not set below the cap.
        assert!(shared.rgba().as_chunks::<4>().0.iter().all(|p| *p == [255, 0, 0, 255]));
        assert_eq!(shared.rgba().len(), 23 * 7 * 4);
    }

    #[test]
    fn corrupt_files_report_an_error() {
        assert!(decode(b"not a picture at all", ImageKind::Raster, None).is_err());
        assert!(decode(b"<svg><rect", ImageKind::Vector, None).is_err());
    }

    #[test]
    fn the_decode_cap_scales_sides_down() {
        let pixels: Vec<[u8; 4]> = [[A; 40]; 40].concat();
        // A 40 × 40 picture at a cap of 100 pixels is scaled down to 10 × 10, keeping its shape.
        let capped = decode_capped(&png(40, 40, &pixels), ImageKind::Raster, None, 100).unwrap();
        assert!(capped.downscaled());
        assert_eq!((capped.width(), capped.height()), (10, 10));
        // At its own size nothing is scaled.
        let uncapped = decode_capped(&png(40, 40, &pixels), ImageKind::Raster, None, 1600).unwrap();
        assert!(!uncapped.downscaled());
        assert_eq!((uncapped.width(), uncapped.height()), (40, 40));
        // SVGs scale the same way, and the comparison reports the cap either way.
        let svg = br##"<svg xmlns="http://www.w3.org/2000/svg" width="40" height="40"><rect width="40" height="40" fill="#ff0000"/></svg>"##;
        let capped_svg = decode_capped(svg, ImageKind::Vector, None, 100).unwrap();
        assert!(capped_svg.downscaled());
        assert_eq!((capped_svg.width(), capped_svg.height()), (10, 10));
        let difference = difference(&capped, &capped, 0, HIGHLIGHT, usize::MAX).unwrap();
        assert_eq!(difference.changed(), 0);
        assert!(difference.downscaled());
    }
}
