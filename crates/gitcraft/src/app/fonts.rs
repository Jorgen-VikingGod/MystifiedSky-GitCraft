//! The interface font, Open Sans (SIL Open Font License 1.1, see `assets/fonts/LICENSE-OpenSans`),
//! in its regular, semibold and bold weights. DejaVu Sans fills in the symbols and scripts Open
//! Sans lacks (arrows, check marks, other alphabets in file names), and DejaVu Sans Mono draws
//! code (see `assets/fonts/LICENSE-DejaVu`). The system's colour emoji face draws emoji where it
//! has them; the bundled monochrome faces cover the rest.

use egui::epaint::text::{FontInsert, FontPriority, InsertFontFamily};
use egui::{Context, FontData, FontDefinitions, FontFamily, FontId};
use std::sync::{Arc, OnceLock};
use unicode_properties::emoji::{EmojiStatus, UnicodeEmoji};
use unicode_segmentation::UnicodeSegmentation;

const SEMIBOLD: &str = "semibold";
const BOLD: &str = "bold";
const EMOJI_FACES: [&str; 2] = ["NotoEmoji-Regular", "emoji-icon-font"];
/// The colour emoji face found on the system, drawn for emoji clusters.
const COLOR_EMOJI: &str = "GitCraft Color Emoji";
const EMOJI_FAMILY: &str = "editor-emoji";
const MONO_BYTES: &[u8] = include_bytes!("../../assets/fonts/DejaVuSansMono.ttf");

/// Install the interface fonts. `interface_language` is the language setting; with the system's
/// languages, it decides which regional CJK face draws Han characters first.
pub fn install(ctx: &egui::Context, interface_language: &str) {
    let mut fonts = FontDefinitions::default();
    let fallbacks = fonts
        .families
        .get(&FontFamily::Proportional)
        .cloned()
        .unwrap_or_default();
    for (name, bytes) in [
        (
            "OpenSans-Regular",
            &include_bytes!("../../assets/fonts/OpenSans-Regular.ttf")[..],
        ),
        (
            "OpenSans-SemiBold",
            &include_bytes!("../../assets/fonts/OpenSans-SemiBold.ttf")[..],
        ),
        (
            "OpenSans-Bold",
            &include_bytes!("../../assets/fonts/OpenSans-Bold.ttf")[..],
        ),
        (
            "DejaVuSans",
            &include_bytes!("../../assets/fonts/DejaVuSans.ttf")[..],
        ),
        ("DejaVuSansMono", MONO_BYTES),
    ] {
        fonts
            .font_data
            .insert(name.to_owned(), Arc::new(FontData::from_static(bytes)));
    }
    let proportional = fonts.families.entry(FontFamily::Proportional).or_default();
    proportional.insert(0, "OpenSans-Regular".to_owned());
    proportional.insert(1, "DejaVuSans".to_owned());
    let mono = fonts.families.entry(FontFamily::Monospace).or_default();
    mono.insert(0, "DejaVuSansMono".to_owned());
    mono.push("DejaVuSans".to_owned());
    for (family, font) in [(SEMIBOLD, "OpenSans-SemiBold"), (BOLD, "OpenSans-Bold")] {
        let mut list = vec![font.to_owned(), "DejaVuSans".to_owned()];
        list.extend(fallbacks.iter().cloned());
        fonts.families.insert(FontFamily::Name(family.into()), list);
    }
    fonts.families.insert(
        FontFamily::Name(EMOJI_FAMILY.into()),
        EMOJI_FACES.into_iter().map(str::to_owned).collect(),
    );
    let families: Vec<_> = fonts.families.keys().cloned().collect();
    ctx.set_fonts(fonts);
    #[cfg(windows)]
    load_windows_emoji(ctx, families.clone());
    #[cfg(not(windows))]
    load_system_emoji(ctx);
    let first = preferred_han(interface_language, super::system_language::preferred());
    // Wait for the system fonts when the interface itself needs them. Otherwise load
    // them in the background for repository text and the language picker.
    let now = Han::of(interface_language).is_some() || matches!(interface_language, "hi" | "th");
    load_script_fallbacks(ctx, families, first, now);
}

/// The regional form of Han characters a language is written with. Chinese, Japanese and Korean
/// share most Han code points but draw many differently (直, 骨, 角), so the face for the
/// reader's own form should come before the others: each face then fills in only what it lacks.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(crate) enum Han {
    Japanese,
    Simplified,
    Traditional,
    Korean,
}

impl Han {
    /// The order without a preference.
    const ALL: [Han; 4] = [Han::Japanese, Han::Simplified, Han::Traditional, Han::Korean];

    /// The form for a BCP 47 or POSIX tag: `ja`, `ko`, `zh-Hans`, `zh_CN.UTF-8`, `zh-Hant-TW`.
    /// Chinese without a script follows its region: Taiwan, Hong Kong and Macao write Traditional
    /// characters, other regions Simplified. Cantonese is Traditional unless it says Hans.
    pub(crate) fn of(tag: &str) -> Option<Han> {
        let tag = tag.split(['.', '@']).next()?.replace('_', "-").to_ascii_lowercase();
        let mut subtags = tag.split('-');
        let language = subtags.next()?;
        let rest: Vec<&str> = subtags.collect();
        let has = |subtag: &str| rest.contains(&subtag);
        match language {
            "ja" => Some(Han::Japanese),
            "ko" => Some(Han::Korean),
            "zh" | "yue" if has("hans") => Some(Han::Simplified),
            "zh" | "yue" if has("hant") || has("tw") || has("hk") || has("mo") => Some(Han::Traditional),
            "zh" => Some(Han::Simplified),
            "yue" => Some(Han::Traditional),
            _ => None,
        }
    }

    /// System faces with this form, best first: Noto CJK (Linux), Windows, macOS, then older ones.
    fn faces(self) -> [&'static str; 4] {
        match self {
            Han::Japanese => ["Noto Sans CJK JP", "Yu Gothic", "Hiragino Sans", "Meiryo"],
            Han::Simplified => ["Noto Sans CJK SC", "Microsoft YaHei", "PingFang SC", "SimHei"],
            Han::Traditional => ["Noto Sans CJK TC", "Microsoft JhengHei", "PingFang TC", "Heiti TC"],
            Han::Korean => ["Noto Sans CJK KR", "Malgun Gothic", "Apple SD Gothic Neo", "NanumGothic"],
        }
    }
}

/// The form to draw first: the interface language's, else the first CJK language among the
/// system's, so Chinese file names and commit messages look right with an English interface.
pub(crate) fn preferred_han(interface_language: &str, system: &[String]) -> Option<Han> {
    Han::of(interface_language).or_else(|| system.iter().find_map(|tag| Han::of(tag)))
}

/// The forms in fallback order, `first` ahead of the usual order.
fn cjk_order(first: Option<Han>) -> Vec<Han> {
    first.into_iter().chain(Han::ALL.into_iter().filter(|han| Some(*han) != first)).collect()
}

fn load_script_fallbacks(ctx: &Context, families: Vec<FontFamily>, first: Option<Han>, now: bool) {
    static FACES: OnceLock<Vec<(Option<Han>, &str, FontData)>> = OnceLock::new();
    let ctx = ctx.clone();
    let load = move || {
        let found = FACES.get_or_init(|| {
            let db = system_fonts();
            let other_scripts = [
                (None, ["Noto Sans Devanagari", "Nirmala UI", "Kohinoor Devanagari", "Mangal"]),
                (None, ["Noto Sans Thai", "Leelawadee UI", "Thonburi", "Tahoma"]),
            ];
            Han::ALL.into_iter()
                .map(|han| (Some(han), han.faces()))
                .chain(other_scripts)
                .filter_map(|(han, names)| names.into_iter().find_map(|name| regular_face(db, name).map(|font| (han, name, font))))
                .collect()
        });
        // Faces added at the lowest priority are tried in the order they are added.
        let faces = cjk_order(first).into_iter()
            .filter_map(|han| found.iter().find(|(face, ..)| *face == Some(han)))
            .chain(found.iter().filter(|(face, ..)| face.is_none()));
        for (_, name, data) in faces {
            let target = families.iter().filter(|family| match family {
                FontFamily::Name(name) => matches!(name.as_ref(), SEMIBOLD | BOLD),
                _ => true,
            }).cloned().map(|family| InsertFontFamily { family, priority: FontPriority::Lowest }).collect();
            ctx.add_font(FontInsert::new(name, data.clone(), target));
        }
        if !found.is_empty() {
            ctx.request_repaint();
        }
    };
    if now {
        load();
    } else {
        std::thread::spawn(load);
    }
}

#[cfg(windows)]
fn windows_emoji_face() -> Option<FontData> {
    static WINDOWS_FACE: OnceLock<Option<FontData>> = OnceLock::new();
    WINDOWS_FACE
        .get_or_init(|| {
            let root = std::env::var_os("SystemRoot")?;
            let path = std::path::PathBuf::from(root)
                .join("Fonts")
                .join("seguiemj.ttf");
            let bytes = std::fs::read(path).ok()?;
            Some(FontData::from_blob(Arc::new(bytes), 0))
        })
        .clone()
}

#[cfg(windows)]
fn load_windows_emoji(ctx: &Context, families: Vec<FontFamily>) {
    // The system font stays on the machine. Use the bundled faces if it is unavailable.
    let ctx = ctx.clone();
    std::thread::spawn(move || {
        let Some(data) = windows_emoji_face() else {
            return;
        };
        ctx.add_font(FontInsert::new(
            COLOR_EMOJI,
            data,
            families
                .into_iter()
                .map(|family| {
                    let priority = if family == FontFamily::Name(EMOJI_FAMILY.into()) {
                        FontPriority::Highest
                    } else {
                        FontPriority::Lowest
                    };
                    InsertFontFamily { family, priority }
                })
                .collect(),
        ));
        ctx.request_repaint();
    });
}

/// Colour emoji faces to look for, the ones commonly installed first.
#[cfg(not(windows))]
const SYSTEM_EMOJI_FACES: [&str; 6] = [
    "Noto Color Emoji",
    "Apple Color Emoji",
    "Twemoji Mozilla",
    "JoyPixels",
    "EmojiOne Color",
    "Segoe UI Emoji",
];

#[cfg(not(windows))]
fn system_emoji_face() -> Option<FontData> {
    static FACE: OnceLock<Option<FontData>> = OnceLock::new();
    FACE.get_or_init(|| {
        SYSTEM_EMOJI_FACES
            .iter()
            .find_map(|name| regular_face(system_fonts(), name))
    })
    .clone()
}

#[cfg(not(windows))]
fn load_system_emoji(ctx: &Context) {
    // The system font stays on the machine. The bundled monochrome faces draw emoji if it is unavailable.
    let ctx = ctx.clone();
    std::thread::spawn(move || {
        let Some(data) = system_emoji_face() else {
            return;
        };
        ctx.add_font(FontInsert::new(
            COLOR_EMOJI,
            data,
            vec![InsertFontFamily {
                family: FontFamily::Name(EMOJI_FAMILY.into()),
                priority: FontPriority::Highest,
            }],
        ));
        ctx.request_repaint();
    });
}

pub(super) fn emoji_cluster(cluster: &str) -> bool {
    if let Some(tags) = cluster
        .strip_prefix('\u{1f3f4}')
        .and_then(|s| s.strip_suffix('\u{e007f}'))
        && !tags.is_empty()
        && tags.chars().all(|c| matches!(c, '\u{e0061}'..='\u{e007a}'))
    {
        return true;
    }
    if let Some(key) = cluster.strip_suffix('\u{20e3}') {
        let key = key.strip_suffix('\u{fe0f}').unwrap_or(key);
        return key.len() == 1
            && key
                .bytes()
                .all(|c| c.is_ascii_digit() || matches!(c, b'#' | b'*'));
    }
    let mut flag = cluster.chars();
    let regional = |c: char| matches!(c, '\u{1f1e6}'..='\u{1f1ff}');
    if flag.next().is_some_and(regional)
        && flag.next().is_some_and(regional)
        && flag.next().is_none()
    {
        return true;
    }
    let joined = cluster.contains('\u{200d}');
    cluster.split('\u{200d}').all(|part| {
        let mut chars = part.chars().peekable();
        let Some(base) = chars.next().filter(|c| !c.is_ascii() && c.is_emoji_char()) else {
            return false;
        };
        // U+FE0E asks for the text style, so such a sequence doesn't belong to the emoji font.
        if chars.next_if_eq(&'\u{fe0e}').is_some() {
            return false;
        }
        let presentation = chars.next_if_eq(&'\u{fe0f}').is_some();
        let modifier = chars
            .next_if(|c| matches!(c, '\u{1f3fb}'..='\u{1f3ff}'))
            .is_some();
        let status = base.emoji_status();
        let valid_modifier = matches!(
            status,
            EmojiStatus::EmojiModifierBase | EmojiStatus::EmojiPresentationAndModifierBase
        );
        let default_emoji = matches!(
            status,
            EmojiStatus::EmojiPresentation
                | EmojiStatus::EmojiPresentationAndModifierBase
                | EmojiStatus::EmojiPresentationAndEmojiComponent
                | EmojiStatus::EmojiPresentationAndModifierAndEmojiComponent
        );
        chars.next().is_none()
            && (!modifier || valid_modifier)
            && (joined || presentation || modifier || default_emoji)
    })
}

/// Is a colour emoji face installed? Until it is, emoji keep the bundled monochrome faces.
pub(super) fn use_emoji_font(ctx: &Context) -> bool {
    ctx.fonts(|fonts| fonts.definitions().font_data.contains_key(COLOR_EMOJI))
}

/// A text job that draws emoji clusters with the colour emoji face, for labels and rows that
/// need a [`egui::text::LayoutJob`] anyway.
pub(super) fn emoji_job(ctx: &Context, text: &str, font: FontId, color: egui::Color32) -> egui::text::LayoutJob {
    let mut job = egui::text::LayoutJob::simple(text.to_owned(), font, color, f32::INFINITY);
    compose_emoji(&mut job, use_emoji_font(ctx));
    job
}

// Choose one face for the whole grapheme. The editor's normal fallback starts with the first
// scalar, which can be in an older text font that has no ligature for the complete emoji.
pub(super) fn compose_emoji(job: &mut egui::text::LayoutJob, enabled: bool) {
    use egui::epaint::text::ByteIndex;
    if !enabled || job.text.is_ascii() {
        return;
    }
    let mut ranges = job
        .text
        .grapheme_indices(true)
        .filter(|(_, cluster)| !cluster.is_ascii() && emoji_cluster(cluster))
        .map(|(start, cluster)| start..start + cluster.len())
        .peekable();
    if ranges.peek().is_none() {
        return;
    }
    let text_sections = std::mem::take(&mut job.sections);
    for section in text_sections {
        let end = section.byte_range.end.0;
        let mut start = section.byte_range.start.0;
        let mut leading = section.leading_space;
        while start < end {
            while ranges.peek().is_some_and(|emoji| emoji.end <= start) {
                ranges.next();
            }
            let (next, emoji) = match ranges.peek() {
                Some(range) if range.start <= start => (end.min(range.end), true),
                Some(range) => (end.min(range.start), false),
                None => (end, false),
            };
            let mut format = section.format.clone();
            if emoji {
                format.font_id.family = FontFamily::Name(EMOJI_FAMILY.into());
            }
            job.sections.push(egui::text::LayoutSection {
                leading_space: leading,
                byte_range: ByteIndex(start)..ByteIndex(next),
                format,
            });
            leading = 0.0;
            start = next;
        }
    }
}

/// Resolve an explicit font preference without scanning the system's fonts on the UI thread.
/// The bundled mono font covers initial frames and machines without the selected family.
pub fn preferred(ctx: &Context, name: &str, size: f32) -> FontId {
    if name.is_empty() {
        return FontId::monospace(size);
    }
    let key = format!("system:{name}");
    let family = FontFamily::Name(key.clone().into());
    if ctx.fonts(|fonts| fonts.definitions().families.contains_key(&family)) {
        return FontId::new(size, family);
    }

    let request = egui::Id::NULL.with(("system_font", name));
    let started = ctx.data_mut(|data| {
        let started = data.get_temp::<bool>(request).unwrap_or_default();
        if !started {
            data.insert_temp(request, true);
        }
        started
    });
    if !started {
        let ctx = ctx.clone();
        let name = name.to_owned();
        std::thread::spawn(move || {
            if let Some(data) = regular_face(system_fonts(), &name) {
                ctx.add_font(FontInsert::new(
                    &key,
                    data,
                    vec![InsertFontFamily {
                        family: family.clone(),
                        priority: FontPriority::Highest,
                    }],
                ));
                ctx.add_font(FontInsert::new(
                    &format!("{key}:fallback"),
                    FontData::from_static(MONO_BYTES),
                    vec![InsertFontFamily {
                        family: family.clone(),
                        priority: FontPriority::Lowest,
                    }],
                ));
                let emoji = ctx.fonts(|fonts| {
                    EMOJI_FACES
                        .iter()
                        .filter_map(|face| {
                            fonts
                                .definitions()
                                .font_data
                                .get(*face)
                                .map(|data| (*face, data.clone()))
                        })
                        .collect::<Vec<_>>()
                });
                for (face, data) in emoji {
                    ctx.add_font(FontInsert::new(
                        &format!("{key}:{face}"),
                        (*data).clone(),
                        vec![InsertFontFamily {
                            family: family.clone(),
                            priority: FontPriority::Lowest,
                        }],
                    ));
                }
                #[cfg(windows)]
                if let Some(data) = windows_emoji_face() {
                    ctx.add_font(FontInsert::new(
                        &format!("{key}:{COLOR_EMOJI}"),
                        data,
                        vec![InsertFontFamily {
                            family,
                            priority: FontPriority::Lowest,
                        }],
                    ));
                }
                ctx.request_repaint();
            }
        });
    }
    FontId::monospace(size)
}

/// The system's fonts, read once and shared by the faces looked up by name.
fn system_fonts() -> &'static fontdb::Database {
    static SYSTEM: OnceLock<fontdb::Database> = OnceLock::new();
    SYSTEM.get_or_init(|| {
        let mut db = fontdb::Database::new();
        db.load_system_fonts();
        db
    })
}

fn regular_face(db: &fontdb::Database, name: &str) -> Option<FontData> {
    let face = db.query(&fontdb::Query {
        families: &[fontdb::Family::Name(name)],
        ..Default::default()
    })?;
    db.with_face_data(face, |bytes, index| {
        FontData::from_blob(Arc::new(bytes.to_vec()), index)
    })
}

#[cfg(test)]
#[test]
fn headless_font_preference_uses_the_requested_family() {
    let mut db = fontdb::Database::new();
    db.load_font_data(MONO_BYTES.to_vec());
    let face = regular_face(&db, "DejaVu Sans Mono").expect("Bundled font by family name");
    assert_eq!(face.bytes(), MONO_BYTES);
    assert!(regular_face(&db, "Unavailable Family").is_none());
}

#[cfg(test)]
#[test]
fn headless_editor_fonts_cover_common_emoji() {
    let ctx = Context::default();
    let mut output = ctx.run_ui(egui::RawInput::default(), |ui| {
        install(ui.ctx(), "en");
        let font = FontId::monospace(12.0);
        assert!(ui.fonts_mut(|fonts| fonts.has_glyphs(&font, "😀👩💻🍕🌈")));
    });
    output.textures_delta.clear();
}

#[cfg(test)]
#[test]
fn han_forms_follow_the_script_then_the_region() {
    for (tag, han) in [
        ("zh-Hans", Some(Han::Simplified)),
        ("zh-CN", Some(Han::Simplified)),
        ("zh_SG.UTF-8", Some(Han::Simplified)),
        ("zh", Some(Han::Simplified)),
        ("zh-Hans-HK", Some(Han::Simplified)),
        ("zh-Hant", Some(Han::Traditional)),
        ("zh-Hant-CN", Some(Han::Traditional)),
        ("zh-TW", Some(Han::Traditional)),
        ("zh_HK.UTF-8", Some(Han::Traditional)),
        ("zh-MO", Some(Han::Traditional)),
        ("yue", Some(Han::Traditional)),
        ("yue-Hans", Some(Han::Simplified)),
        ("ja-JP", Some(Han::Japanese)),
        ("ja_JP.eucJP@mod", Some(Han::Japanese)),
        ("ko-KR", Some(Han::Korean)),
        ("en-US", None),
        ("es", None),
        ("", None),
    ] {
        assert_eq!(Han::of(tag), han, "{tag}");
    }
}

#[cfg(test)]
#[test]
fn the_interface_language_then_the_system_picks_the_first_cjk_face() {
    let system = |tags: &[&str]| tags.iter().map(|tag| (*tag).to_owned()).collect::<Vec<_>>();
    assert_eq!(preferred_han("zh-Hant", &system(&["zh-CN", "ja-JP"])), Some(Han::Traditional));
    assert_eq!(preferred_han("en", &system(&["en-US", "zh-CN"])), Some(Han::Simplified));
    assert_eq!(preferred_han("es", &system(&["es-ES", "en-US"])), None);
    assert_eq!(cjk_order(None), Han::ALL);
    assert_eq!(cjk_order(Some(Han::Simplified)), [Han::Simplified, Han::Japanese, Han::Traditional, Han::Korean]);
    assert_eq!(cjk_order(Some(Han::Traditional)), [Han::Traditional, Han::Japanese, Han::Simplified, Han::Korean]);
    assert_eq!(cjk_order(Some(Han::Korean)), [Han::Korean, Han::Japanese, Han::Simplified, Han::Traditional]);
}

#[cfg(test)]
#[test]
fn headless_emoji_font_keeps_complete_clusters_and_leaves_text_alone() {
    let text = "café 1️⃣ 👩🏽‍💻";
    let mut layout = egui::text::LayoutJob::simple_singleline(
        text.to_owned(),
        FontId::monospace(12.0),
        egui::Color32::WHITE,
    );
    compose_emoji(&mut layout, true);
    assert_eq!(layout.text, text);
    let emoji: Vec<_> = layout
        .sections
        .iter()
        .filter(|section| section.format.font_id.family == FontFamily::Name(EMOJI_FAMILY.into()))
        .map(|section| &layout.text[section.byte_range.start.0..section.byte_range.end.0])
        .collect();
    assert_eq!(emoji, ["1️⃣", "👩🏽‍💻"]);
}

pub fn semibold(size: f32) -> FontId {
    FontId::new(size, FontFamily::Name(SEMIBOLD.into()))
}

pub fn bold(size: f32) -> FontId {
    FontId::new(size, FontFamily::Name(BOLD.into()))
}

