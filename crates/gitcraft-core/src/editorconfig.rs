//! EditorConfig (<https://editorconfig.org>): the indentation, line endings and whitespace a
//! project asks editors to use, read from the `.editorconfig` files in a file's folder and the
//! folders above it. GitCraft follows the properties its editor can: `indent_style`,
//! `indent_size`, `tab_width`, `end_of_line` (`lf` or `crlf`), `trim_trailing_whitespace` and
//! `insert_final_newline`.

use crate::files::LineEnding;
use regex::Regex;
use std::borrow::Cow;
use std::path::Path;

/// A larger `.editorconfig` is not one a person wrote; it is skipped.
const MAX_FILE_BYTES: u64 = 256 * 1024;
/// The widest indentation taken from a file, in columns.
const MAX_WIDTH: usize = 64;

#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct EditorConfig {
    pub indent_style: Option<IndentStyle>,
    /// Columns one level of indentation takes.
    pub indent_size: Option<usize>,
    /// Columns a tab takes.
    pub tab_width: Option<usize>,
    pub end_of_line: Option<LineEnding>,
    pub trim_trailing_whitespace: Option<bool>,
    pub insert_final_newline: Option<bool>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum IndentStyle {
    Space,
    Tab,
}

impl EditorConfig {
    /// The properties for the file at `path`, from the `.editorconfig` files in its folder and
    /// the folders above, up to the first one marked `root = true`. Unreadable files are skipped.
    pub fn for_path(path: &Path) -> Self {
        let mut files = Vec::new();
        for folder in path.ancestors().skip(1) {
            let config = folder.join(".editorconfig");
            let Ok(metadata) = std::fs::metadata(&config) else { continue };
            if !metadata.is_file() || metadata.len() > MAX_FILE_BYTES {
                continue;
            }
            let Ok(text) = std::fs::read_to_string(&config) else { continue };
            let file = parse(&text);
            let root = file.root;
            files.push((folder, file));
            if root {
                break;
            }
        }
        let mut properties = Properties::default();
        // The nearest file is read last, so its sections win.
        for (folder, file) in files.iter().rev() {
            let Ok(relative) = path.strip_prefix(folder) else { continue };
            let relative = relative
                .components()
                .map(|part| part.as_os_str().to_string_lossy())
                .collect::<Vec<_>>()
                .join("/");
            file.apply(&relative, &mut properties);
        }
        properties.resolve()
    }
}

/// The text to save: with `trim`, each line without the spaces and tabs at its end; with
/// `final_newline`, ending with a line break in the text's own line endings.
pub fn tidy(text: &str, trim: bool, final_newline: bool) -> Cow<'_, str> {
    let mut out = Cow::Borrowed(text);
    if trim && text.split('\n').any(|line| trailing(line).is_some()) {
        let mut trimmed = String::with_capacity(text.len());
        for (index, line) in text.split('\n').enumerate() {
            if index > 0 {
                trimmed.push('\n');
            }
            match trailing(line) {
                Some(kept) => {
                    trimmed.push_str(kept);
                    if line.ends_with('\r') {
                        trimmed.push('\r');
                    }
                }
                None => trimmed.push_str(line),
            }
        }
        out = Cow::Owned(trimmed);
    }
    if final_newline && !out.is_empty() && !out.ends_with('\n') {
        let ending = if out.contains("\r\n") { "\r\n" } else { "\n" };
        out.to_mut().push_str(ending);
    }
    out
}

/// A line's text without the spaces and tabs it ends with, when it ends with any.
fn trailing(line: &str) -> Option<&str> {
    let text = line.strip_suffix('\r').unwrap_or(line);
    let kept = text.trim_end_matches([' ', '\t']);
    (kept.len() < text.len()).then_some(kept)
}

struct File {
    root: bool,
    sections: Vec<Section>,
}

struct Section {
    glob: Option<Glob>,
    properties: Vec<(String, String)>,
}

impl File {
    fn apply(&self, relative: &str, properties: &mut Properties) {
        for section in &self.sections {
            if section.glob.as_ref().is_some_and(|glob| glob.matches(relative)) {
                for (key, value) in &section.properties {
                    properties.set(key, value);
                }
            }
        }
    }
}

/// An INI file as EditorConfig reads it: whole-line comments, `[glob]` sections and
/// `key = value` pairs; `root = true` before the first section ends the search upward.
fn parse(text: &str) -> File {
    let mut file = File { root: false, sections: Vec::new() };
    for line in text.trim_start_matches('\u{feff}').lines() {
        let line = line.trim();
        if line.is_empty() || line.starts_with(['#', ';']) {
            continue;
        }
        if let Some(name) = line.strip_prefix('[').and_then(|line| line.strip_suffix(']')) {
            file.sections.push(Section { glob: Glob::new(name), properties: Vec::new() });
            continue;
        }
        let Some((key, value)) = line.split_once('=') else { continue };
        let (key, value) = (key.trim().to_ascii_lowercase(), value.trim().to_owned());
        match file.sections.last_mut() {
            Some(section) => section.properties.push((key, value)),
            None if key == "root" => file.root = value.eq_ignore_ascii_case("true"),
            None => {}
        }
    }
    file
}

#[derive(Default)]
struct Properties {
    indent_style: Option<String>,
    indent_size: Option<String>,
    tab_width: Option<String>,
    end_of_line: Option<String>,
    trim_trailing_whitespace: Option<String>,
    insert_final_newline: Option<String>,
}

impl Properties {
    fn set(&mut self, key: &str, value: &str) {
        let slot = match key {
            "indent_style" => &mut self.indent_style,
            "indent_size" => &mut self.indent_size,
            "tab_width" => &mut self.tab_width,
            "end_of_line" => &mut self.end_of_line,
            "trim_trailing_whitespace" => &mut self.trim_trailing_whitespace,
            "insert_final_newline" => &mut self.insert_final_newline,
            _ => return,
        };
        // `unset` takes back a value an earlier section or file gave.
        *slot = (!value.eq_ignore_ascii_case("unset")).then(|| value.to_ascii_lowercase());
    }

    fn resolve(self) -> EditorConfig {
        let width = |value: &Option<String>| {
            value
                .as_deref()
                .and_then(|value| value.parse::<usize>().ok())
                .filter(|width| (1..=MAX_WIDTH).contains(width))
        };
        let flag = |value: &Option<String>| match value.as_deref() {
            Some("true") => Some(true),
            Some("false") => Some(false),
            _ => None,
        };
        let indent_style = match self.indent_style.as_deref() {
            Some("space") => Some(IndentStyle::Space),
            Some("tab") => Some(IndentStyle::Tab),
            _ => None,
        };
        let mut tab_width = width(&self.tab_width);
        let mut indent_size = width(&self.indent_size);
        // `indent_size = tab`, or tabs with no size, indent by a tab's width; a tab is as wide
        // as an indent unless the file says otherwise.
        if self.indent_size.as_deref() == Some("tab")
            || indent_size.is_none() && indent_style == Some(IndentStyle::Tab)
        {
            indent_size = tab_width;
        }
        if tab_width.is_none() {
            tab_width = indent_size;
        }
        EditorConfig {
            indent_style,
            indent_size,
            tab_width,
            end_of_line: match self.end_of_line.as_deref() {
                Some("lf") => Some(LineEnding::Lf),
                Some("crlf") => Some(LineEnding::Crlf),
                _ => None,
            },
            trim_trailing_whitespace: flag(&self.trim_trailing_whitespace),
            insert_final_newline: flag(&self.insert_final_newline),
        }
    }
}

/// A section name: `*` and `?` within a folder, `**` across folders, `[abc]` and `[!abc]`,
/// `{a,b}` choices and `{1..9}` number ranges. A name with a `/` is matched from the folder of
/// its `.editorconfig`; one without matches a file's name in any folder below.
struct Glob {
    regex: Regex,
}

impl Glob {
    fn new(pattern: &str) -> Option<Self> {
        // Bound unsuccessful searches for delimiters and nested alternatives.
        if pattern.len() > 1024 { return None; }
        let chars: Vec<char> = pattern.chars().collect();
        let anchored = slash_outside_brackets(&chars);
        let chars = if anchored && chars.first() == Some(&'/') { &chars[1..] } else { &chars[..] };
        let body = translate(chars, 0)?;
        let source = if anchored { format!("^{body}$") } else { format!("^(?:.*/)?{body}$") };
        let regex = regex::RegexBuilder::new(&source).size_limit(1 << 20).build().ok()?;
        Some(Self { regex })
    }

    fn matches(&self, path: &str) -> bool {
        self.regex.is_match(path)
    }
}

fn slash_outside_brackets(chars: &[char]) -> bool {
    let mut index = 0;
    while index < chars.len() {
        match chars[index] {
            '\\' => index += 1,
            '[' => {
                if let Some(end) = bracket_end(chars, index) {
                    index = end;
                }
            }
            '/' => return true,
            _ => {}
        }
        index += 1;
    }
    false
}

/// The `]` closing the class that opens at `start`, unless it holds a `/` (then the `[` is literal).
fn bracket_end(chars: &[char], start: usize) -> Option<usize> {
    let mut index = start + 1;
    if chars.get(index) == Some(&'!') {
        index += 1;
    }
    if chars.get(index) == Some(&']') {
        index += 1;
    }
    while index < chars.len() {
        match chars[index] {
            '\\' => index += 1,
            '/' => return None,
            ']' => return Some(index),
            _ => {}
        }
        index += 1;
    }
    None
}

/// The `}` closing the choice that opens at `start`, and the top-level commas inside it.
fn brace_end(chars: &[char], start: usize) -> Option<(usize, Vec<usize>)> {
    let (mut depth, mut commas, mut index) = (0, Vec::new(), start + 1);
    while index < chars.len() {
        match chars[index] {
            '\\' => index += 1,
            '[' => {
                if let Some(end) = bracket_end(chars, index) { index = end; }
            }
            '{' => depth += 1,
            '}' if depth == 0 => return Some((index, commas)),
            '}' => depth -= 1,
            ',' if depth == 0 => commas.push(index),
            _ => {}
        }
        index += 1;
    }
    None
}

fn number_range(text: &str) -> Option<(i64, i64)> {
    let (low, high) = text.split_once("..")?;
    let (low, high) = (low.parse::<i64>().ok()?, high.parse::<i64>().ok()?);
    Some((low.min(high), low.max(high)))
}

// Encode a closed integer range as decimal prefixes plus unrestricted suffixes.
// This allows the regex engine to match a shorter prefix or another brace choice.
fn decimal_patterns(mut lo: u64, high: u64, sign: &str, parts: &mut Vec<String>) {
    while lo <= high {
        let mut scale = 1;
        let mut digits = 0;
        while lo > 0 && lo.is_multiple_of(scale * 10) && scale * 10 <= high - lo + 1 {
            scale *= 10;
            digits += 1;
        }
        parts.push(format!("{sign}0*{}[0-9]{{{digits}}}", lo / scale));
        lo += scale;
    }
}

fn translate(chars: &[char], depth: usize) -> Option<String> {
    if depth > 16 { return None; }
    let mut out = String::new();
    let mut index = 0;
    let literal = |out: &mut String, c: char| out.push_str(&regex::escape(c.encode_utf8(&mut [0; 4])));
    while index < chars.len() {
        let c = chars[index];
        match c {
            '\\' if index + 1 < chars.len() => {
                index += 1;
                literal(&mut out, chars[index]);
            }
            '*' if chars.get(index + 1) == Some(&'*') => {
                index += 1;
                if chars.get(index + 1) == Some(&'/') {
                    index += 1;
                    out.push_str("(?:.*/)?");
                } else {
                    out.push_str(".*");
                }
            }
            '*' => out.push_str("[^/]*"),
            '?' => out.push_str("[^/]"),
            '[' => match bracket_end(chars, index) {
                Some(end) => {
                    out.push('[');
                    let mut inner = index + 1;
                    if chars[inner] == '!' {
                        out.push('^');
                        inner += 1;
                    }
                    while inner < end {
                        let mut c = chars[inner];
                        let escaped = c == '\\' && inner + 1 < end;
                        if escaped {
                            inner += 1;
                            c = chars[inner];
                        }
                        // Only characters special in a class are escaped: `\d` would be a digit.
                        if matches!(c, '[' | ']' | '^' | '&' | '~' | '\\') || escaped && c == '-' {
                            out.push('\\');
                        }
                        out.push(c);
                        inner += 1;
                    }
                    out.push(']');
                    index = end;
                }
                None => literal(&mut out, c),
            },
            '{' => match brace_end(chars, index) {
                Some((end, commas)) if !commas.is_empty() => {
                    out.push_str("(?:");
                    let mut from = index + 1;
                    for &comma in commas.iter().chain(std::iter::once(&end)) {
                        if from > index + 1 {
                            out.push('|');
                        }
                        out.push_str(&translate(&chars[from..comma], depth + 1)?);
                        if out.len() > 32768 { return None; }
                        from = comma + 1;
                    }
                    out.push(')');
                    index = end;
                }
                Some((end, _)) => {
                    let inner: String = chars[index + 1..end].iter().collect();
                    if let Some((low, high)) = number_range(&inner) {
                        let mut parts = Vec::new();
                        if low <= 0 {
                            decimal_patterns(high.min(0).unsigned_abs(), low.unsigned_abs(), "-", &mut parts);
                        }
                        if high >= 0 {
                            decimal_patterns(low.max(0) as u64, high as u64, "[+]?", &mut parts);
                        }
                        out.push_str("(?:");
                        out.push_str(&parts.join("|"));
                        out.push(')');
                        if out.len() > 32768 { return None; }
                    } else {
                        // `{word}` with no choice is the text itself, braces included.
                        out.push_str(&regex::escape(&format!("{{{inner}}}")));
                    }
                    index = end;
                }
                None => literal(&mut out, c),
            },
            _ => literal(&mut out, c),
        }
        index += 1;
    }
    Some(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn glob(pattern: &str, path: &str) -> bool {
        Glob::new(pattern).is_some_and(|glob| glob.matches(path))
    }

    #[test]
    fn section_names_match_as_editorconfig_globs() {
        assert!(glob("*", "a.rs") && glob("*", "src/a.rs"), "a name without / matches in any folder");
        assert!(glob("*.rs", "src/app/a.rs") && !glob("*.rs", "a.rsx"));
        assert!(glob("src/*.rs", "src/a.rs") && !glob("src/*.rs", "src/app/a.rs"), "* stays in one folder");
        assert!(glob("/src/*.rs", "src/a.rs") && !glob("src/*.rs", "lib/src/a.rs"), "a name with / starts at its file's folder");
        assert!(glob("src/**/*.rs", "src/a.rs") && glob("src/**/*.rs", "src/app/deep/a.rs"));
        assert!(glob("**.md", "docs/a/b.md"));
        assert!(glob("?.c", "a.c") && !glob("?.c", "ab.c"));
        assert!(glob("[abc].c", "b.c") && !glob("[abc].c", "d.c") && glob("[!abc].c", "d.c"));
        assert!(glob("[a-c].c", "b.c") && !glob("[a-c].c", "d.c"));
        assert!(glob(r"[\d].c", "d.c") && !glob(r"[\d].c", "1.c"), "an escaped letter in a class is the letter");
        assert!(glob("*.{js,ts}", "a.ts") && glob("*.{js,ts}", "a.js") && !glob("*.{js,ts}", "a.rs"));
        assert!(glob("{Makefile,*.mk}", "sub/Makefile") && glob("{a,{b,c}}.x", "c.x"), "choices nest");
        assert!(glob("file{1..3}.txt", "file2.txt") && !glob("file{1..3}.txt", "file4.txt"));
        assert!(glob("file{1..3}*.txt", "file12.txt"));
        assert!(glob("{file{1..3},file*}.txt", "file4.txt"));
        assert!(glob("{[a,b],c}.txt", "a.txt"));
        assert!(glob("{-200..201}", "-123") && !glob("{-200..201}", "-201"));
        assert!(Glob::new(&"[".repeat(1025)).is_none());
        assert!(Glob::new(&format!("{}a{}", "{a,".repeat(20), "}".repeat(20))).is_none());
        assert!(glob("{single}.txt", "{single}.txt") && !glob("{single}.txt", "single.txt"));
        assert!(glob(r"\*.txt", "*.txt") && !glob(r"\*.txt", "a.txt"), "a backslash takes the next character as it is");
        assert!(glob("a[/]b", "a[/]b"), "a class with / is literal text");
        assert!(glob("a.(b)+", "x/a.(b)+"), "regular expression characters are literal");
        assert!(glob("[", "[") && glob("{a", "{a"), "an unclosed [ or {{ is literal");
    }

    #[test]
    fn properties_combine_from_the_root_down_and_by_section_order() {
        let dir = tempfile::tempdir().unwrap();
        let root = dir.path();
        std::fs::create_dir_all(root.join("repo/src/gen")).unwrap();
        std::fs::write(root.join(".editorconfig"), "[*]\nindent_size = 8\nend_of_line = crlf\n").unwrap();
        std::fs::write(
            root.join("repo/.editorconfig"),
            "\u{feff}# the project\nroot = true\n\n[*]\nindent_style = space\nindent_size = 4\ntrim_trailing_whitespace = true\n\
             insert_final_newline = true\nend_of_line = lf\n\n[*.md]\ntrim_trailing_whitespace = false\n\n\
             [Makefile]\nindent_style = tab\n\n[src/gen/**]\nindent_size = unset\nUnknown = x\n",
        )
        .unwrap();
        std::fs::write(root.join("repo/src/.editorconfig"), "; nearer\n[*.rs]\nINDENT_SIZE = 2\nnot a property line\n").unwrap();

        let rust = EditorConfig::for_path(&root.join("repo/src/main.rs"));
        assert_eq!(
            rust,
            EditorConfig {
                indent_style: Some(IndentStyle::Space),
                indent_size: Some(2),
                tab_width: Some(2),
                end_of_line: Some(LineEnding::Lf),
                trim_trailing_whitespace: Some(true),
                insert_final_newline: Some(true),
            },
            "the nearest file wins and root = true stops the search before the outer crlf"
        );
        let notes = EditorConfig::for_path(&root.join("repo/README.md"));
        assert_eq!(notes.trim_trailing_whitespace, Some(false), "a later section wins");
        let make = EditorConfig::for_path(&root.join("repo/sub/Makefile"));
        assert_eq!((make.indent_style, make.indent_size, make.tab_width), (Some(IndentStyle::Tab), Some(4), Some(4)));
        let generated = EditorConfig::for_path(&root.join("repo/src/gen/out.txt"));
        assert_eq!(generated.indent_size, None, "unset takes the value back");

        let outer = EditorConfig::for_path(&root.join("elsewhere.txt"));
        assert_eq!((outer.indent_size, outer.end_of_line), (Some(8), Some(LineEnding::Crlf)));
    }

    #[test]
    fn tab_indentation_takes_the_tab_width() {
        let resolve = |pairs: &[(&str, &str)]| {
            let mut properties = Properties::default();
            for (key, value) in pairs {
                properties.set(key, value);
            }
            properties.resolve()
        };
        let tabs = resolve(&[("indent_style", "tab"), ("tab_width", "8")]);
        assert_eq!((tabs.indent_size, tabs.tab_width), (Some(8), Some(8)));
        let sized = resolve(&[("indent_size", "tab"), ("tab_width", "3")]);
        assert_eq!(sized.indent_size, Some(3));
        let spaces = resolve(&[("indent_size", "2")]);
        assert_eq!((spaces.indent_size, spaces.tab_width), (Some(2), Some(2)));
        let wrong = resolve(&[("indent_size", "0"), ("tab_width", "x"), ("end_of_line", "cr"), ("insert_final_newline", "yes")]);
        assert_eq!(wrong, EditorConfig::default(), "values the editor can't follow are left out");
        let large = resolve(&[("indent_size", "1000")]);
        assert_eq!(large.indent_size, None);
    }

    #[test]
    fn saving_trims_line_ends_and_adds_a_final_line_break() {
        assert_eq!(tidy("a  \nb\t\n  \nc ", true, false), "a\nb\n\nc");
        assert_eq!(tidy("a \r\nb\r\n", true, true), "a\r\nb\r\n", "CRLF stays");
        assert_eq!(tidy("a\r\nb", false, true), "a\r\nb\r\n", "the final break matches the file");
        assert_eq!(tidy("a\nb", false, true), "a\nb\n");
        assert_eq!(tidy("", true, true), "", "an empty file stays empty");
        assert_eq!(tidy("keep \u{a0}", true, false), "keep \u{a0}", "only spaces and tabs are trimmed");
        assert!(matches!(tidy("clean\n", true, true), Cow::Borrowed(_)), "a tidy file isn't copied");
    }
}
