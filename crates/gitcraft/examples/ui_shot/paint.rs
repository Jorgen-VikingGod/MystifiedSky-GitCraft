//! Small CPU painter for egui's premultiplied textured triangles. No display,
//! graphics adapter or native window is created by the example.
use super::{HEIGHT, WIDTH};
use egui::{
    ColorImage, Pos2, Rect, TextureId,
    epaint::{ImageData, Primitive, Vertex},
    pos2,
};
use std::{collections::HashMap, path::Path, sync::Arc};

#[derive(Default)]
pub struct Painter(HashMap<TextureId, Arc<ColorImage>>);

impl Painter {
    pub fn update(
        &mut self,
        ctx: &egui::Context,
        mut output: egui::FullOutput,
        path: Option<&Path>,
    ) -> Result<(), String> {
        let mut delta = std::mem::take(&mut output.textures_delta);
        for (id, changes) in delta.set.drain() {
            for change in changes {
                let ImageData::Color(image) = change.image;
                if let Some([x, y]) = change.pos {
                    let texture = Arc::make_mut(self.0.get_mut(&id).ok_or("Missing base texture")?);
                    let width = texture.size[0];
                    for (row, data) in image.pixels.chunks_exact(image.size[0]).enumerate() {
                        let start = (y + row) * width + x;
                        texture.pixels[start..start + data.len()].copy_from_slice(data);
                    }
                } else {
                    self.0.insert(id, image);
                }
            }
        }
        if let Some(path) = path {
            let mut pixels = vec![[0u8; 3]; (WIDTH * HEIGHT) as usize];
            let scale = output.pixels_per_point;
            for p in ctx.tessellate(output.shapes, scale) {
                let Primitive::Mesh(mesh) = p.primitive else {
                    return Err("Custom GPU callbacks are unsupported".into());
                };
                let texture = self.0.get(&mesh.texture_id).ok_or("Unknown texture")?;
                for ids in mesh.indices.as_chunks::<3>().0 {
                    let vs = [ids[0], ids[1], ids[2]].map(|id| mesh.vertices[id as usize]);
                    triangle(&mut pixels, texture, p.clip_rect, vs, scale);
                }
            }
            use image::ImageEncoder;
            let file =
                std::fs::File::create_new(path).map_err(|e| format!("{}: {e}", path.display()))?;
            image::codecs::png::PngEncoder::new(file)
                .write_image(
                    pixels.as_flattened(),
                    WIDTH,
                    HEIGHT,
                    image::ExtendedColorType::Rgb8,
                )
                .map_err(|e| e.to_string())?;
        }
        for id in delta.free.drain() {
            self.0.remove(&id);
        }
        Ok(())
    }
}

fn edge(a: Pos2, b: Pos2, p: Pos2) -> f32 {
    (b.x - a.x) * (p.y - a.y) - (b.y - a.y) * (p.x - a.x)
}

fn triangle(dst: &mut [[u8; 3]], texture: &ColorImage, clip: Rect, mut v: [Vertex; 3], scale: f32) {
    if edge(v[0].pos, v[1].pos, v[2].pos) < 0.0 {
        v.swap(1, 2);
    }
    let [a, b, c] = v.map(|v| v.pos);
    let area = edge(a, b, c);
    if area <= 0.0 {
        return;
    }
    let min = a.min(b).min(c).max(clip.min);
    let max = a.max(b).max(c).min(clip.max);
    let bound = |f: f32| (f * scale - 0.5).ceil() as usize;
    let inclusive = [(b, c), (c, a), (a, b)].map(|(p, q)| p.y > q.y || (p.y == q.y && p.x < q.x));
    for y in bound(min.y)..bound(max.y).min(HEIGHT as usize) {
        for x in bound(min.x)..bound(max.x).min(WIDTH as usize) {
            let p = pos2((x as f32 + 0.5) / scale, (y as f32 + 0.5) / scale);
            let edges = [edge(b, c, p), edge(c, a, p), edge(a, b, p)];
            if (0..3).any(|i| edges[i] < 0.0 || (edges[i] == 0.0 && !inclusive[i])) {
                continue;
            }
            let mix = |values: [f32; 3]| {
                (values[0] * edges[0] + values[1] * edges[1] + values[2] * edges[2]) / area
            };
            let [w, h] = texture.size;
            let u = (mix(v.map(|v| v.uv.x)) * w as f32) as usize;
            let t = (mix(v.map(|v| v.uv.y)) * h as f32) as usize;
            let texel = texture.pixels[t.min(h - 1) * w + u.min(w - 1)];
            let color = |channel: usize| {
                mix(v.map(|v| v.color[channel] as f32)) * texel[channel] as f32 / 255.0
            };
            let retain = 1.0 - color(3) / 255.0;
            let pixel = &mut dst[y * WIDTH as usize + x];
            for (k, out) in pixel.iter_mut().enumerate() {
                *out = (color(k) + *out as f32 * retain).round() as u8;
            }
        }
    }
}

#[test]
fn shared_edges_paint_each_pixel_exactly_once() {
    use egui::Color32;
    let texture = ColorImage::filled([1, 1], Color32::WHITE);
    let clip = Rect::from_min_max(Pos2::ZERO, pos2(6.0, 6.0));
    let mut pixels = vec![[0u8; 3]; WIDTH as usize * 6];
    // Additive red makes both gaps and double coverage visible.
    let vertex = |pos| Vertex {
        pos,
        uv: Pos2::ZERO,
        color: Color32::from_rgb_additive(80, 0, 0),
    };
    for y in [0.5, 3.5] {
        for x in [0.5, 3.5] {
            let a = pos2(x, y);
            let b = pos2(x + 3.0, y);
            let c = pos2(x + 3.0, y + 3.0);
            let d = pos2(x, y + 3.0);
            for tri in [[a, b, c], [a, d, c]] {
                triangle(&mut pixels, &texture, clip, tri.map(vertex), 1.0);
            }
        }
    }
    for row in pixels.chunks_exact(WIDTH as usize) {
        assert_eq!(&row[..6], &[[80, 0, 0]; 6]);
    }
}
