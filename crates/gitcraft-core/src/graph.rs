//! Commit graph lane layout, computed in Rust and drawn by the front end on a canvas.
//!
//! Each row gets the column of its node plus line segments for the top half
//! (row top -> node centre) and bottom half (node centre -> row bottom).
//! Colours are the lane index modulo the 10 graph colours of the theme.

use crate::git::Commit;
use serde::{Deserialize, Serialize};

pub const GRAPH_COLORS: usize = 10;

#[derive(Clone, Debug, Serialize)]
pub struct Seg {
    pub from: u16,
    pub to: u16,
    pub color: u8,
}

#[derive(Clone, Debug, Serialize)]
pub struct GraphRow {
    pub col: u16,
    pub color: u8,
    pub up: Vec<Seg>,
    pub down: Vec<Seg>,
    /// Inclusive runs of straight lanes; colour is lane modulo GRAPH_COLORS.
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub up_runs: Vec<[u16; 2]>,
    #[serde(skip_serializing_if = "Vec::is_empty")]
    pub down_runs: Vec<[u16; 2]>,
    pub merge: bool,
}

#[derive(Clone, Debug, Serialize, Default)]
pub struct GraphLayout {
    pub rows: Vec<GraphRow>,
    pub width: u16, // most lanes used at once
}

#[allow(dead_code)] // the simple form, used by tests
pub fn layout(commits: &[Commit]) -> GraphLayout {
    layout_pinned(commits, None)
}

/// Layout with an optional pinned branch ("Pin to Left"): the pinned branch's first-parent line
/// always uses lane 0, and every other line starts from lane 1.
pub fn layout_pinned(commits: &[Commit], pinned: Option<&str>) -> GraphLayout {
    let pinned = pinned.filter(|tip| commits.iter().any(|c| c.sha == *tip));
    let mut cursor = LayoutCursor::new(pinned);
    cursor.append(commits)
}

/// Only the active lanes are carried between pages; previous rows never need rebuilding.
#[derive(Clone, Debug, Default, Deserialize, Serialize)]
pub struct LayoutCursor {
    lanes: Vec<Option<String>>,
    pinned_next: Option<String>,
    pinned: bool,
    width: u16,
}

impl LayoutCursor {
    pub fn new(pinned: Option<&str>) -> Self {
        Self { lanes: if pinned.is_some() { vec![None] } else { vec![] }, pinned_next: pinned.map(str::to_owned), pinned: pinned.is_some(), width: 0 }
    }

    pub fn append(&mut self, commits: &[Commit]) -> GraphLayout {
        // Rebuild the index once per page. Keys borrow the incoming cursor or
        // commit page, so only lanes that survive the page need owned strings.
        let first_free = usize::from(self.pinned);
        let mut active = LaneRuns::default();
        let mut waiting = std::collections::HashMap::<&str, Vec<usize>>::new();
        for (i, sha) in self.lanes.iter().enumerate() {
            if let Some(sha) = sha {
                active.insert(i);
                waiting.entry(sha).or_default().push(i);
            }
        }
        let mut out = GraphLayout { rows: Vec::with_capacity(commits.len()), width: self.width };
        for commit in commits {
            let incoming = waiting.remove(commit.sha.as_str()).unwrap_or_default();
            let col = if self.pinned_next.as_ref() == Some(&commit.sha) {
                self.pinned_next = commit.parents.first().cloned();
                0
            } else {
                incoming.first().copied().unwrap_or_else(|| active.free(first_free))
            };

            // Straight segments already form runs. Remove only the lanes
            // that turn into this node, leaving its own incoming line intact.
            let mut up = Vec::new();
            for i in incoming {
                if i != col {
                    active.remove(i);
                    up.push(segment(i, col, i));
                }
            }
            let up_runs = active.display(col);

            let mut down = Vec::new();
            if let Some((first, others)) = commit.parents.split_first() {
                active.insert(col);
                let same_parent = waiting.entry(first).or_default();
                let at = same_parent.partition_point(|&i| i < col);
                same_parent.insert(at, col);
                for parent in others {
                    let target = waiting.entry(parent).or_insert_with(|| {
                        let lane = active.free(first_free);
                        active.insert(lane);
                        vec![lane]
                    })[0];
                    if target != col { down.push(target); }
                }
            } else {
                active.remove(col);
            }
            let used = active.width().max(col + 1);
            out.width = out.width.max(used.min(u16::MAX as usize) as u16);
            // A diagonal to a merge parent replaces the straight segment
            // below this row only. It remains active for the next row.
            let down_runs = if down.is_empty() {
                active.display(col)
            } else {
                let mut straight = active.clone();
                for &target in &down { straight.remove(target); }
                straight.display(col)
            };
            let down = down.into_iter().map(|target| segment(col, target, target)).collect();
            out.rows.push(GraphRow {
                col: column(col), color: (col % GRAPH_COLORS) as u8,
                up, down, up_runs, down_runs, merge: commit.parents.len() > 1,
            });
        }
        let mut lanes = vec![None; active.width().max(first_free)];
        for (sha, indices) in waiting {
            for index in indices { lanes[index] = Some(sha.to_owned()); }
        }
        self.lanes = lanes;
        self.width = out.width;
        out
    }
}

// The wire format reserves sixteen bits for the width as well as the column.
// Saturate at its last visible lane instead of wrapping back to lane zero.
fn column(i: usize) -> u16 { i.min(u16::MAX as usize - 1) as u16 }

fn segment(from: usize, to: usize, color: usize) -> Seg {
    Seg { from: column(from), to: column(to), color: (color % GRAPH_COLORS) as u8 }
}

/// Sorted, inclusive, non-adjacent runs of occupied lanes.
#[derive(Clone, Default)]
struct LaneRuns(Vec<[usize; 2]>);

impl LaneRuns {
    fn width(&self) -> usize { self.0.last().map_or(0, |r| r[1] + 1) }

    fn free(&self, first: usize) -> usize {
        let at = self.0.partition_point(|r| r[1] < first);
        self.0.get(at).filter(|r| r[0] <= first).map_or(first, |r| r[1] + 1)
    }

    fn insert(&mut self, lane: usize) {
        let at = self.0.partition_point(|r| r[1] + 1 < lane);
        if at == self.0.len() || self.0[at][0] > lane + 1 {
            self.0.insert(at, [lane, lane]);
            return;
        }
        let run = &mut self.0[at];
        run[0] = run[0].min(lane);
        run[1] = run[1].max(lane);
        if self.0.get(at + 1).is_some_and(|r| r[0] == lane + 1) {
            self.0[at][1] = self.0.remove(at + 1)[1];
        }
    }

    fn remove(&mut self, lane: usize) {
        let at = self.0.partition_point(|r| r[1] < lane);
        let Some(&[lo, hi]) = self.0.get(at) else { return };
        if lane < lo { return; }
        if lo == hi { self.0.remove(at); }
        else if lane == lo { self.0[at][0] += 1; }
        else if lane == hi { self.0[at][1] -= 1; }
        else {
            self.0[at][1] = lane - 1;
            self.0.insert(at + 1, [lane + 1, hi]);
        }
    }

    fn display(&self, col: usize) -> Vec<[u16; 2]> {
        // A clipped through-lane must never bend into an unrelated node.
        // Reserve the final column for the node when it is itself clipped.
        let last = usize::from(u16::MAX) - 1;
        let limit = if col > last { last - 1 } else { last };
        let mut runs = Vec::with_capacity(self.0.len());
        for &[lo, hi] in &self.0 {
            if lo <= limit { runs.push([lo as u16, hi.min(limit) as u16]); }
            if col > last && (lo..=hi).contains(&col) { runs.push([column(col); 2]); }
        }
        runs
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    fn c(sha: &str, parents: &[&str]) -> Commit {
        Commit {
            sha: sha.into(),
            parents: parents.iter().map(|s| s.to_string()).collect(),
            author: String::new(),
            email: String::new(),
            time: 0,
            summary: String::new(),
            body: String::new(),
        }
    }

    #[test]
    fn removing_and_reusing_lanes_splits_and_rejoins_runs() {
        let mut active = LaneRuns::default();
        for i in [3, 0, 2, 1, 4, 4] { active.insert(i); }
        assert_eq!(active.display(0), [[0, 4]]);
        active.remove(2);
        active.remove(0);
        assert_eq!(active.free(0), 0);
        assert_eq!(active.free(1), 2);
        assert_eq!(active.display(0), [[1, 1], [3, 4]]);
        active.insert(2);
        assert_eq!(active.display(0), [[1, 4]]);
        active.remove(4);
        assert_eq!(active.width(), 4);
    }

    #[test]
    fn wide_histories_do_not_wrap_back_to_the_first_lane() {
        let mut cursor = LayoutCursor::new(None);
        cursor.lanes = vec![Some("root".into()); usize::from(u16::MAX) + 1];
        let page = cursor.append(&[c("tip", &["root"])]);
        assert_eq!(page.width, u16::MAX);
        assert_eq!(page.rows[0].col, u16::MAX - 1);
    }

    #[test]
    fn merge_removes_the_logical_lane_before_display_saturation() {
        let mut cursor = LayoutCursor::new(None);
        cursor.lanes = vec![None; usize::from(u16::MAX) + 1];
        cursor.lanes[u16::MAX as usize] = Some("side".into());
        let page = cursor.append(&[c("tip", &["main", "side"])]);
        assert_eq!(page.rows[0].down_runs, [[0, 0]]);
    }

    #[test]
    fn overflow_through_lane_never_joins_the_last_visible_root() {
        let mut cursor = LayoutCursor::new(None);
        cursor.lanes = vec![None; usize::from(u16::MAX) + 1];
        cursor.lanes[65534] = Some("end".into());
        cursor.lanes[65535] = Some("other".into());
        let page = cursor.append(&[c("end", &[]), c("other", &[])]);
        assert!(page.rows[0].down_runs.is_empty());
        assert_eq!(page.rows[1].up_runs, [[65534, 65534]]);
    }

    #[test]
    fn wide_graph_encodes_passing_lanes_as_runs() {
        let mut commits = Vec::new();
        for level in 0..10 { for lane in 0..500 { commits.push(c(&format!("{level}-{lane}"), &[&if level == 9 { "root".into() } else { format!("{}-{lane}", level + 1) }])); } }
        commits.push(c("root", &[]));
        let now = std::time::Instant::now(); let graph = layout(&commits);
        let retained: usize = graph.rows.iter().map(|row| row.up.len() + row.down.len() + row.up_runs.len() + row.down_runs.len()).sum();
        assert!(retained < 25_000, "retained {retained}");
        assert_eq!(graph.rows.len(), 5001);
        eprintln!("wide graph: {retained} segment/run records, {} bytes JSON, {:?}", serde_json::to_vec(&graph).unwrap().len(), now.elapsed());
    }

    #[test]
    fn paged_layout_matches_whole_history_across_merges_and_pinned_branches() {
        let commits = vec![c("m", &["a", "b"]), c("b", &["r"]), c("a", &["r"]), c("r", &[])];
        for pinned in [None, Some("b"), Some("a")] {
            let whole = layout_pinned(&commits, pinned);
            for split in 1..commits.len() {
                let mut cursor = LayoutCursor::new(pinned);
                let mut first = cursor.append(&commits[..split]);
                let encoded = serde_json::to_string(&cursor).unwrap();
                let mut restored: LayoutCursor = serde_json::from_str(&encoded).unwrap();
                let second = restored.append(&commits[split..]);
                first.rows.extend(second.rows);
                first.width = second.width;
                assert_eq!(serde_json::to_value(first).unwrap(), serde_json::to_value(&whole).unwrap());
            }
        }
    }

    #[test]
    fn merge_uses_two_lanes() {
        // m merges b into a; both come from root r
        let commits = vec![c("m", &["a", "b"]), c("b", &["r"]), c("a", &["r"]), c("r", &[])];
        let g = layout(&commits);
        assert_eq!(g.rows[0].col, 0);
        assert_eq!(g.rows[1].col, 1);
        assert_eq!(g.rows[2].col, 0);
        assert_eq!(g.rows[3].col, 0);
        assert_eq!(g.width, 2);
        assert!(g.rows[0].merge);
    }

    #[test]
    fn sibling_line_joins_at_the_shared_parent() {
        // d and c are siblings with parent p. d's lane sits right of c's, so it must run past c
        // and join at p; joining at c would make d look like c's child.
        let commits = vec![c("x", &["c"]), c("d", &["p"]), c("c", &["p"]), c("p", &[])];
        let g = layout(&commits);
        assert_eq!((g.rows[1].col, g.rows[2].col, g.rows[3].col), (1, 0, 0));
        let c_row = &g.rows[2];
        assert!(c_row.down.iter().all(|s| s.from == s.to), "no lane changes below c: {:?}", c_row.down);
        assert_eq!(c_row.down_runs, vec![[0, 1]], "c's line and d's line both continue to p");
        let p_row = &g.rows[3];
        assert!(p_row.up.iter().any(|s| s.from == 1 && s.to == 0), "d's line joins at p: {:?}", p_row.up);
    }

    #[test]
    fn a_branch_runs_in_its_own_lane_and_joins_its_parent_from_the_side() {
        // x and f both grow from p; x's lane (0) already waits for p when f comes. f's line stays
        // in lane 1 down to p and turns into p there, instead of bending into lane 0 under f.
        let commits = vec![c("x", &["p"]), c("f", &["p"]), c("p", &[])];
        let g = layout(&commits);
        assert_eq!((g.rows[0].col, g.rows[1].col, g.rows[2].col), (0, 1, 0));
        assert!(g.rows[1].down.iter().all(|s| s.from == s.to), "no lane change under f: {:?}", g.rows[1].down);
        assert_eq!(g.rows[1].down_runs, vec![[0, 1]]);
        assert!(g.rows[2].up.iter().any(|s| s.from == 1 && s.to == 0), "f's line turns into p: {:?}", g.rows[2].up);
    }

    #[test]
    fn pinned_branch_stays_in_lane_zero() {
        // m merges b into a; pinning b moves b's line to lane 0 and a's to lane 1.
        let commits = vec![c("m", &["a", "b"]), c("b", &["r"]), c("a", &["r"]), c("r", &[])];
        let g = layout_pinned(&commits, Some("b"));
        assert_eq!(g.rows[1].col, 0, "b is pinned");
        assert_eq!(g.rows[3].col, 0, "its parent r too");
        assert_eq!(g.rows[0].col, 1);
        assert_eq!(g.rows[2].col, 1);
    }

}
