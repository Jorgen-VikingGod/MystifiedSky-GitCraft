//! Platform-independent fixtures. Assert work and storage bounds rather than machine speeds.
//! Use --nocapture to collect elapsed times on the current host.
use super::{FileLineIndex, collapse, textdiff};
use std::{fmt::Write, time::Instant};

#[test]
fn editor_scale_sparse_index_round_trips_one_million_lines() {
    const N: usize = 1_000_000;
    let mut text = String::with_capacity(N * 15);
    for row in 0..N {
        let ending = if row + 1 == N {
            ""
        } else if row % 2 == 0 {
            "\r\n"
        } else {
            "\n"
        };
        write!(text, "\u{03bb}{row:07}{ending}").unwrap();
    }
    let start = Instant::now();
    let index = FileLineIndex::new(&text);
    let built = start.elapsed();
    assert_eq!(index.count, N);
    assert_eq!(index.anchors.len(), N.div_ceil(FileLineIndex::STRIDE));
    let start = Instant::now();
    for row in [0, 1, 63, 64, 65, N - 1]
        .into_iter()
        .chain((0..10_000).map(|i: usize| (i * 79_919) % N))
    {
        let line = index.line(&text, row).unwrap();
        let offset = line.as_ptr().addr() - text.as_ptr().addr();
        assert_eq!(index.line_of(&text, offset), row);
        assert_eq!(index.line_of(&text, offset + line.len()), row);
        assert_eq!(
            line.strip_prefix('\u{03bb}')
                .unwrap()
                .parse::<usize>()
                .unwrap(),
            row
        );
    }
    assert!(index.line(&text, N).is_none());
    eprintln!(
        "sparse index, {N} rows, {} bytes, {} anchors, build {built:?}, 10006 lookups with verification {:?}",
        text.len(),
        index.anchors.len(),
        start.elapsed()
    );
}

#[test]
fn editor_scale_sparse_diff_keeps_changes_navigable_through_folds() {
    const N: usize = 100_000;
    let mut old = String::new();
    let mut new = String::new();
    let changes = [10, N / 2, N - 10];
    for row in 0..N {
        writeln!(old, "let row_{row} = 0;").unwrap();
        writeln!(new, "let row_{row} = {};", u8::from(changes.contains(&row))).unwrap();
    }
    let start = Instant::now();
    let diff = textdiff::compare_worktree(&old, &new, Default::default(), false);
    let compared = start.elapsed();
    assert_eq!((diff.added, diff.removed), (3, 3));
    assert_eq!(diff.split_changes, changes);
    let start = Instant::now();
    let folds = collapse::Folds::new(
        collapse::regions(diff.split.iter().map(|row| row.changed)),
        &[],
    );
    assert_eq!(folds.regions.len(), 4);
    for side in &diff.split_index.lines {
        for line in changes {
            let row = side.row(line).unwrap();
            assert_eq!(row, line);
            assert_eq!(folds.row(row), None);
        }
        assert_eq!(side.row(N - 1), Some(N - 1));
    }
    assert_eq!(folds.row(N / 4), Some(false));
    eprintln!(
        "sparse diff, {N} rows, comparison {compared:?}, folds and navigation {:?}",
        start.elapsed()
    );
}
