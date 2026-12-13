//! Comparing two versions of a file for the diff views: hunks from Git's diff, the rows of the
//! inline and split views from the two texts, and which words changed within a replaced line.

use gitcraft_core::git::{DiffAlgorithm, DiffLine, DiffLineKind, DiffOptions, Whitespace};
use std::borrow::Cow;
use std::collections::HashMap;
use std::ops::Range;

#[derive(Clone)]
pub struct Hunk {
    pub header: String,
    /// Body lines; their positions match the patch builder in gitcraft-core's files.rs.
    pub lines: Vec<DiffLine>,
}

pub fn split_hunks(lines: &[DiffLine]) -> (Vec<DiffLine>, Vec<Hunk>) {
    let mut pre = Vec::new();
    let mut hunks: Vec<Hunk> = Vec::new();
    for l in lines {
        match (&l.kind, hunks.last_mut()) {
            (DiffLineKind::Hunk, _) => hunks.push(Hunk { header: l.text.clone(), lines: Vec::new() }),
            (_, Some(h)) => h.lines.push(l.clone()),
            (_, None) => pre.push(l.clone()),
        }
    }
    (pre, hunks)
}

/// Removed lines paired with the added lines that replace them, when the counts match.
pub fn replacement_lines(lines: &[DiffLine]) -> HashMap<usize, usize> {
    let mut pairs = HashMap::new();
    let mut start = 0;
    while start < lines.len() {
        if lines[start].kind != DiffLineKind::Removed {
            start += 1;
            continue;
        }
        let mut added = start;
        while added < lines.len() && lines[added].kind == DiffLineKind::Removed {
            added += 1;
        }
        let mut end = added;
        while end < lines.len() && lines[end].kind == DiffLineKind::Added {
            end += 1;
        }
        if added - start == end - added {
            for i in 0..added - start {
                pairs.insert(start + i, added + i);
                pairs.insert(added + i, start + i);
            }
        }
        start = end.max(start + 1);
    }
    pairs
}

fn tokens(text: &str) -> Vec<Range<usize>> {
    let mut out = Vec::new();
    let mut chars = text.char_indices().peekable();
    while let Some((i, ch)) = chars.next() {
        let word = |c: char| c.is_alphanumeric() || c == '_';
        let mut end = i + ch.len_utf8();
        if word(ch) {
            while let Some(&(j, c)) = chars.peek().filter(|(_, c)| word(*c)) {
                end = j + c.len_utf8();
                chars.next();
            }
        } else if ch.is_whitespace() {
            while let Some(&(j, c)) = chars.peek().filter(|(_, c)| c.is_whitespace()) {
                end = j + c.len_utf8();
                chars.next();
            }
        }
        out.push(i..end);
    }
    out
}

/// The changed words of `line` compared with `other` (byte ranges), when the lines are similar
/// enough for that to read well.
pub fn changed_words(line: &str, other: &str) -> Option<Vec<Range<usize>>> {
    if line == other || line.len() > 1000 || other.len() > 1000 {
        return None;
    }
    let words = tokens(line);
    let compare = tokens(other);
    if words.len() > 100 || compare.len() > 100 {
        return None;
    }
    let (a_n, b_n) = (words.len(), compare.len());
    let stride = b_n + 1;
    let mut score = vec![0u8; (a_n + 1) * stride];
    for a in (0..a_n).rev() {
        for b in (0..b_n).rev() {
            let cell = a * stride + b;
            score[cell] = if line[words[a].clone()] == other[compare[b].clone()] { 1 + score[cell + stride + 1] } else { score[cell + stride].max(score[cell + 1]) };
        }
    }
    if (score[0] as usize) * 3 < a_n.max(b_n) {
        return None;
    }
    let mut changed = vec![true; a_n];
    let (mut a, mut b) = (0, 0);
    while a < a_n && b < b_n {
        if line[words[a].clone()] == other[compare[b].clone()] {
            changed[a] = false;
            a += 1;
            b += 1;
        } else if score[(a + 1) * stride + b] >= score[a * stride + b + 1] {
            a += 1;
        } else {
            b += 1;
        }
    }
    Some(words.into_iter().zip(changed).filter(|(_, c)| *c).map(|(r, _)| r).collect())
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum RowKind {
    Same,
    Removed,
    Added,
}

/// One row of the inline view: old and new line numbers (1-based) and which text it shows.
#[derive(Clone, Debug)]
pub struct Row {
    pub kind: RowKind,
    pub old: Option<usize>,
    pub new: Option<usize>,
    /// The other side's line it replaces, for word marks: (old index, new index).
    pub pair: Option<(usize, usize)>,
}

/// One row of the split view.
#[derive(Clone, Debug)]
pub struct SplitRow {
    pub left: Option<usize>,
    pub right: Option<usize>,
    pub changed: bool,
}

/// Rows in the split comparison occupied by each side of a changed block.
#[derive(Default)]
pub struct SplitIndex {
    pub lines: [SplitLines; 2],
    pub marks: [Vec<Range<usize>>; 2],
    pub changed: [Vec<bool>; 2],
}

/// Each start maps a consecutive run of document lines to the combined diff rows.
/// Equal files need just one entry per side, regardless of their length.
#[derive(Default)]
pub struct SplitLines {
    runs: Vec<(usize, usize)>,
    len: usize,
}

impl SplitLines {
    fn push(&mut self, row: usize) {
        if self.runs.last().is_none_or(|&(line, start)| start + self.len - line != row) {
            self.runs.push((self.len, row));
        }
        self.len += 1;
    }

    /// How many document lines the comparison covers.
    pub fn lines(&self) -> usize {
        self.len
    }

    pub fn row(&self, line: usize) -> Option<usize> {
        if line >= self.len {
            return None;
        }
        let at = self.runs.partition_point(|&(start, _)| start <= line) - 1;
        let (start, row) = self.runs[at];
        Some(row + line - start)
    }

    /// Returns the first document line on or after the given split row, and whether it matches.
    pub fn line_at_or_after(&self, row: usize) -> Option<(usize, bool)> {
        let next = self.runs.partition_point(|&(_, start)| start <= row);
        if let Some(&(line, start)) = next.checked_sub(1).and_then(|i| self.runs.get(i)) {
            let candidate = line + row - start;
            let end = self.runs.get(next).map_or(self.len, |&(line, _)| line);
            if candidate < end {
                return Some((candidate, true));
            }
        }
        self.runs.get(next).map(|&(line, _)| (line, false))
    }
}

impl SplitIndex {
    fn new(rows: &[SplitRow]) -> Self {
        let mut index = Self::default();
        for (row, pair) in rows.iter().enumerate() {
            for (side, line) in [pair.left, pair.right].into_iter().enumerate() {
                if line.is_some() {
                    index.lines[side].push(row);
                    index.changed[side].push(pair.changed);
                    if pair.changed {
                        let marks = &mut index.marks[side];
                        if let Some(last) = marks.last_mut().filter(|last| last.end == row) {
                            last.end += 1;
                        } else {
                            marks.push(row..row + 1);
                        }
                    }
                }
            }
        }
        index
    }
}

pub struct Comparison {
    pub old: Vec<String>,
    pub new: Vec<String>,
    pub rows: Vec<Row>,
    pub split: Vec<SplitRow>,
    pub split_index: SplitIndex,
    pub longest: [usize; 2],
    /// Rows (inline) where a block of changes starts.
    pub changes: Vec<usize>,
    pub split_changes: Vec<usize>,
    pub added: usize,
    pub removed: usize,
    /// The old and new text's line breaks, when they are all that changed: the lines then
    /// compare as unchanged, and the view says so once instead.
    pub line_endings: Option<[LineBreaks; 2]>,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum LineBreaks {
    Lf,
    Crlf,
    Mixed,
}

impl LineBreaks {
    fn of(text: &str) -> Self {
        let breaks = text.bytes().filter(|&byte| byte == b'\n').count();
        match text.matches("\r\n").count() {
            0 => Self::Lf,
            crlf if crlf == breaks => Self::Crlf,
            _ => Self::Mixed,
        }
    }

    /// The key a message selects its wording by.
    pub fn key(self) -> &'static str {
        match self {
            Self::Lf => "lf",
            Self::Crlf => "crlf",
            Self::Mixed => "mixed",
        }
    }
}

/// The diff options the Inline and Split views match lines by, the same as Git's hunks.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Hash)]
pub struct Matching {
    pub whitespace: Whitespace,
    pub algorithm: DiffAlgorithm,
}

impl Matching {
    pub fn of(options: &DiffOptions) -> Self {
        Self { whitespace: options.whitespace, algorithm: options.algorithm }
    }

    /// The nearest of `similar`'s algorithms: its Myers finds a shortest edit like Git's Minimal,
    /// and Patience is what Git's Histogram extends.
    fn algorithm(self) -> similar::Algorithm {
        match self.algorithm {
            DiffAlgorithm::Configured | DiffAlgorithm::Myers | DiffAlgorithm::Minimal => similar::Algorithm::Myers,
            DiffAlgorithm::Patience | DiffAlgorithm::Histogram => similar::Algorithm::Patience,
        }
    }
}

/// What of `line` counts when whitespace changes are left out, as Git's options compare it.
fn whitespace_key(line: &str, whitespace: Whitespace) -> Cow<'_, str> {
    let space = |c: char| matches!(c, ' ' | '\t' | '\r' | '\n');
    match whitespace {
        Whitespace::Exact => Cow::Borrowed(line),
        Whitespace::LineEnd => Cow::Borrowed(line.trim_end_matches(space)),
        // A run of whitespace counts as one space, and whitespace at the end as none.
        Whitespace::Amount => {
            let line = line.trim_end_matches(space);
            if !line.contains(|c: char| space(c) && c != ' ') && !line.contains("  ") {
                return Cow::Borrowed(line);
            }
            let mut key = String::with_capacity(line.len());
            for (index, word) in line.split(space).enumerate() {
                if index > 0 && !key.ends_with(' ') {
                    key.push(' ');
                }
                key.push_str(word);
            }
            Cow::Owned(key)
        }
        Whitespace::All => {
            if line.contains(space) { Cow::Owned(line.split(space).collect()) } else { Cow::Borrowed(line) }
        }
    }
}

/// A text's lines as shown, and the keys they are compared by. A last line without a line
/// break compares unlike the same line with one, so adding or removing the final newline shows
/// as a change (`str::lines` gives the same lines either way).
fn keyed_lines(text: &str, whitespace: Whitespace, normalize_crlf: bool) -> (Vec<String>, Vec<String>) {
    let (mut shown, mut keys) = (Vec::new(), Vec::new());
    for raw in text.split_inclusive('\n') {
        let ended = raw.ends_with('\n');
        let line = raw.strip_suffix('\n').map_or(raw, |l| l.strip_suffix('\r').unwrap_or(l));
        let key = whitespace_key(line, whitespace);
        // Exact comparison also tells CRLF from LF line breaks (the shown text has neither); a
        // CR is whitespace at the end of the line to the other options, as it is to Git.
        let crlf = ended && raw.ends_with("\r\n") && whitespace == Whitespace::Exact && !normalize_crlf;
        keys.push(if !ended { format!("{key}\0no newline") } else if crlf { format!("{key}\0crlf") } else { key.into_owned() });
        shown.push(line.to_owned());
    }
    (shown, keys)
}

#[cfg(test)]
pub fn compare(old: &str, new: &str, ignore_ws: bool) -> Comparison {
    let whitespace = if ignore_ws { Whitespace::All } else { Whitespace::Exact };
    compare_worktree(old, new, Matching { whitespace, ..Matching::default() }, false)
}

pub fn compare_worktree(old: &str, new: &str, matching: Matching, normalize_worktree_crlf: bool) -> Comparison {
    let (old_lines, a) = keyed_lines(old, matching.whitespace, false);
    let (new_lines, mut b) = keyed_lines(new, matching.whitespace, normalize_worktree_crlf);
    // Only CRLF and LF apart, every line would show as changed: compare without them and say so.
    // Compare displayed lines so a NUL in the input cannot be mistaken for a marker.
    let line_endings = (a != b && old_lines == new_lines && old.ends_with('\n') == new.ends_with('\n'))
        .then(|| [LineBreaks::of(old), if normalize_worktree_crlf { LineBreaks::Lf } else { LineBreaks::of(new) }]);
    if line_endings.is_some() {
        b.clone_from(&a);
    }
    let ops = similar::capture_diff_slices_deadline(matching.algorithm(), &a, &b, Some(std::time::Instant::now() + std::time::Duration::from_secs(2)));
    let mut rows = Vec::new();
    let mut split = Vec::new();
    let mut changes = Vec::new();
    let mut split_changes = Vec::new();
    let (mut added, mut removed) = (0, 0);
    for op in ops {
        use similar::DiffOp;
        match op {
            DiffOp::Equal { old_index, new_index, len } => {
                for k in 0..len {
                    rows.push(Row { kind: RowKind::Same, old: Some(old_index + k), new: Some(new_index + k), pair: None });
                    split.push(SplitRow { left: Some(old_index + k), right: Some(new_index + k), changed: false });
                }
            }
            DiffOp::Delete { old_index, old_len, .. } => {
                changes.push(rows.len());
                split_changes.push(split.len());
                removed += old_len;
                for k in 0..old_len {
                    rows.push(Row { kind: RowKind::Removed, old: Some(old_index + k), new: None, pair: None });
                    split.push(SplitRow { left: Some(old_index + k), right: None, changed: true });
                }
            }
            DiffOp::Insert { new_index, new_len, .. } => {
                changes.push(rows.len());
                split_changes.push(split.len());
                added += new_len;
                for k in 0..new_len {
                    rows.push(Row { kind: RowKind::Added, old: None, new: Some(new_index + k), pair: None });
                    split.push(SplitRow { left: None, right: Some(new_index + k), changed: true });
                }
            }
            DiffOp::Replace { old_index, old_len, new_index, new_len } => {
                changes.push(rows.len());
                split_changes.push(split.len());
                removed += old_len;
                added += new_len;
                let paired = old_len == new_len;
                for k in 0..old_len {
                    rows.push(Row { kind: RowKind::Removed, old: Some(old_index + k), new: None, pair: paired.then_some((old_index + k, new_index + k)) });
                }
                for k in 0..new_len {
                    rows.push(Row { kind: RowKind::Added, old: None, new: Some(new_index + k), pair: paired.then_some((old_index + k, new_index + k)) });
                }
                for k in 0..old_len.max(new_len) {
                    split.push(SplitRow { left: (k < old_len).then_some(old_index + k), right: (k < new_len).then_some(new_index + k), changed: true });
                }
            }
        }
    }
    let split_index = SplitIndex::new(&split);
    let longest = [&old_lines, &new_lines].map(|lines| lines.iter().map(String::len).max().unwrap_or(0));
    Comparison { old: old_lines, new: new_lines, rows, split, split_index, longest, changes, split_changes, added, removed, line_endings }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_change_of_line_endings_alone_shows_every_line_unchanged() {
        let crlf = "one\r\ntwo\r\nthree\r\n";
        let lf = "one\ntwo\nthree\n";
        let only = compare(crlf, lf, false);
        assert_eq!(only.line_endings, Some([LineBreaks::Crlf, LineBreaks::Lf]));
        assert_eq!((only.added, only.removed), (0, 0));
        assert!(only.changes.is_empty() && only.split.iter().all(|row| !row.changed));
        let mixed = compare("one\r\ntwo\nthree\r\n", crlf, false);
        assert_eq!(mixed.line_endings, Some([LineBreaks::Mixed, LineBreaks::Crlf]));

        let edited = compare(crlf, "one\ntwo!\nthree\n", false);
        assert_eq!(edited.line_endings, None, "with a real change, lines show as before");
        assert_eq!((edited.added, edited.removed), (3, 3));
        assert_eq!(compare("a\0crlf\n", "a\n", false).line_endings, None);
        assert_eq!(compare_worktree(crlf, crlf, Matching::default(), true).line_endings, Some([LineBreaks::Crlf, LineBreaks::Lf]));
        assert_eq!(compare(crlf, crlf, false).line_endings, None, "nothing changed");
        assert_eq!(compare("a\r\nb", "a\nb\n", false).line_endings, None, "a final line break added is a change");
        assert_eq!(compare(lf, crlf, false).line_endings, Some([LineBreaks::Lf, LineBreaks::Crlf]));
        assert_eq!(compare(crlf, lf, true).line_endings, None, "Ignore Whitespace already ignores them");
        assert_eq!(compare_worktree(lf, crlf, Matching::default(), true).line_endings, None, "nor when Git normalizes the working copy");
    }

    #[test]
    fn normalized_worktree_breaks_keep_unchanged_context() {
        let old = "first\nold\nlast\n";
        let working = "first\r\nnew\r\nlast\r\n";
        let normalized = compare_worktree(old, working, Matching::default(), true);
        assert_eq!((normalized.added, normalized.removed), (1, 1));
        assert_eq!(normalized.split.iter().map(|row| row.changed).collect::<Vec<_>>(), [false, true, false]);
        let exact = compare(old, working, false);
        assert_eq!((exact.added, exact.removed), (3, 3));
    }

    fn line(kind: DiffLineKind, text: &str) -> DiffLine {
        DiffLine { kind, old_no: None, new_no: None, text: text.into() }
    }

    #[test]
    fn replaced_lines_pair_up_only_when_counts_match() {
        let l = [line(DiffLineKind::Context, "a"), line(DiffLineKind::Removed, "b"), line(DiffLineKind::Added, "c"), line(DiffLineKind::Removed, "d"), line(DiffLineKind::Added, "e"), line(DiffLineKind::Added, "f")];
        let p = replacement_lines(&l);
        assert_eq!(p.get(&1), Some(&2));
        assert!(!p.contains_key(&3));
    }

    #[test]
    fn words_that_changed() {
        let marks = changed_words("let total = sum(a, b);", "let total = add(a, b);").unwrap();
        assert_eq!(marks.len(), 1);
        assert_eq!(&"let total = sum(a, b);"[marks[0].clone()], "sum");
        assert!(changed_words("completely", "different words here").is_none());
    }

    #[test]
    fn comparisons_count_and_align() {
        let c = compare("a\nb\nc\n", "a\nB\nc\nd\n", false);
        assert_eq!((c.added, c.removed), (2, 1));
        assert_eq!(c.split.len(), 4);
        assert_eq!(c.changes.len(), 2);
        let ws = compare("  a\n", "a\n", true);
        assert_eq!(ws.added + ws.removed, 0);
    }

    #[test]
    fn each_whitespace_option_matches_lines_as_git_does() {
        let changed = |old: &str, new: &str, whitespace: Whitespace| {
            let c = compare_worktree(old, new, Matching { whitespace, ..Matching::default() }, false);
            c.added + c.removed
        };
        // Trailing spaces, a CRLF line break, other indentation and spacing, indentation added,
        // a space inside a word.
        let cases = [("a\n", "a  \n"), ("a\n", "a\r\n"), ("  a b\n", "\ta  b\n"), ("a\n", "  a\n"), ("ab\n", "a b\n")];
        let expect = [
            // Exact detects a pure LF/CRLF conversion via the file-level notice instead.
            (Whitespace::Exact, [2, 0, 2, 2, 2]),
            (Whitespace::LineEnd, [0, 0, 2, 2, 2]),
            (Whitespace::Amount, [0, 0, 0, 2, 2]),
            (Whitespace::All, [0, 0, 0, 0, 0]),
        ];
        for (whitespace, counts) in expect {
            assert_eq!(changed("a\x0bb\n", "ab\n", whitespace), 2);
            assert_eq!(changed("a\u{a0}\n", "a\n", whitespace), 2);
            assert_eq!(changed("a\u{a0}b\n", "a b\n", whitespace), 2);
            for ((old, new), count) in cases.iter().zip(counts) {
                assert_eq!(changed(old, new, whitespace), count, "{old:?} -> {new:?} with {whitespace:?}");
            }
        }
        assert_eq!(whitespace_key("a  b \t", Whitespace::Amount), "a b");
        assert!(matches!(whitespace_key("a b", Whitespace::Amount), Cow::Borrowed(_)), "a line without runs of whitespace isn't copied");
    }

    #[test]
    fn every_algorithm_compares_the_same_texts() {
        let (old, new) = ("a\nb\nc\nd\n", "a\nc\nb\nd\ne\n");
        for algorithm in [DiffAlgorithm::Configured, DiffAlgorithm::Myers, DiffAlgorithm::Minimal, DiffAlgorithm::Patience, DiffAlgorithm::Histogram] {
            let c = compare_worktree(old, new, Matching { algorithm, ..Matching::default() }, false);
            assert_eq!((c.old.len(), c.new.len()), (4, 5), "{algorithm:?}");
            assert!(c.added >= 2 && c.removed >= 1, "{algorithm:?}");
        }
    }

    #[test]
    fn the_final_newline_counts_both_ways() {
        for (old, new) in [("a\nb\n", "a\nb"), ("a\nb", "a\nb\n")] {
            for ws in [false, true] {
                let c = compare(old, new, ws);
                assert_eq!((c.added, c.removed), (1, 1), "{old:?} -> {new:?}, ignore whitespace {ws}");
                assert_eq!(c.new.last().map(String::as_str), Some("b"), "the line shows without its break");
            }
        }
        let same = compare("a\r\nb\r\n", "a\r\nb\r\n", false);
        assert_eq!(same.added + same.removed, 0);
        assert_eq!(same.old, ["a", "b"]);
    }
}
