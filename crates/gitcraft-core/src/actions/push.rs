//! A branch-menu push can target a fork while the branch continues to pull from upstream.
use super::{config_value, git, valid_undo_oid, Engine, PushReview, RemoteBranch};
use std::path::Path;

pub(super) fn branch_destination<'a>(dir: &Path, branch: &str, remote: &str, merge: &'a str, source: &'a str) -> Result<&'a str, String> {
    // A separate push remote has its own branch namespace. Leave the pull configuration alone.
    if merge.is_empty() || remote != config_value(dir, &format!("branch.{branch}.remote")) {
        return Ok(source);
    }
    if !merge.starts_with("refs/heads/") {
        return Err(tr!("core-git-the-branch-upstream-must-point-to").into());
    }
    if !git::run(dir, &["rev-parse", "--verify", "--end-of-options", &format!("{branch}@{{upstream}}")]).ok {
        return Err(tr!("core-git-pull-upstream-gone", upstream = merge));
    }
    Ok(merge)
}

impl Engine {
    pub(super) fn push_reviewed(&self, repo: &str, dir: &Path, review: &PushReview) -> git::GitOut {
        // Use the reviewed object and URL even if HEAD or the remote changes after validation.
        let guard = format!("--force-with-lease={}:{}", review.remote_ref, review.remote_oid);
        let refspec = format!("{}:{}", review.head, review.remote_ref);
        let started = std::time::Instant::now();
        // Some versions of Git associate a raw push URL with an existing
        // remote and advance its fetch tracking refs. This command-only
        // remote has no fetch mapping. Refresh only the checked mapping below.
        let out = self.jobs.run_reviewed_push(&format!("{repo}|push"), dir, &review.url, &guard, &refspec);
        self.record_timed(
            Some(dir),
            msg!("core-git-operation-push"),
            &format!("git push --force-with-lease {} {}:{}", review.remote, review.branch, review.remote_ref),
            &out,
            started,
        );
        if out.ok {
            refresh_tracking(dir, review);
        }
        out
    }
}

pub(super) fn matches_fetch_url(dir: &Path, remote: &str, url: &str) -> bool {
    let fetch = git::run(dir, &["remote", "get-url", "--all", "--", remote]);
    fetch.ok && fetch.stdout.lines().eq([url])
}

/// The command-only remote has no tracking ref of its own. Update only a
/// uniquely mapped tracking ref for the same fetch URL, without racing another fetch.
fn refresh_tracking(dir: &Path, review: &PushReview) {
    if !valid_undo_oid(&review.tracking_oid) || !matches_fetch_url(dir, &review.remote, &review.url) {
        return;
    }
    let out = git::run(dir, &["for-each-ref", "--format=%(refname)%00%(push)", &review.branch]);
    let Some(name) = out.stdout.lines().find_map(|line| line.strip_prefix(&review.branch)?.strip_prefix("\0refs/remotes/")) else {
        return;
    };
    let Ok(mapped) = RemoteBranch::from_tracking(dir, name, review.tracking_oid.clone()) else {
        return;
    };
    if mapped.remote != review.remote || mapped.reference != review.remote_ref {
        return;
    }
    git::run(dir, &["update-ref", "--no-deref", &mapped.tracking, &review.head, &review.tracking_oid]);
}
