//! Read-only structural comparisons. No changes to Git's patch or displayed row indexes.
mod source;
use serde_json::Value;
use std::fmt::Write;

pub(super) const MAX_INPUT: usize = 1024 * 1024;
const MAX_OUTPUT: usize = 64 * 1024;

// Render non-ASCII code points as JSON escapes in both pointers and values.
// This also distinguishes invisible and confusable characters from literal escapes.
fn row(out: &mut String, sign: char, path: &str, value: &Value) {
    let line = format!("{sign} {}  {value}\n", Value::String(path.to_owned()));
    escaped(out, &line);
}

fn escaped(out: &mut String, line: &str) {
    for ch in line.chars() {
        if out.len() >= MAX_OUTPUT {
            break;
        }
        if ch.is_ascii_graphic() || matches!(ch, ' ' | '\n') {
            out.push(ch);
        } else {
            for unit in ch.encode_utf16(&mut [0; 2]) {
                let _ = write!(out, "\\u{unit:04x}");
            }
        }
    }
}

fn visit(left: Option<&Value>, right: Option<&Value>, path: &mut String, out: &mut String) {
    if out.len() >= MAX_OUTPUT {
        return;
    }
    let mut child = |key: &str, a, b| {
        let len = path.len();
        path.push('/');
        path.push_str(&key.replace('~', "~0").replace('/', "~1"));
        visit(a, b, path, out);
        path.truncate(len);
    };
    match (left, right) {
        (Some(Value::Object(a)), Some(Value::Object(b))) => {
            for (k, v) in a {
                child(k, Some(v), b.get(k));
            }
            for (k, v) in b {
                if !a.contains_key(k) {
                    child(k, None, Some(v));
                }
            }
        }
        (Some(Value::Array(a)), Some(Value::Array(b))) => {
            for i in 0..a.len().max(b.len()) {
                child(&i.to_string(), a.get(i), b.get(i));
            }
        }
        _ if left != right => {
            if let Some(v) = left {
                row(out, '-', path, v);
            }
            if let Some(v) = right {
                row(out, '+', path, v);
            }
        }
        _ => {}
    }
}

#[derive(Clone, Copy, PartialEq)]
pub(super) enum Format {
    Json,
    Lines,
    Toml,
    Source,
}

pub(super) fn format(file: &str) -> Option<Format> {
    match file.rsplit_once('.')?.1.to_ascii_lowercase().as_str() {
        "json" => Some(Format::Json),
        "jsonl" | "ndjson" => Some(Format::Lines),
        "toml" => Some(Format::Toml),
        "rs" | "go" | "js" | "mjs" | "ts" => Some(Format::Source),
        _ => None,
    }
}

impl Format {
    pub(super) fn label(self) -> &'static str {
        match self {
            Self::Json => tr!("diff-json-compare"),
            Self::Toml => tr!("diff-compare-toml"),
            Self::Lines => tr!("diff-compare-json-lines"),
            Self::Source => tr!("diff-compare-blocks"),
        }
    }
}

fn toml(old: &str, new: &str) -> String {
    use gitcraft_core::toml_compare::{Problem, entries};
    let (a, b) = match (entries(old), entries(new)) {
        (Ok(a), Ok(b)) => (a, b),
        (Err(Problem::Limit), _) | (_, Err(Problem::Limit)) => {
            return tr!("diff-toml-limit").into();
        }
        _ => return tr!("diff-toml-invalid").into(),
    };
    let mut rows = String::new();
    for path in a.keys().chain(b.keys().filter(|k| !a.contains_key(*k))) {
        if rows.len() >= MAX_OUTPUT {
            break;
        }
        let left = a.get(path);
        let right = b.get(path);
        if left == right {
            continue;
        }
        for (sign, value) in [('-', left), ('+', right)] {
            if let Some(value) = value {
                escaped(&mut rows, &format!("{sign} {path}  {value}\n"));
            }
        }
    }
    if rows.is_empty() {
        return tr!("diff-toml-same").into();
    }
    bounded(tr!("diff-toml-result", changes = rows))
}

pub(super) fn compare(kind: Format, file: &str, old: &str, new: &str) -> String {
    if old.len().max(new.len()) > MAX_INPUT {
        return tr!("diff-structure-limit").into();
    }
    match kind {
        Format::Source => return source::report(file, old, new),
        Format::Toml => return toml(old, new),
        _ => {}
    }
    let parse = |s: &str| -> serde_json::Result<Value> {
        if kind == Format::Lines {
            s.lines()
                .map(serde_json::from_str)
                .collect::<Result<Vec<_>, _>>()
                .map(Value::Array)
        } else {
            serde_json::from_str(s)
        }
    };
    let (Ok(a), Ok(b)) = (parse(old), parse(new)) else {
        return if kind == Format::Lines {
            tr!("diff-json-lines-invalid")
        } else {
            tr!("diff-json-invalid")
        }
        .into();
    };
    let mut output = String::new();
    visit(Some(&a), Some(&b), &mut String::new(), &mut output);
    if output.is_empty() {
        return tr!("diff-json-same").into();
    }
    if kind == Format::Lines {
        bounded(tr!("diff-json-lines-result", changes = output))
    } else {
        bounded(tr!("diff-json-result", changes = output))
    }
}

fn bounded(mut report: String) -> String {
    if report.len() > MAX_OUTPUT {
        let notice = tr!("diff-json-shortened");
        let budget = MAX_OUTPUT.saturating_sub(notice.len());
        report.truncate(report.floor_char_boundary(budget));
        report.push_str(notice);
    }
    report
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn pointers_escape_keys_and_distinguish_missing_from_null() {
        let a = serde_json::json!({"a/b~":[1,2],"x":null});
        let b = serde_json::json!({"a/b~":[1,3]});
        let mut out = String::new();
        visit(Some(&a), Some(&b), &mut String::new(), &mut out);
        assert!(out.contains("- \"/a~1b~0/1\"  2"));
        assert!(out.contains("+ \"/a~1b~0/1\"  3"));
        assert!(out.contains("- \"/x\"  null"));
        assert_eq!(out.lines().count(), 3);
    }
    #[test]
    fn shortened_report_includes_the_notice_in_its_budget() {
        let input = serde_json::to_string(&"\u{e9}".repeat(40000)).unwrap();
        let report = compare(Format::Json, "a.json", &input, "null");
        assert!(report.len() <= MAX_OUTPUT);
        assert!(report.ends_with(tr!("diff-json-shortened")));
    }
    #[test]
    fn paths_and_values_expose_invisible_and_confusable_characters() {
        let mut out = String::new();
        row(
            &mut out,
            '+',
            "/a\u{200b}",
            &serde_json::json!("\u{430}\u{202e}\u{1f600}"),
        );
        assert_eq!(out, "+ \"/a\\u200b\"  \"\\u0430\\u202e\\ud83d\\ude00\"\n");
    }
    #[test]
    fn compare_structured_formats() {
        let output = compare(
            Format::Lines,
            "a.ndjson",
            "{}\n{\"a\":1}\n",
            "{}\n{\"a\":2}\n",
        );
        assert!(output.contains("+ \"/1/a\"  2"));
        assert_eq!(
            compare(Format::Lines, "a.jsonl", "{}\n\n", "{}"),
            tr!("diff-json-lines-invalid")
        );
        let output = toml("[app]\nname='old'\nv=2", "app = { v = 2, name = 'new' }");
        assert!(output.contains("- [\"app\"][\"name\"]  \"old\""));
        assert!(!output.contains("[\"v\"]"));
        assert_eq!(toml("a=1", "a=1 # comment"), tr!("diff-toml-same"));
        assert_eq!(toml("[", ""), tr!("diff-toml-invalid"));
    }
    #[test]
    fn key_order_is_not_a_change() {
        let a = serde_json::json!({"a":1,"b":true});
        let b = serde_json::json!({"b":true,"a":1});
        let mut out = String::new();
        visit(Some(&a), Some(&b), &mut String::new(), &mut out);
        assert!(out.is_empty());
    }
}
