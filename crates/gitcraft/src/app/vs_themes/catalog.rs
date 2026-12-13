//! Read only installed extension metadata and color data. Never load extension code.
use serde_json::Value;
use std::{
    collections::BTreeMap,
    env, fs,
    io::Read,
    path::{Path, PathBuf},
};
use syntect::highlighting::{Color, ScopeSelectors, StyleModifier, Theme, ThemeItem, ThemeSet};

#[derive(Clone)]
pub(in crate::app) struct Entry {
    pub id: String,
    pub label: String,
    root: PathBuf,
    path: PathBuf,
    pub dark: bool,
}

#[derive(Default)]
pub(super) struct Loaded {
    pub syntax: Theme,
    pub colors: BTreeMap<String, Color>,
}

fn roots() -> Vec<PathBuf> {
    let mut roots = Vec::new();
    if let Some(home) = env::home_dir() {
        for editor in [".vscode", ".vscode-insiders", ".vscode-oss", ".vscodium"] {
            roots.push(home.join(editor).join("extensions"));
        }
    }
    #[cfg(windows)]
    for base in [
        env::var_os("LOCALAPPDATA").map(|p| PathBuf::from(p).join("Programs")),
        env::var_os("ProgramFiles").map(PathBuf::from),
        env::var_os("ProgramFiles(x86)").map(PathBuf::from),
    ]
    .into_iter()
    .flatten()
    {
        for editor in [
            "Microsoft VS Code",
            "Microsoft VS Code Insiders",
            "VSCodium",
        ] {
            let install = base.join(editor);
            roots.push(install.join("resources/app/extensions"));
            roots.push(install.join("data/extensions"));
            // Recent VS Code installs put resources under a build ID.
            if let Ok(entries) = fs::read_dir(install) {
                for entry in entries.flatten() {
                    let id = entry.file_name();
                    let id = id.to_string_lossy();
                    if id.len() >= 7 && id.bytes().all(|b| b.is_ascii_hexdigit()) {
                        roots.push(entry.path().join("resources/app/extensions"));
                    }
                }
            }
        }
    }
    #[cfg(target_os = "macos")]
    for base in [
        Some(PathBuf::from("/Applications")),
        env::home_dir().map(|p| p.join("Applications")),
    ]
    .into_iter()
    .flatten()
    {
        for name in [
            "Visual Studio Code.app",
            "Visual Studio Code - Insiders.app",
            "VSCodium.app",
        ] {
            roots.push(base.join(name).join("Contents/Resources/app/extensions"));
        }
    }
    #[cfg(all(unix, not(target_os = "macos")))]
    for editor in ["code", "code-insiders", "codium", "vscodium"] {
        for base in ["/usr/share", "/usr/lib", "/opt"] {
            roots.push(
                Path::new(base)
                    .join(editor)
                    .join("resources/app/extensions"),
            );
        }
        roots.push(
            Path::new("/snap")
                .join(editor)
                .join("current/usr/share")
                .join(editor)
                .join("resources/app/extensions"),
        );
    }
    roots
}

pub(super) fn scan() -> Vec<Entry> {
    discover(roots())
}

fn discover(roots: Vec<PathBuf>) -> Vec<Entry> {
    let mut found = BTreeMap::new();
    for root in roots {
        let Ok(entries) = fs::read_dir(root) else {
            continue;
        };
        let mut extensions: Vec<_> = entries.flatten().map(|entry| entry.path()).collect();
        extensions.sort_unstable();
        for folder in extensions.into_iter().rev() {
            let Ok(root) = folder.canonicalize() else {
                continue;
            };
            let Some(manifest) = json(&root, &root.join("package.json")) else {
                continue;
            };
            let Some(themes) = manifest["contributes"]["themes"].as_array() else {
                continue;
            };
            let Some(name) = manifest["name"].as_str() else {
                continue;
            };
            let publisher = manifest["publisher"].as_str().unwrap_or_default();
            let labels = json(&root, &root.join("package.nls.json")).unwrap_or_default();
            for item in themes {
                let Some(relative) = item["path"].as_str() else {
                    continue;
                };
                let Some(path) = relative_file(&root, &root, relative) else {
                    continue;
                };
                // Bind the preference to the canonical installation and file. A
                // different extension root cannot claim the saved manifest identity.
                let Ok(id) = serde_json::to_string(&(&root, &path, publisher, name, relative))
                else {
                    continue;
                };
                let raw = item["label"]
                    .as_str()
                    .or_else(|| item["id"].as_str())
                    .unwrap_or(name);
                let label = raw
                    .strip_prefix('%')
                    .and_then(|v| v.strip_suffix('%'))
                    .and_then(|key| labels[key].as_str().or_else(|| item["id"].as_str()))
                    .unwrap_or(raw);
                let dark = !matches!(item["uiTheme"].as_str(), Some("vs" | "hc-light"));
                let label = format!("{label}  ·  {name}");
                found.entry(id.clone()).or_insert_with(|| Entry {
                    id,
                    label,
                    root: root.clone(),
                    path,
                    dark,
                });
            }
        }
    }
    let mut items: Vec<_> = found.into_values().collect();
    items.sort_by_cached_key(|entry| entry.label.to_lowercase());
    for group in items.chunk_by_mut(|left, right| left.label.eq_ignore_ascii_case(&right.label)) {
        if group.len() > 1 {
            for entry in group {
                entry.label = format!("{}  ·  {}", entry.label, entry.path.display());
            }
        }
    }
    items
}

fn relative_file(root: &Path, base: &Path, path: &str) -> Option<PathBuf> {
    let relative = Path::new(path);
    if relative.has_root()
        || matches!(
            relative.components().next(),
            Some(std::path::Component::Prefix(_))
        )
    {
        return None;
    }
    inside(root, &base.join(relative))
}

fn inside(root: &Path, path: &Path) -> Option<PathBuf> {
    let file = path.canonicalize().ok()?;
    (file.starts_with(root) && file.is_file()).then_some(file)
}

// Check the name of the open file before reading any data. A pathname
// checked before open can have been replaced in the meantime.
#[cfg(windows)]
fn opened_path(file: &fs::File) -> Option<PathBuf> {
    use std::os::windows::{ffi::OsStringExt, io::AsRawHandle};
    use windows_sys::Win32::Storage::FileSystem::GetFinalPathNameByHandleW;
    let mut name = vec![0u16; 32768];
    // SAFETY: file remains open and the writable buffer holds len UTF-16 units.
    let n = unsafe {
        GetFinalPathNameByHandleW(
            file.as_raw_handle(),
            name.as_mut_ptr(),
            name.len() as u32,
            0,
        )
    } as usize;
    (n != 0 && n < name.len()).then(|| std::ffi::OsString::from_wide(&name[..n]).into())
}

#[cfg(target_os = "macos")]
fn opened_path(file: &fs::File) -> Option<PathBuf> {
    use std::os::{fd::AsRawFd, unix::ffi::OsStrExt};
    let mut name = [0u8; libc::PATH_MAX as usize];
    // SAFETY: file stays open and F_GETPATH takes a PATH_MAX byte output buffer.
    if unsafe { libc::fcntl(file.as_raw_fd(), libc::F_GETPATH, name.as_mut_ptr()) } == -1 {
        return None;
    }
    let len = name.iter().position(|&b| b == 0)?;
    Some(std::ffi::OsStr::from_bytes(&name[..len]).into())
}

#[cfg(not(any(windows, target_os = "macos")))]
fn opened_path(file: &fs::File) -> Option<PathBuf> {
    use std::os::fd::AsRawFd;
    fs::read_link(Path::new("/proc/self/fd").join(file.as_raw_fd().to_string())).ok()
}

fn bytes(root: &Path, path: &Path) -> Option<Vec<u8>> {
    const LIMIT: u64 = 2 * 1024 * 1024;
    let mut data = Vec::new();
    let expected = inside(root, path)?;
    let file = fs::File::open(&expected).ok()?;
    if !file.metadata().ok()?.is_file() || opened_path(&file)? != expected {
        return None;
    }
    file.take(LIMIT + 1).read_to_end(&mut data).ok()?;
    (data.len() <= LIMIT as usize).then_some(data)
}

// VS Code's JSONC accepts comments, a leading BOM and trailing commas. Leave
// escape sequences and comment-like characters in JSON strings untouched.
fn json(root: &Path, path: &Path) -> Option<Value> {
    let data = bytes(root, path)?;
    let data = data.strip_prefix(&[0xef, 0xbb, 0xbf]).unwrap_or(&data);
    if let Ok(value) = serde_json::from_slice(data) {
        return Some(value);
    }
    let mut output = Vec::with_capacity(data.len());
    let (mut in_string, mut comma) = (false, None);
    let mut i = 0;
    while i < data.len() {
        let byte = data[i];
        i += 1;
        if in_string {
            if byte == b'\\' {
                output.push(byte);
                output.push(*data.get(i)?);
                i += 1;
                continue;
            }
            if byte == b'"' {
                in_string = false;
            }
        } else if byte == b'/' && data.get(i) == Some(&b'/') {
            i += data[i..]
                .iter()
                .position(|&b| b == b'\n')
                .unwrap_or(data.len() - i);
            continue;
        } else if byte == b'/' && data.get(i) == Some(&b'*') {
            i += 1;
            i += data[i..].windows(2).position(|w| w == b"*/")? + 2;
            output.push(b' ');
            continue;
        } else if !byte.is_ascii_whitespace() {
            if matches!(byte, b'}' | b']')
                && let Some(at) = comma
            {
                output.truncate(at);
            }
            comma = (byte == b',').then_some(output.len());
            in_string = byte == b'"';
        }
        output.push(byte);
    }
    serde_json::from_slice(&output).ok()
}

fn color(value: &Value) -> Option<Color> {
    let hex = value.as_str()?.strip_prefix('#')?;
    if !hex.bytes().all(|b| b.is_ascii_hexdigit()) {
        return None;
    }
    let width = match hex.len() {
        3 | 4 => 1,
        6 | 8 => 2,
        _ => return None,
    };
    let channel = |i: usize| {
        u8::from_str_radix(hex.get(i * width..(i + 1) * width)?, 16)
            .ok()
            .map(|v| if width == 1 { v * 17 } else { v })
    };
    Some(Color {
        r: channel(0)?,
        g: channel(1)?,
        b: channel(2)?,
        a: channel(3).unwrap_or(255),
    })
}

impl Entry {
    pub(super) fn load(&self) -> Option<Loaded> {
        let mut result = Loaded::default();
        let mut next = self.path.clone();
        let mut chain = Vec::new();
        loop {
            if chain.len() >= 12 || chain.iter().any(|(path, _)| path == &next) {
                return None;
            }
            if is_plist(&next) {
                result.syntax = plist(&self.root, &next)?;
                break;
            }
            let data = json(&self.root, &next)?;
            let parent = match data["include"].as_str() {
                Some(relative) => Some(relative_file(&self.root, next.parent()?, relative)?),
                None => None,
            };
            chain.push((next, data));
            let Some(parent) = parent else { break };
            next = parent;
        }
        for (path, data) in chain.into_iter().rev() {
            // Apply explicit JSON colors and resets after plist defaults.
            if let Some(file) = data["tokenColors"].as_str() {
                let additional = plist(
                    &self.root,
                    &relative_file(&self.root, path.parent()?, file)?,
                )?;
                result.syntax.scopes.extend(additional.scopes);
                if let Some(background) = additional.settings.background {
                    result.syntax.settings.background = Some(background);
                }
                if let Some(selection) = additional.settings.selection {
                    result.syntax.settings.selection = Some(selection);
                }
                if result.syntax.settings.foreground.is_none() {
                    result.syntax.settings.foreground = additional.settings.foreground;
                }
            }
            if let Some(colors) = data["colors"].as_object() {
                for (key, value) in colors {
                    if value.as_str() == Some("default") {
                        result.colors.remove(key);
                        match key.as_str() {
                            "editor.foreground" => result.syntax.settings.foreground = None,
                            "editor.background" => result.syntax.settings.background = None,
                            "editor.selectionBackground" => result.syntax.settings.selection = None,
                            _ => {}
                        }
                    } else if let Some(c) = color(value) {
                        if key == "editor.foreground" {
                            result.syntax.settings.foreground = Some(c);
                        }
                        result.colors.insert(key.clone(), c);
                    }
                }
            }
            for rule in data["tokenColors"].as_array().into_iter().flatten() {
                let Some(foreground) = color(&rule["settings"]["foreground"]) else {
                    continue;
                };
                if rule["scope"].is_null() || rule["scope"].as_str() == Some("") {
                    result.syntax.settings.foreground = Some(foreground);
                    continue;
                }
                let scopes = match &rule["scope"] {
                    Value::String(s) => vec![s.as_str()],
                    Value::Array(v) => v.iter().filter_map(Value::as_str).collect(),
                    _ => continue,
                };
                for selector in scopes {
                    if selector.is_empty() || selector.len() > 2048 {
                        continue;
                    }
                    if let Ok(scope) = selector.parse::<ScopeSelectors>() {
                        result.syntax.scopes.push(ThemeItem {
                            scope,
                            style: StyleModifier {
                                foreground: Some(foreground),
                                ..Default::default()
                            },
                        });
                    }
                    if result.syntax.scopes.len() > 8192 {
                        return None;
                    }
                }
            }
        }
        // Syntect checks equally specific rules in source order, first match wins.
        result.syntax.scopes.reverse();
        let settings = &result.syntax.settings;
        let globals = settings.foreground.is_some()
            || settings.background.is_some()
            || settings.selection.is_some();
        if result.syntax.settings.foreground.is_none() {
            result.syntax.settings.foreground = Some(if self.dark {
                Color::WHITE
            } else {
                Color::BLACK
            });
        }
        (globals || !result.syntax.scopes.is_empty() || !result.colors.is_empty()).then_some(result)
    }
}

fn is_plist(path: &Path) -> bool {
    path.extension()
        .is_some_and(|s| s.eq_ignore_ascii_case("tmTheme"))
}

fn plist(root: &Path, path: &Path) -> Option<Theme> {
    ThemeSet::load_from_reader(&mut std::io::Cursor::new(bytes(root, path)?)).ok()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::app::highlight;

    #[test]
    fn picks_inherited_colors_and_more_specific_overrides_in_jsonc() {
        let dir = tempfile::tempdir().unwrap();
        let root = dir.path().join("example");
        fs::create_dir_all(root.join("themes")).unwrap();
        fs::write(
            root.join("package.json"),
            r#"{"publisher":"sample","name":"colors","contributes":{"themes":[
            {"id":"night","label":"%nightLabel%","path":"./themes/night.json","uiTheme":"vs-dark"},
            {"label":"missing","path":"./themes/missing.json"}
        ]}}"#,
        )
        .unwrap();
        fs::write(
            root.join("package.nls.json"),
            r#"{"nightLabel":"Midnight"}"#,
        )
        .unwrap();
        fs::write(root.join("base.json"), r##"{
            "colors":{"editor.background":"#123","editor.selectionBackground":"#8899aa80","sideBar.background":"#323232"},
            "tokenColors":[{"scope":"comment","settings":{"foreground":"#FF0000"}}]
        }"##).unwrap();
        fs::write(root.join("themes/night.json"), r##"{
            // Parent precedes child.
            "include":"../base.json", "name":"http://test/*quoted*/",
            "colors":{"editor.foreground":"#ccc",},
            "tokenColors":[ /* overrides */ {"scope":["comment", "string"], "settings":{"foreground":"#4cdf70"}},],
        }"##).unwrap();
        let found = discover(vec![dir.path().into()]);
        assert_eq!(found.len(), 1);
        assert!(found[0].label.contains("Midnight"));
        let data = found[0].load().unwrap();
        let syntax = highlight::syntax_for("test.rs").unwrap();
        let mut lines = highlight::Lines::new(syntax, true, Some(&data.syntax));
        assert_eq!(
            lines.line("// example")[0].0,
            egui::Color32::from_rgb(0x4c, 0xdf, 0x70)
        );
        assert_eq!(data.syntax.settings.foreground.unwrap().r, 204);
        let active = super::super::Active::new(data, true, true);
        assert_eq!(
            active.palette.unwrap().app,
            egui::Color32::from_rgb(17, 34, 51)
        );
        assert_eq!(active.palette.unwrap().panel, egui::Color32::from_gray(50));
        assert_eq!(active.selection.unwrap().a(), 128);
        let only_syntax = super::super::Active::new(found[0].load().unwrap(), true, false);
        assert!(only_syntax.palette.is_none() && only_syntax.selection.is_none());
    }

    #[test]
    fn global_only_plist_and_referenced_window_settings() {
        let dir = tempfile::tempdir().unwrap();
        let root = dir.path().canonicalize().unwrap();
        let path = root.join("global.tmTheme");
        fs::write(
            &path,
            r#"<?xml version="1.0" encoding="UTF-8"?>
        <plist version="1.0"><dict><key>settings</key><array><dict><key>settings</key><dict>
        <key>foreground</key><string>#EEEEEE</string>
        <key>background</key><string>#123456</string>
        <key>selection</key><string>#FF000080</string>
        </dict></dict></array></dict></plist>"#,
        )
        .unwrap();
        let mut entry = Entry {
            root,
            path,
            id: "global".into(),
            label: "global".into(),
            dark: true,
        };
        let data = entry.load().unwrap();
        assert!(data.syntax.scopes.is_empty());
        assert_eq!(data.syntax.settings.background.unwrap().r, 0x12);
        entry.path = entry.root.join("child.json");
        fs::write(&entry.path, r#"{"tokenColors":"global.tmTheme"}"#).unwrap();
        let active = super::super::Active::new(entry.load().unwrap(), true, true);
        assert_eq!(active.palette.unwrap().app.r(), 0x12);
        assert_eq!(active.selection.unwrap().a(), 128);
        fs::write(&entry.path, r##"{"tokenColors":"global.tmTheme","colors":{"editor.background":"#ffeeaa","editor.selectionBackground":"default"}}"##).unwrap();
        let active = super::super::Active::new(entry.load().unwrap(), true, true);
        assert_eq!(active.palette.unwrap().app.r(), 0xff);
        assert!(active.selection.is_none());
        fs::write(&entry.path, "{}").unwrap();
        assert!(entry.load().is_none());
    }

    #[test]
    fn duplicate_installations_and_explicit_resets() {
        let dir = tempfile::tempdir().unwrap();
        let roots = [dir.path().join("user"), dir.path().join("system")];
        for base in &roots {
            let folder = base.join("example");
            fs::create_dir_all(&folder).unwrap();
            fs::write(
                folder.join("package.json"),
                r#"{"publisher":"a","name":"b","contributes":{"themes":[{"path":"theme.json"}]}}"#,
            )
            .unwrap();
            fs::write(folder.join("base.json"), r##"{"colors":{"editor.background":"#123","editor.foreground":"#456","editor.selectionBackground":"#abcf","sideBar.background":"#abc"}}"##).unwrap();
            fs::write(folder.join("theme.json"), r#"{"include":"base.json","colors":{"editor.background":"default","editor.foreground":"default","editor.selectionBackground":"default"}}"#).unwrap();
        }
        let saved = discover(vec![roots[1].clone()]).pop().unwrap();
        let entries = discover(roots.to_vec());
        assert_eq!(entries.len(), 2);
        assert_ne!(entries[0].label, entries[1].label);
        assert_eq!(
            entries.iter().find(|e| e.id == saved.id).unwrap().path,
            saved.path
        );
        assert!(
            discover(vec![roots[0].clone()])
                .iter()
                .all(|e| e.id != saved.id)
        );
        let loaded = saved.load().unwrap();
        assert_eq!(loaded.colors.len(), 1);
        assert_eq!(loaded.syntax.settings.foreground, Some(Color::WHITE));
        assert!(loaded.colors.contains_key("sideBar.background"));
    }

    #[test]
    fn plist_window_colors_and_opt_out() {
        let mut data = Loaded::default();
        data.syntax.settings.background = Some(Color::BLACK);
        data.syntax.settings.selection = Some(Color {
            a: 128,
            ..Color::WHITE
        });
        let mut active = super::super::Active::new(data, true, true);
        assert_eq!(active.palette.unwrap().app, egui::Color32::BLACK);
        assert_eq!(active.selection.unwrap().a(), 128);
        assert!(active.clear_window());
        assert!(active.selection.is_none() && active.palette.is_none());
        assert!(!active.clear_window());
        assert_eq!(active.syntax.settings.background, Some(Color::BLACK));
    }

    #[test]
    fn missing_installations_cycles_and_unrelated_files_are_ignored() {
        let dir = tempfile::tempdir().unwrap();
        assert!(discover(vec![dir.path().join("absent")]).is_empty());
        let root = dir.path().join("extension");
        fs::create_dir(&root).unwrap();
        let root = root.canonicalize().unwrap();
        let path = root.join("a.json");
        fs::write(&path, r#"{"include":"b.json"}"#).unwrap();
        fs::write(root.join("b.json"), r#"{"include":"a.json"}"#).unwrap();
        let entry = Entry {
            root,
            path,
            id: "x".into(),
            label: "x".into(),
            dark: true,
        };
        assert!(entry.load().is_none());
        fs::write(
            dir.path().join("outside.json"),
            r##"{"colors":{"editor.foreground":"#ff0000"}}"##,
        )
        .unwrap();
        fs::write(&entry.path, r#"{"include":"../outside.json"}"#).unwrap();
        assert!(entry.load().is_none());
    }

    #[test]
    #[ignore = "uses the developer's locally installed editor themes"]
    fn installed_themes_include_default_colors() {
        let entries = scan();
        eprintln!("found {} installed themes", entries.len());
        let entry = entries
            .iter()
            .find(|item| item.path.ends_with("themes/dark_plus.json"))
            .unwrap();
        let theme = entry.load().unwrap();
        assert!(!theme.syntax.scopes.is_empty() && theme.colors.contains_key("editor.background"));
    }
}
