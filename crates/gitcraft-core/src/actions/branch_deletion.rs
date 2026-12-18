//! Validate reviewed branch identities before local removal and lease each remote delete.
use super::{branch_config, git, valid_undo_oid, ActionResult, Engine, UndoRec};
use serde::{Deserialize, Serialize};
use std::{collections::HashMap, path::Path};

#[derive(Clone, Debug, Deserialize, Serialize, PartialEq, Eq)]
pub struct RemoteBranch {
    /// Exact local tracking ref, independent of the remote's fetch mapping.
    pub tracking: String,
    pub remote: String,
    pub reference: String,
    pub oid: String,
    pub config: String,
}

fn remote_config(dir: &Path) -> Result<String, String> {
    let out = git::run(dir, &["config", "--null", "--list", "--includes"]);
    if !out.ok {
        return Err(out.message());
    }
    let config = out
        .stdout
        .split_terminator('\0')
        .filter(|line| line.starts_with("remote.") || line.starts_with("url."))
        .collect::<Vec<_>>()
        .join("\0");
    Ok(crate::files::content_token(Some(config.as_bytes())))
}

pub(crate) struct TrackingRefs {
    refs: HashMap<String, String>,
    config: String,
}

impl TrackingRefs {
    /// One extra ref listing for the whole cleanup, regardless of how many branches are shown.
    pub(crate) fn read(dir: &Path) -> Result<Self, String> {
        let out = git::run(dir, &["for-each-ref", "--format=%(refname)%00%(objectname)%00%(symref)", "refs/remotes/"]);
        if !out.ok {
            return Err(out.message());
        }
        let refs = out
            .stdout
            .lines()
            .filter_map(|line| {
                let (name, rest) = line.split_once('\0')?;
                let (oid, symref) = rest.split_once('\0')?;
                (symref.is_empty() && valid_undo_oid(oid)).then(|| (name.to_owned(), oid.to_owned()))
            })
            .collect();
        Ok(Self { refs, config: remote_config(dir)? })
    }

    pub(crate) fn upstream(&self, tracking: &str, remote: &str, reference: &str) -> Option<RemoteBranch> {
        if remote.is_empty() || remote == "." || !reference.starts_with("refs/heads/") {
            return None;
        }
        Some(RemoteBranch {
            tracking: tracking.into(),
            remote: remote.into(),
            reference: reference.into(),
            oid: self.refs.get(tracking)?.clone(),
            config: self.config.clone(),
        })
    }
}

impl RemoteBranch {
    pub fn review(dir: &Path, branch: &str) -> Option<Self> {
        let local = format!("refs/heads/{branch}");
        let out =
            git::run(dir, &["for-each-ref", "--format=%(refname)%00%(upstream)%00%(upstream:remotename)%00%(upstream:remoteref)", &local]);
        if !out.ok {
            return None;
        }
        let mut fields = out.stdout.lines().find_map(|line| line.strip_prefix(&local)?.strip_prefix('\0'))?.split('\0');
        TrackingRefs::read(dir).ok()?.upstream(fields.next()?, fields.next()?, fields.next()?)
    }

    pub fn name(&self) -> &str {
        self.tracking.strip_prefix("refs/remotes/").unwrap_or(&self.tracking)
    }

    /// A tracking row has no local branch whose upstream we can ask Git for.
    /// Reverse only unambiguous exact or wildcard fetch mappings, across *all* remotes.
    pub(super) fn from_tracking(dir: &Path, name: &str, expected: String) -> Result<Self, String> {
        let tracking = format!("refs/remotes/{name}");
        let out = git::run(dir, &["config", "--null", "--get-regexp", r"^remote\..+\.fetch$"]);
        if !out.ok {
            return Err(tr!("core-git-the-remote-branch-is-no-longer").into());
        }
        let specs = out
            .stdout
            .split_terminator('\0')
            .filter_map(|record| {
                let (key, spec) = record.split_once('\n')?;
                Some((key.strip_prefix("remote.")?.strip_suffix(".fetch")?, spec))
            })
            .collect::<Vec<_>>();
        let mut matches = specs.iter().filter_map(|&(remote, spec)| {
            let (source, dest) = spec.trim_start_matches('+').split_once(':')?;
            let reference = map_ref(&tracking, dest, source)?;
            Some((remote, reference))
        });
        let invalid = tr!("core-git-ambiguous-remote-source");
        let (remote, reference) = matches.next().ok_or(invalid)?;
        if matches.next().is_some()
            || specs
                .iter()
                .any(|&(r, s)| r == remote && s.strip_prefix('^').is_some_and(|negative| map_ref(&reference, negative, negative).is_some()))
        {
            return Err(invalid.into());
        }
        Ok(Self { tracking, remote: remote.into(), reference, oid: expected, config: remote_config(dir)? })
    }
}

fn map_ref(name: &str, from: &str, to: &str) -> Option<String> {
    if let Some((prefix, suffix)) = from.split_once('*') {
        let matched = name.strip_prefix(prefix)?.strip_suffix(suffix)?;
        to.contains('*').then(|| to.replacen('*', matched, 1))
    } else {
        (name == from).then(|| to.to_owned())
    }
}

/// Keep the checked address out of the action, review and undo history.
pub(super) struct RemoteDelete {
    branch: RemoteBranch,
    url: String,
}

impl Engine {
    pub(super) fn prepare_remote_delete(
        &self,
        repo: &str,
        dir: &Path,
        branch: RemoteBranch,
        local: Option<&str>,
    ) -> Result<RemoteDelete, String> {
        let RemoteBranch { remote, reference, tracking, oid, config } = &branch;
        let remote_branch = branch.name();
        if let Some(name) = local {
            let entries = |key: &str| {
                git::run(dir, &["config", "--null", "--get-all", &format!("branch.{name}.{key}")])
                    .stdout
                    .split_terminator('\0')
                    .map(str::to_owned)
                    .collect::<Vec<_>>()
            };
            let (remotes, merges) = (entries("remote"), entries("merge"));
            let ([current], [source]) = (remotes.as_slice(), merges.as_slice()) else {
                return Err(tr!("core-git-the-branchs-upstream-configuration-has-several").into());
            };
            if remote.is_empty() || remote == "." || !reference.starts_with("refs/heads/") {
                return Err(tr!("core-git-the-branchs-upstream-isnt-a-remote").into());
            }
            let upstream =
                git::run(dir, &["rev-parse", "--symbolic-full-name", "--verify", "--end-of-options", &format!("{name}@{{upstream}}")]);
            if current != remote || source != reference || !upstream.ok || upstream.stdout.trim() != tracking {
                return Err(tr!("core-git-the-branchs-upstream-changed-refresh-and").into());
            }
        }
        if !reference.starts_with("refs/heads/")
            || !tracking.starts_with("refs/remotes/")
            || !git::run(dir, &["check-ref-format", reference]).ok
        {
            return Err(tr!("core-git-the-remote-branch-name-is-invalid").into());
        }
        let urls = git::run(dir, &["remote", "get-url", "--push", "--all", "--", remote]);
        let mut lines = urls.stdout.lines();
        let Some(url) = lines.next().filter(|url| urls.ok && !url.is_empty() && lines.next().is_none()) else {
            return Err(tr!("core-git-pushes-to-several-or-no-addresses", remote = remote, remote_branch = remote_branch));
        };
        let changed = tr!("core-git-remote-delete-changed", branch = remote_branch);
        if !valid_undo_oid(oid) || self.rev(dir, tracking) != *oid || remote_config(dir)? != *config || !git::is_exact_url(dir, url) {
            return Err(changed);
        }
        let head = self.job(repo, "ls-remote", dir, &["ls-remote", "--symref", "--", url, "HEAD", reference]);
        if !head.ok {
            return Err(tr!("core-git-could-not-check-s-default-branch", remote = remote, message = head.message()));
        }
        let Some(default) = head.stdout.lines().find_map(|line| line.strip_prefix("ref: ")?.strip_suffix("\tHEAD")) else {
            return Err(tr!("core-git-doesnt-report-a-default-branch-so", remote = remote, remote_branch = remote_branch));
        };
        if default == reference {
            return Err(match local {
                Some(name) => tr!("core-git-is-the-remotes-default-branch-delete", remote_branch = remote_branch, name = name),
                None => tr!("core-git-remote-delete-default", branch = remote_branch),
            });
        }
        if !head.stdout.lines().any(|line| line.split_once('\t') == Some((oid.as_str(), reference.as_str()))) {
            return Err(changed);
        }
        Ok(RemoteDelete { branch, url: url.into() })
    }

    pub(super) fn delete_remote(&self, repo: &str, dir: &Path, plan: RemoteDelete) -> git::GitOut {
        let RemoteBranch { remote, reference, tracking, oid, config } = plan.branch;
        let lease = format!("--force-with-lease={reference}:{oid}");
        let started = std::time::Instant::now();
        let out = self.jobs.run_reviewed_push(&format!("{repo}|push"), dir, &plan.url, &lease, &format!(":{reference}"));
        self.record_timed(
            Some(dir),
            msg!("core-git-operation-push"),
            &format!("git push --force-with-lease {remote} :{reference}"),
            &out,
            started,
        );
        // A separate fetch server still owns its branch. Never clear its
        // tracking ref, a changed mapping or the result of a concurrent fetch.
        if out.ok && super::push::matches_fetch_url(dir, &remote, &plan.url) && remote_config(dir).is_ok_and(|now| now == config) {
            git::run(dir, &["update-ref", "--no-deref", "-d", &tracking, &oid]);
        }
        out
    }

    pub(super) fn delete_reviewed_local(&self, repo: &str, dir: &Path, name: &str, expected: &str) -> Result<(), String> {
        let config = branch_config(dir, name).map_err(|out| out.message())?;
        let reference = format!("refs/heads/{name}");
        if !valid_undo_oid(expected) || self.rev(dir, &reference) != expected {
            return Err(tr!("core-git-cleanup-review-changed", branch = name));
        }
        // Keep Git's own checks for branches in use in other worktrees, rebases and bisects.
        let out = self.git(dir, &["branch", "-D", "--", name]);
        if !out.ok {
            return Err(out.message());
        }
        self.push_undo(repo, UndoRec::DeleteBranch { name: name.into(), sha: expected.into(), config });
        Ok(())
    }

    pub(super) fn delete_branches(
        &self,
        repo: &str,
        dir: &Path,
        branches: Vec<crate::manage::CleanupBranch>,
        remotes: Vec<String>,
    ) -> Result<ActionResult, String> {
        let detect = branches.iter().any(|b| b.patch_equivalent);
        let current = crate::manage::cleanup_review(dir, detect)?.candidates;
        let mut plans = HashMap::new();
        for b in &branches {
            let Some(fresh) = current.iter().find(|c| c.name == b.name) else {
                return Err(tr!("core-git-cleanup-review-changed", branch = b.name));
            };
            if b.tip != fresh.tip
                || b.merged != fresh.merged
                || b.patch_equivalent != fresh.patch_equivalent
                || b.upstream != fresh.upstream
                || b.upstream_gone != fresh.upstream_gone
            {
                return Err(tr!("core-git-cleanup-review-changed", branch = b.name));
            }
            if remotes.contains(&b.name) {
                let Some(upstream) = b
                    .remote_branch
                    .as_ref()
                    .filter(|u| Some(*u) == fresh.remote_branch.as_ref() && !fresh.upstream.is_empty() && !fresh.upstream_gone)
                else {
                    return Err(tr!("core-git-could-not-delete-2", failed = tr!("core-git-its-upstream-changed", branch = b.name)));
                };
                let plan = self.prepare_remote_delete(repo, dir, upstream.clone(), Some(&b.name))?;
                plans.insert(b.name.clone(), plan);
            }
        }
        if plans.len() != remotes.len() {
            return Err(tr!("core-git-the-branchs-upstream-changed-refresh-and").into());
        }
        let mut failed = Vec::new();
        for b in &branches {
            if let Err(message) = self.delete_reviewed_local(repo, dir, &b.name, &b.tip) {
                failed.push(message);
            } else if let Some(plan) = plans.remove(&b.name) {
                let remote = plan.branch.name().to_owned();
                let deleted = self.delete_remote(repo, dir, plan);
                if !deleted.ok {
                    failed.push(tr!(
                        "core-git-deleted-locally-could-not-delete",
                        name = b.name,
                        remote_branch = remote,
                        message = deleted.message()
                    ));
                }
            }
        }
        if !failed.is_empty() {
            return Err(tr!("core-git-could-not-delete-2", failed = failed.join(", ")));
        }
        Ok(ActionResult { ok: true, message: tr!("core-git-deleted-branches", count = branches.len() + remotes.len()) })
    }
}
