//! Read-only source overview. Match named brace blocks using the editor's
//! language-aware delimiter map. Always account for text outside those blocks.
use super::{MAX_OUTPUT, bounded, escaped};
use crate::app::highlight;
use regex::Regex;
use std::{collections::BTreeMap, sync::LazyLock};

struct Block<'a> {
    body: &'a str,
    start: usize,
    end: usize,
}

#[derive(Default)]
struct Index<'a> {
    blocks: BTreeMap<String, Block<'a>>,
    order: Vec<String>,
    other: Vec<&'a str>,
}

fn index<'a>(file: &str, text: &'a str) -> Option<Index<'a>> {
    static DECL: LazyLock<Regex> = LazyLock::new(|| {
        Regex::new(
        r"^(?:(?:pub(?:\([^)]*\))?|export|default|async|unsafe|const|abstract|declare)\s+)*(fn|struct|enum|trait|mod|func|function\*?|class|interface|namespace)\s+(?:\([^)]*\)\s*)?([\w$]+)"
    ).unwrap()
    });
    if text.lines().count() > highlight::LINE_LIMIT
        || text
            .split_inclusive('\n')
            .any(|line| line.len() > highlight::LENGTH_LIMIT)
    {
        return None;
    }
    let pairs = highlight::brackets(file, text);
    let mut out = Index::default();
    let mut offset = 0;
    let mut previous = 0;
    let mut counts = BTreeMap::new();
    let mut depth = 0usize;
    for (i, line) in text.split_inclusive('\n').enumerate() {
        let start = offset;
        offset += line.len();
        if start < previous {
            continue;
        }
        let mut open = None;
        for (at, &pair) in pairs.range(start..offset) {
            if *at < pair {
                if depth == 0 && text.as_bytes()[*at] == b'{' {
                    open = Some((*at, pair));
                    break;
                }
                depth += 1;
            } else {
                depth = depth.saturating_sub(1);
            }
        }
        let Some((brace, end)) = open else { continue };
        let Some(caps) = DECL.captures(text[start..brace].trim_start()) else {
            // Skip anonymous blocks and unsupported containers as a whole.
            // Their contents remain in the unmatched text.
            depth = 1;
            for (at, &pair) in pairs.range(brace + 1..offset) {
                if *at < pair {
                    depth += 1;
                } else {
                    depth = depth.saturating_sub(1);
                }
            }
            continue;
        };
        let name = format!("{} {}", &caps[1], &caps[2]);
        let count = counts.entry(name.clone()).or_insert(0);
        *count += 1;
        let key = if *count == 1 {
            name
        } else {
            format!("{name} #{count}")
        };
        let body = &text[start..=end];
        out.other.push(&text[previous..start]);
        out.order.push(key.clone());
        out.blocks.insert(
            key,
            Block {
                body,
                start: i + 1,
                end: i + body.lines().count(),
            },
        );
        previous = end + 1;
    }
    out.other.push(&text[previous..]);
    Some(out)
}

// Collapse each one-sided declaration and its own line ending, retaining
// everything else on the same side of each surviving declaration.
fn gaps(index: &Index<'_>, other: &Index<'_>) -> Vec<String> {
    let mut gaps = Vec::new();
    let mut gap = index.other[0].to_owned();
    for (name, after) in index.order.iter().zip(index.other.iter().skip(1)) {
        if other.blocks.contains_key(name) {
            gaps.push(gap);
            gap = after.to_string();
        } else {
            gap.push_str(
                after
                    .strip_prefix("\r\n")
                    .or_else(|| after.strip_prefix('\n'))
                    .unwrap_or(after),
            );
        }
    }
    gaps.push(gap);
    gaps
}

pub(super) fn report(file: &str, old: &str, new: &str) -> String {
    let (Some(a), Some(b)) = (index(file, old), index(file, new)) else {
        return tr!("diff-structure-source-limit").into();
    };
    if a.blocks.is_empty() && b.blocks.is_empty() {
        return tr!("diff-structure-no-blocks").into();
    }
    let mut rows = String::new();
    // Compare relative order only among surviving names. Inserting a new block
    // at the top must not report every existing declaration as reordered.
    if a.order
        .iter()
        .filter(|k| b.blocks.contains_key(*k))
        .ne(b.order.iter().filter(|k| a.blocks.contains_key(*k)))
    {
        rows.push_str(tr!("diff-structure-order"));
        rows.push('\n');
    }
    // Compare gap boundaries as well as text. Moving an import across an
    // otherwise unchanged block must not appear to be a no-op.
    if gaps(&a, &b) != gaps(&b, &a) {
        rows.push_str(tr!("diff-structure-other"));
        rows.push('\n');
    }
    for name in b
        .order
        .iter()
        .chain(a.order.iter().filter(|n| !b.blocks.contains_key(*n)))
    {
        if rows.len() >= MAX_OUTPUT {
            break;
        }
        let left = a.blocks.get(name);
        let right = b.blocks.get(name);
        if left.map(|b| b.body) == right.map(|b| b.body) {
            continue;
        }
        for (sign, block) in [('-', left), ('+', right)] {
            if let Some(block) = block {
                escaped(
                    &mut rows,
                    &format!("{sign} {}-{}  {name}\n", block.start, block.end),
                );
            }
        }
    }
    if rows.is_empty() {
        return tr!("diff-structure-same-blocks").into();
    }
    bounded(tr!("diff-structure-blocks", changes = rows))
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn source_tracks_named_blocks_and_keeps_unclassified_changes_visible() {
        let old = "fn same() {}\nfn changed() {\n    let s = \"}\";\n}\n";
        let new = "// note\nfn changed() { work(); }\nfn same() {}\n";
        let text = report("main.rs", old, new);
        assert!(text.contains("- 2-4  fn changed") && text.contains("+ 2-2  fn changed"));
        assert!(!text.contains("fn same"));
        assert!(
            text.contains(tr!("diff-structure-order"))
                && text.contains(tr!("diff-structure-other"))
        );
    }
    #[test]
    fn unchanged_declarations_do_not_hide_an_import_moving_across_them() {
        let before = "fn run() {}\nuse lib::foo;\n";
        let after = "use lib::foo;\nfn run() {}\n";
        assert!(report("a.rs", before, after).contains(tr!("diff-structure-other")));
    }
    #[test]
    fn adding_a_declaration_keeps_unrelated_gaps_comparable() {
        for nl in ["\n", "\r\n"] {
            let before = format!("use foo;{nl}fn a() {{}}{nl}");
            let after = format!("use foo;{nl}fn b() {{}}{nl}fn a() {{}}{nl}");
            for (a, b) in [(&before, &after), (&after, &before)] {
                assert!(!report("x.rs", a, b).contains(tr!("diff-structure-other")));
            }
        }
        assert!(
            report("x.rs", "fn a() {}\n", "\n\nfn a() {}\nfn b() {}\n")
                .contains(tr!("diff-structure-other"))
        );
    }
    #[test]
    fn skips_comments_and_does_not_overwrite_repeated_names() {
        let js = "/*\nfunction hidden() {}\n*/\nfunction run() {}\nfunction run() {}\n";
        let idx = index("a.js", js).unwrap();
        assert_eq!(idx.order, ["function run", "function run #2"]);
        assert!(
            index("a.go", "func Run() {}\n")
                .unwrap()
                .blocks
                .contains_key("func Run")
        );
        assert!(
            index("a.ts", "export interface Rule { value: string }\n")
                .unwrap()
                .blocks
                .contains_key("interface Rule")
        );
    }
}
