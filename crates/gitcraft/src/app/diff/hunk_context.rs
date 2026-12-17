//! Unchanged lines around the hunks of the Hunk view, shown on request: more above a hunk, or
//! more after the last one. They are for reading only: the hunks Git made, which staging and
//! line picking use, stay as they are.

use crate::app::highlight::{self, Runs};
use gitcraft_core::git::{DiffLine, DiffLineKind};
use std::collections::HashMap;
use std::ops::RangeInclusive;
use std::sync::Arc;

/// Lines one click shows.
pub const STEP: usize = 20;

/// Unchanged lines that Git left out of the diff, by their line numbers in the new version.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Gap {
    /// The first line's number (from 1).
    pub first: usize,
    pub len: usize,
    /// The old version's number of a line here, less its new number.
    pub old_minus_new: isize,
}

impl Gap {
    /// The last `count` lines of the gap, the ones nearest the hunk below it.
    pub fn last(&self, count: usize) -> RangeInclusive<usize> {
        let count = count.min(self.len);
        self.first + self.len - count..=self.first + self.len - 1
    }

    /// The first `count` lines of the gap.
    pub fn first(&self, count: usize) -> RangeInclusive<usize> {
        self.first..=self.first + count.min(self.len) - 1
    }
}

/// Where a hunk is in each version, from its header `@@ -a,b +c,d @@`: the first line at or
/// after it and the last line in or before it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Span {
    old: (usize, usize),
    new: (usize, usize),
}

fn span(header: &str) -> Option<Span> {
    let mut parts = header.strip_prefix("@@ ")?.split(' ');
    let side = |part: Option<&str>, sign: char| -> Option<(usize, usize)> {
        let (start, count) = match part?.strip_prefix(sign)?.split_once(',') {
            Some((start, count)) => (start.parse().ok()?, count.parse().ok()?),
            None => (part?[1..].parse().ok()?, 1),
        };
        // An empty side sits after line `start`.
        Some(if count == 0 { (start + 1, start) } else { (start, start + count - 1) })
    };
    Some(Span { old: side(parts.next(), '-')?, new: side(parts.next(), '+')? })
}

/// The gap above each hunk and the one after the last, for a new version of `new_lines` lines.
/// `None` if a header can't be read.
pub fn gaps<'a>(headers: impl Iterator<Item = &'a str>, new_lines: usize) -> Option<(Vec<Gap>, Gap)> {
    let mut above = Vec::new();
    let mut last = Span { old: (1, 0), new: (1, 0) };
    for header in headers {
        let here = span(header)?;
        let first = last.new.1 + 1;
        above.push(Gap { first, len: here.new.0.saturating_sub(first), old_minus_new: here.old.0 as isize - here.new.0 as isize });
        last = here;
    }
    let first = last.new.1 + 1;
    let tail = Gap { first, len: (new_lines + 1).saturating_sub(first), old_minus_new: last.old.1 as isize - last.new.1 as isize };
    Some((above, tail))
}

/// A clean filter can insert or remove lines. Expand raw context only if both
/// the total line delta and Git's new-side anchors agree with the displayed text.
pub fn aligned(old: &str, new: &str, lines: &[DiffLine]) -> bool {
    let mut expected = old.lines().count() as isize;
    let mut source = new.lines().enumerate();
    for line in lines {
        match line.kind {
            DiffLineKind::Added => expected += 1,
            DiffLineKind::Removed => expected -= 1,
            DiffLineKind::Limit => return false,
            _ => {}
        }
        if let Some(number) = line.new_no {
            let Some((index, text)) = source.find(|(i, _)| i + 1 >= number) else {return false};
            if index + 1 != number || text != line.text {return false;}
        }
    }
    expected == new.lines().count() as isize
}

#[test]
fn raw_context_with_shifted_git_coordinates_is_not_expanded() {
    let diff = gitcraft_core::git::parse_diff("@@ -2 +2 @@\n-before\n+after\n");
    assert!(aligned("same\nbefore\n", "same\nafter\n", &diff));
    assert!(!aligned("same\nbefore\n", "generated\nsame\nafter\n", &diff));
    assert!(!aligned("same\nbefore\n", "after\nsame\n", &diff));
}

/// The new version's lines, found once for each diff.
pub struct Text {
    starts: Vec<usize>,
}

impl Text {
    pub fn new(text: &str) -> Self {
        let mut starts = vec![0];
        starts.extend(text.bytes().enumerate().filter(|&(at, byte)| byte == b'\n' && at + 1 < text.len()).map(|(at, _)| at + 1));
        if text.is_empty() {
            starts.clear();
        }
        Self { starts }
    }

    pub fn len(&self) -> usize {
        self.starts.len()
    }

    /// Line `number` (from 1) of `text`, without its line break.
    pub fn line<'a>(&self, text: &'a str, number: usize) -> &'a str {
        let start = self.starts[number - 1];
        let end = self.starts.get(number).map_or(text.len(), |&end| end);
        text[start..end].trim_end_matches('\n').trim_end_matches('\r')
    }
}

/// Colours for dark or light, of these lines.
pub type Colours = (bool, Vec<RangeInclusive<usize>>, u64);

/// What the Hunk view shows besides the hunks, for one diff.
#[derive(Default)]
pub struct HunkContext {
    generation: Option<u64>,
    /// Lines shown above each hunk, by hunk.
    pub above: HashMap<usize, usize>,
    /// Lines shown after the last hunk.
    pub tail: usize,
    pub text: Option<Arc<Text>>,
    /// Colours of the lines shown, by new line number, and what they are for: dark, the lines.
    pub runs: Arc<HashMap<usize, Runs>>,
    pub coloured: Option<Colours>,
    /// The colours being worked out.
    pub colouring: Option<Colours>,
}

impl HunkContext {
    pub fn current_runs(&self, dark: bool, revision: u64) -> Option<Arc<HashMap<usize, Runs>>> {
        let (mode, _, colors) = self.coloured.as_ref()?;
        (*mode == dark && *colors == revision).then(|| self.runs.clone())
    }

    /// Start over for a new diff, and find the lines of its new version once.
    pub fn sync(&mut self, generation: u64, text: Option<&str>) {
        if self.generation != Some(generation) {
            *self = Self { generation: Some(generation), text: text.map(|text| Arc::new(Text::new(text))), ..Self::default() };
        }
    }

    pub fn generation(&self) -> Option<u64> {
        self.generation
    }

    /// The new line numbers shown above each hunk and after the last, in order.
    pub fn ranges(&self, gaps: &[Gap], tail: &Gap) -> Vec<RangeInclusive<usize>> {
        let mut ranges: Vec<_> = gaps
            .iter()
            .enumerate()
            .filter_map(|(hunk, gap)| self.above.get(&hunk).filter(|&&count| count > 0 && gap.len > 0).map(|&count| gap.last(count)))
            .collect();
        if self.tail > 0 && tail.len > 0 {
            ranges.push(tail.first(self.tail));
        }
        ranges
    }
}

/// Unchanged diff lines for new lines `range`.
pub fn lines(text: &str, lines: &Text, gap: &Gap, range: RangeInclusive<usize>) -> Vec<DiffLine> {
    range
        .filter(|&number| number <= lines.len())
        .map(|number| DiffLine {
            kind: DiffLineKind::Context,
            old_no: Some((number as isize + gap.old_minus_new) as usize),
            new_no: Some(number),
            text: lines.line(text, number).to_owned(),
        })
        .collect()
}

/// Colours for new lines `ranges` (in order) of `text`, reading the lines before them so
/// comments and strings that span lines are coloured right.
pub fn colours(file: &str, text: &str, ranges: &[RangeInclusive<usize>], dark: bool) -> HashMap<usize, Runs> {
    let mut out = HashMap::new();
    let Some(syntax) = highlight::syntax_for(file) else { return out };
    let selected = super::super::vs_themes::syntax();
    let mut lines = highlight::Lines::new(syntax, dark, selected.as_deref());
    let mut read = 0;
    let mut all = text.lines();
    for range in ranges {
        for line in all.by_ref().take(range.start().saturating_sub(1).saturating_sub(read)) {
            let _ = lines.line(line);
        }
        read = read.max(range.start() - 1);
        for number in range.clone() {
            let Some(line) = all.next() else { return out };
            out.insert(number, lines.line(line));
            read = number;
        }
    }
    out
}

#[cfg(test)]
mod tests {
    #[test]
    fn hunk_context_hides_cached_runs_on_theme_change() {
        let context = super::HunkContext { coloured: Some((true, Vec::new(), 5)), ..Default::default() };
        assert!(context.current_runs(true, 5).is_some());
        assert!(context.current_runs(false, 5).is_none());
        assert!(context.current_runs(true, 6).is_none());
    }

    use super::*;

    #[test]
    fn hunk_headers_give_the_lines_between_them() {
        assert_eq!(span("@@ -3,2 +4,5 @@ fn main()"), Some(Span { old: (3, 4), new: (4, 8) }));
        assert_eq!(span("@@ -7 +7,0 @@"), Some(Span { old: (7, 7), new: (8, 7) }), "a deletion");
        assert_eq!(span("@@ -0,0 +1,3 @@"), Some(Span { old: (1, 0), new: (1, 3) }), "a new file");
        assert_eq!(span("not a header"), None);
        // Lines 1-7 unchanged, a hunk at new lines 8-12 (one line added), 13-38 unchanged, a hunk
        // at 39-43, then unchanged to line 60.
        let headers = ["@@ -8,4 +8,5 @@", "@@ -38,5 +39,5 @@"];
        let (above, tail) = gaps(headers.into_iter(), 60).unwrap();
        assert_eq!(above, [Gap { first: 1, len: 7, old_minus_new: 0 }, Gap { first: 13, len: 26, old_minus_new: -1 }]);
        assert_eq!(tail, Gap { first: 44, len: 17, old_minus_new: -1 });
        let (above, tail) = gaps(["@@ -1,3 +1,3 @@"].into_iter(), 3).unwrap();
        assert_eq!((above[0].len, tail.len), (0, 0), "nothing hidden");
        assert_eq!(gaps(["@@ x"].into_iter(), 3), None);
    }

    #[test]
    fn shown_lines_come_from_the_new_version_with_both_numbers() {
        let source = "one\r\ntwo\nthree\n\nfive";
        let text = Text::new(source);
        assert_eq!(text.len(), 5);
        assert_eq!((text.line(source, 1), text.line(source, 4), text.line(source, 5)), ("one", "", "five"));
        assert_eq!(Text::new("a\n").len(), 1);
        assert_eq!(Text::new("").len(), 0);
        let gap = Gap { first: 2, len: 3, old_minus_new: 5 };
        let shown = lines(source, &text, &gap, gap.last(2));
        assert_eq!(shown.iter().map(|line| (line.old_no, line.new_no, line.text.as_str())).collect::<Vec<_>>(), [(Some(8), Some(3), "three"), (Some(9), Some(4), "")]);
        assert!(shown.iter().all(|line| line.kind == DiffLineKind::Context));
        assert_eq!(gap.last(20), 2..=4, "no more than the gap");
        assert_eq!(gap.first(1), 2..=2);
    }

    #[test]
    #[allow(clippy::single_range_in_vec_init)]
    fn colours_follow_comments_that_start_above_the_shown_lines() {
        let source = "fn a() {}\n/* a long\ncomment */\nfn b() {}\n";
        let runs = colours("x.rs", source, &[3..=4], true);
        let plain = colours("x.rs", "comment */\nfn b() {}\n", &[1..=2], true);
        assert_eq!(runs.len(), 2);
        assert_ne!(runs[&3], plain[&1], "line 3 is inside the comment");
        assert_eq!(runs[&4], plain[&2]);
        let both = colours("x.rs", source, &[1..=1, 4..=4], true);
        assert_eq!(both.keys().copied().collect::<std::collections::BTreeSet<_>>(), [1, 4].into());
        assert!(colours("x.unknown", source, &[1..=2], true).is_empty());
    }

    #[test]
    fn the_shown_lines_reset_for_each_diff() {
        let mut context = HunkContext::default();
        context.sync(1, Some("a\nb\nc\n"));
        context.above.insert(0, 20);
        context.tail = 5;
        context.sync(1, Some("ignored"));
        assert_eq!(context.text.as_ref().map(|text| text.len()), Some(3));
        let gaps = [Gap { first: 1, len: 30, old_minus_new: 0 }, Gap { first: 40, len: 0, old_minus_new: 0 }];
        let tail = Gap { first: 50, len: 3, old_minus_new: 0 };
        assert_eq!(context.ranges(&gaps, &tail), [11..=30, 50..=52]);
        context.sync(2, None);
        assert!(context.above.is_empty() && context.tail == 0 && context.text.is_none());
    }
}
