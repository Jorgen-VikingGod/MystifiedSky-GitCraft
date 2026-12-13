//! Unchanged lines in the Inline and Split views fold away, all but a few next to each change,
//! into one row that shows them again when clicked. The rows keep their numbers: a folded row
//! just takes no height, so change navigation, search and the overview ruler work as before.

use std::ops::Range;

/// Unchanged rows kept next to each change.
pub const CONTEXT: usize = 3;
/// Fewer rows than this stay shown: a fold row would hide too little.
const MIN_HIDDEN: usize = 4;

/// The runs of unchanged rows to fold, given whether each row changed.
pub fn regions(changed: impl Iterator<Item = bool>) -> Vec<Range<usize>> {
    let mut regions = Vec::new();
    let mut run = None;
    let mut rows = 0;
    let mut close = |run: Option<usize>, end: usize, last: bool| {
        if let Some(start) = run {
            let start = if start == 0 { 0 } else { start + CONTEXT };
            let end = if last { end } else { end.saturating_sub(CONTEXT) };
            if end >= start + MIN_HIDDEN {
                regions.push(start..end);
            }
        }
    };
    for (row, changed) in changed.enumerate() {
        rows = row + 1;
        if changed {
            close(run.take(), row, false);
        } else if run.is_none() {
            run = Some(row);
        }
    }
    close(run, rows, true);
    regions
}

/// The regions folded now, in order.
pub struct Folds {
    pub regions: Vec<Range<usize>>,
}

impl Folds {
    /// The regions of `all` not in `expanded` (region starts).
    pub fn new(all: Vec<Range<usize>>, expanded: &[usize]) -> Self {
        Self { regions: all.into_iter().filter(|region| !expanded.contains(&region.start)).collect() }
    }

    /// The folded region `row` is in.
    pub fn region(&self, row: usize) -> Option<&Range<usize>> {
        let at = self.regions.partition_point(|region| region.end <= row);
        self.regions.get(at).filter(|region| region.contains(&row))
    }

    /// How `row` shows: `None` as itself, `Some(true)` as the fold row of its region,
    /// `Some(false)` not at all.
    pub fn row(&self, row: usize) -> Option<bool> {
        self.region(row).map(|region| region.start == row)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn changed(pattern: &str) -> impl Iterator<Item = bool> + '_ {
        pattern.chars().map(|c| c == 'x')
    }

    #[test]
    fn unchanged_runs_fold_but_keep_lines_next_to_changes() {
        // 12 unchanged, a change, 11 unchanged, a change, 9 unchanged.
        let rows = format!("{}x{}x{}", ".".repeat(12), ".".repeat(11), ".".repeat(9));
        assert_eq!(regions(changed(&rows)), [0..9, 16..21, 28..34]);
        assert!(regions(changed("...x...x...")).is_empty(), "too short to fold");
        assert_eq!(regions(changed(".........")), std::slice::from_ref(&(0..9)), "nothing changed");
        assert!(regions(changed("xxxx")).is_empty());
        assert!(regions(changed("")).is_empty());
        assert_eq!(regions(changed("x.......")), std::slice::from_ref(&(4..8)), "lines after the last change");
    }

    #[test]
    fn rows_show_as_a_fold_row_hidden_or_shown() {
        let folds = Folds::new(vec![0..9, 16..21, 28..34], &[16]);
        assert_eq!(folds.regions, [0..9, 28..34], "an expanded region stays open");
        assert_eq!((folds.row(0), folds.row(1), folds.row(8), folds.row(9)), (Some(true), Some(false), Some(false), None));
        assert_eq!((folds.row(17), folds.row(28), folds.row(33), folds.row(34)), (None, Some(true), Some(false), None));
        assert_eq!(folds.region(30), Some(&(28..34)));
    }
}
