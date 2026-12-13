//! Read-only JSON value comparison. No changes to Git's patch or displayed row indexes.
use serde_json::Value;
use std::fmt::Write;

const MAX_INPUT: usize = 1024 * 1024;
const MAX_OUTPUT: usize = 64 * 1024;

// Render non-ASCII code points as JSON escapes in both pointers and values.
// This also distinguishes invisible and confusable characters from literal escapes.
fn row(out: &mut String, sign: char, path: &str, value: &Value) {
    let line = format!("{sign} {}  {value}\n", Value::String(path.to_owned()));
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

pub(super) fn compare(old: &str, new: &str) -> String {
    if old.len().max(new.len()) > MAX_INPUT {
        return tr!("diff-json-limit").into();
    }
    let (Ok(a), Ok(b)) = (
        serde_json::from_str::<Value>(old),
        serde_json::from_str::<Value>(new),
    ) else {
        return tr!("diff-json-invalid").into();
    };
    let mut output = String::new();
    visit(Some(&a), Some(&b), &mut String::new(), &mut output);
    if output.is_empty() {
        return tr!("diff-json-same").into();
    }
    let mut report = tr!("diff-json-result", changes = output);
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
        let report = compare(&input, "null");
        assert!(report.len() <= MAX_OUTPUT);
        assert!(report.ends_with(tr!("diff-json-shortened")));
    }
    #[test]
    fn paths_and_values_expose_invisible_and_confusable_characters() {
        let mut out = String::new();
        row(&mut out, '+', "/a\u{200b}", &serde_json::json!("\u{430}\u{202e}\u{1f600}"));
        assert_eq!(out, "+ \"/a\\u200b\"  \"\\u0430\\u202e\\ud83d\\ude00\"\n");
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
