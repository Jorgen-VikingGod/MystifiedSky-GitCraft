//! Stage 6 local stand-ins for cloud features:
//! - Patches: share changes as a .patch file (instead of hosted cloud patches).
//! - Conflict prevention: warn early when your branch would conflict with its target
//!   (proactive conflict detection with the target branch), computed locally
//!   with `git merge-tree` — nothing leaves the computer.

use crate::git;
use crate::metrics::{DIFF_CONTEXT_LINES, DIFF_INTERHUNK_LINES, MERGE_RENAME_LIMIT, MERGE_RENAME_THRESHOLD, PATCH_START_NUMBER, PATCH_SUBJECT_PREFIX};
use serde::Serialize;
use std::path::{Path, PathBuf};

pub fn make_file_patch(dir: &Path, file: &str, staged: bool, untracked: bool) -> Result<Vec<u8>, String> {
    crate::files::repo_file(dir, file)?;
    let original = git::rename_source(dir, if staged { &git::DiffSource::Staged } else { &git::DiffSource::Unstaged }, file, None);
    let mut args = vec!["--literal-pathspecs", "-c", "diff.noprefix=false", "diff", "--binary",
        "--src-prefix=a/", "--dst-prefix=b/", "--no-color", "--no-ext-diff", "--no-textconv"];
    if untracked {
        args.extend(["--no-index", "--", "/dev/null", file]);
    } else {
        if staged { args.push("--cached"); }
        args.extend(["--", file]);
        if original != file { args.push(&original); }
    }
    let output = crate::read_jobs::run_bytes(git::git_command(dir, &args), 64 * 1024 * 1024, None);
    // A successful --no-index comparison exits 1 when the two files differ.
    if !output.ok && !(untracked && output.exit_code == Some(1) && !output.stdout.is_empty()) {
        return Err(git::redact_diagnostic(&String::from_utf8_lossy(&output.stderr)));
    }
    if output.stdout.is_empty() { return Err(tr!("core-system-this-file-has-no-changes-to").into()); }
    Ok(output.stdout)
}

/// A patch of uncommitted changes (`wip`) or of the given commits (oldest first, mailbox format).
pub fn make_patch(dir: &Path, shas: &[String]) -> Result<Vec<u8>, String> {
    let patch_bytes = |args: &[&str]| {
        let output = crate::read_jobs::run_bytes(git::git_command(dir, args), 64 * 1024 * 1024, None);
        if output.ok { Ok(output.stdout) }
        else { Err(git::redact_diagnostic(&String::from_utf8_lossy(&output.stderr))) }
    };
    // Keep the hunk boundaries unchanged in every export.
    let context = format!("-U{DIFF_CONTEXT_LINES}");
    let interhunk = format!("--inter-hunk-context={DIFF_INTERHUNK_LINES}");
    if shas.is_empty() {
        let baseline = if git::run(dir, &["rev-parse", "--verify", "HEAD"]).ok { "HEAD".into() } else {
            let empty = git::run(dir, &["hash-object", "-w", "-t", "tree", "--stdin"]);
            if !empty.ok { return Err(empty.message()); } empty.stdout.trim().to_owned()
        };
        let data = patch_bytes(&["-c", "diff.noprefix=false", "diff", "--binary", "--src-prefix=a/", "--dst-prefix=b/",
            "--no-color", "--no-ext-diff", "--no-textconv", &context, &interhunk, &baseline, "--"])?;
        if data.is_empty() {
            return Err(tr!("core-system-there-are-no-uncommitted-changes-to").into());
        }
        return Ok(data);
    }
    let mut out = Vec::new();
    let total = shas.len();
    // The subject prefix is PATCH, numbering starts at 1, and there is no reroll suffix by default.
    // Override personal format.* settings before adding the series numbering ourselves.
    let prefix = format!("--subject-prefix={PATCH_SUBJECT_PREFIX}");
    let start = format!("--start-number={PATCH_START_NUMBER}");
    for (i, sha) in shas.iter().enumerate() {
        let parents = git::run(dir, &["rev-list", "--parents", "-n", "1", sha, "--"]);
        if !parents.ok { return Err(parents.message()); }
        if parents.stdout.split_whitespace().count() > 2 {
            return Err(tr!("core-system-merge-commits-cannot-be-exported-as").into());
        }
        // A signature would become part of an empty commit's message.
        let mut data = patch_bytes(&["-c", "format.useAutoBase=false", "-c", "diff.noprefix=false",
            "format-patch", "-1", "--stdout", "--binary", "--src-prefix=a/", "--dst-prefix=b/",
            &context, &interhunk, &prefix, "--no-numbered", "--no-cover-letter", "--no-signature", &start, sha, "--"])?;
        // Native indices are one-based: number = i_native - 1 + S, total = N - 1 + S.
        number_subject(&mut data, i + PATCH_START_NUMBER, total - 1 + PATCH_START_NUMBER);
        if out.len() + data.len() > 64 * 1024 * 1024 {
            return Err(tr!("core-system-the-patch-series-exceeds-the-64").into());
        }
        out.extend(data);
    }
    Ok(out)
}

/// List the exact paths named by the prepared patch bytes, including both sides of renames.
pub fn patch_paths(dir: &Path, bytes: &[u8]) -> Result<Vec<String>, String> {
    let mut paths = std::collections::BTreeSet::new();
    let mut collect = |args: &[&str]| -> Result<(), String> {
        let output = crate::read_jobs::run_bytes(git::git_command(dir, args), 8 * 1024 * 1024, Some(bytes.to_vec()));
        if !output.ok {
            return Err(git::redact_diagnostic(String::from_utf8_lossy(&output.stderr).trim()));
        }
        let paths_text = std::str::from_utf8(&output.stdout)
            .map_err(|_| tr!("core-system-the-patch-contains-a-path-that"))?;
        let mut records = paths_text.split_terminator('\0');
        while let Some(record) = records.next() {
            let path = record.splitn(3, '\t').nth(2).ok_or(tr!("core-system-git-could-not-list-all-paths"))?;
            if path.is_empty() {
                for _ in 0..2 {
                    let name = records.next().filter(|name| !name.is_empty()).ok_or(tr!("core-system-git-could-not-identify-both-paths"))?;
                    paths.insert(name.to_owned());
                }
            } else {
                paths.insert(path.to_owned());
            }
        }
        Ok(())
    };
    collect(&["apply", "--numstat", "-z"])?;
    // Git apply normally reports only the destination of a rename or copy.
    if bytes.split(|byte| *byte == b'\n').any(|line| line.starts_with(b"rename from ") || line.starts_with(b"copy from ")) {
        collect(&["apply", "--reverse", "--numstat", "-z"])?;
    }
    if paths.is_empty() { return Err(tr!("core-system-no-paths-found-in-the-patch").into()); }
    Ok(paths.into_iter().collect())
}

/// The email subject: "Subject: [PATCH] …" for one patch,
/// "[PATCH n/total]" when there are several (start number 1).
fn number_subject(patch: &mut Vec<u8>, n: usize, total: usize) {
    if total <= 1 { return; }
    let prefix = format!("Subject: [{PATCH_SUBJECT_PREFIX}] ");
    let mut offset = 0;
    for line in patch.split_inclusive(|byte| *byte == b'\n') {
        if matches!(line, b"\n" | b"\r\n") { break; }
        if line.starts_with(prefix.as_bytes()) {
            let numbered = format!("Subject: [{PATCH_SUBJECT_PREFIX} {n}/{total}] ");
            patch.splice(offset..offset + prefix.len(), numbered.into_bytes());
            return;
        }
        offset += line.len();
    }
}

/// A zero merge limit selects diff.renamelimit; a nonpositive result selects 1000.
fn rename_limit(dir: &Path) -> u32 {
    let read = |key: &str| -> i32 {
        let o = git::run(dir, &["config", "--int", "--get", key]);
        if o.ok { o.stdout.trim().parse().unwrap_or(0) } else { 0 }
    };
    // diff.renamelimit is used only when merge.renamelimit is zero. A negative merge
    // value goes straight to the default; it must not select diff.renamelimit.
    let merge = read("merge.renamelimit");
    let limit = if merge == 0 { read("diff.renamelimit") } else { merge };
    if limit > 0 { limit as u32 } else { MERGE_RENAME_LIMIT }
}

/// Shared merge settings: rename detection is on,
/// similarity defaults to 50%, and the candidate limit follows rename_limit above.
/// Use for previews and merges so personal merge.renames settings cannot make them disagree.
pub fn merge_args(dir: &Path, command: &str, args: &[&str]) -> Vec<String> {
    let mut out = merge_config(dir);
    out.extend([command.into(), "-X".into(), format!("find-renames={MERGE_RENAME_THRESHOLD}%")]);
    out.extend(args.iter().map(|s| (*s).to_owned()));
    out
}

fn merge_config(dir: &Path) -> Vec<String> {
    vec!["-c".into(), "merge.renames=true".into(), "-c".into(), format!("merge.renameLimit={}", rename_limit(dir))]
}

pub(crate) fn merge_tree_args(dir: &Path, args: &[&str]) -> Vec<String> {
    let mut out = merge_config(dir);
    out.extend(["merge-tree", "--write-tree"].map(str::to_owned));
    out.extend(args.iter().map(|arg| (*arg).to_owned()));
    out
}

#[derive(Serialize)]
pub struct HistoryFetchInfo {
    pub shallow: bool,
    pub remotes: Vec<String>,
    pub promisor_remotes: Vec<String>,
}

pub fn history_fetch_info(dir: &Path) -> Result<HistoryFetchInfo, String> {
    let shallow = git::run(dir, &["rev-parse", "--is-shallow-repository"]);
    if !shallow.ok { return Err(shallow.message()); }
    let output = git::run(dir, &["remote"]);
    if !output.ok { return Err(output.message()); }
    let mut remotes: Vec<String> = output.stdout.lines().map(str::to_owned).collect();
    let head = git::run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]);
    let upstream = git::run(dir, &["config", "--get", &format!("branch.{}.remote", head.stdout.trim())]);
    if let Some(index) = remotes.iter().position(|name| name == upstream.stdout.trim())
        .or_else(|| remotes.iter().position(|name| name == "origin")) {
        remotes.swap(0, index);
    }
    let legacy = git::run(dir, &["config", "--get", "extensions.partialClone"]);
    let promisor_remotes = remotes.iter().filter(|name| {
        legacy.stdout.trim() == name.as_str()
            || git::run(dir, &["config", "--bool", "--get", &format!("remote.{name}.promisor")]).stdout.trim() == "true"
    }).cloned().collect();
    Ok(HistoryFetchInfo { shallow: shallow.stdout.trim() == "true", remotes, promisor_remotes })
}

#[derive(Serialize)]
pub struct ReflogEntry {
    pub sha: String,
    pub selector: String,
    pub message: String,
}

pub fn reflog(dir: &Path) -> Result<Vec<ReflogEntry>, String> {
    let output = git::run_limited(dir, &["reflog", "show", "--encoding=UTF-8", "--all", "-n", "200", "--date=iso", "--format=%H%x00%gD%x00%gs"], 1024 * 1024);
    if !output.ok { return Err(output.message()); }
    Ok(output.stdout.lines().filter_map(|line| {
        let mut columns = line.splitn(3, '\0');
        Some(ReflogEntry { sha: columns.next()?.to_owned(), selector: columns.next()?.to_owned(), message: columns.next()?.to_owned() })
    }).collect())
}

pub fn commit_template(dir: &Path) -> Result<Option<(String, String)>, String> {
    let template = git::run(dir, &["config", "--path", "--get", "commit.template"]);
    if !template.ok || template.stdout.trim_end_matches(['\r', '\n']).is_empty() { return Ok(None); }
    let path = dir.join(template.stdout.trim_end_matches(['\r', '\n']));
    let file = std::fs::File::open(path).map_err(|error| tr!("core-system-could-not-open-the-git-commit", error = error))?;
    use std::io::Read;
    const LIMIT: u64 = 64 * 1024;
    let mut data = Vec::new();
    file.take(LIMIT + 1).read_to_end(&mut data).map_err(|error| error.to_string())?;
    if data.len() as u64 > LIMIT || data.contains(&0) { return Err(tr!("core-system-git-commit-templates-must-be-text").into()); }
    let cleaned = crate::read_jobs::run_bytes(git::git_command(dir, &["stripspace", "--strip-comments"]), LIMIT as usize, Some(data));
    if !cleaned.ok { return Err(String::from_utf8_lossy(&cleaned.stderr).trim().to_owned()); }
    let text = String::from_utf8(cleaned.stdout).map_err(|_| tr!("core-system-the-git-commit-template-is-not"))?;
    let (summary, description) = text.trim_end().split_once('\n').unwrap_or((text.trim_end(), ""));
    if summary.is_empty() { return Ok(None); }
    Ok(Some((summary.to_owned(), description.trim().to_owned())))
}

pub struct PatchPreview {
    pub mailbox: bool,
    pub summary: String,
    pub excerpt: String,
    pub excerpt_truncated: bool,
    pub omitted_messages: Vec<String>,
    pub direct_error: Option<String>,
    pub digest: [u8; 32],
}

/// Preview and apply each work from a stable copy so the reviewed bytes match what Git sees.
fn snapshot_patch(file: &Path) -> Result<(tempfile::NamedTempFile, [u8; 32]), String> {
    use sha2::{Digest, Sha256};
    use std::io::{Read, Write};
    let copy = || -> std::io::Result<_> {
        if !file.metadata()?.is_file() {
            return Err(std::io::Error::new(std::io::ErrorKind::InvalidInput, tr!("core-system-select-a-regular-file")));
        }
        let mut source = std::fs::File::open(file)?;
        let mut snapshot = tempfile::NamedTempFile::new()?;
        let mut digest = Sha256::new();
        let mut buffer = [0; 64 * 1024];
        loop {
            let read = source.read(&mut buffer)?;
            if read == 0 {
                break;
            }
            digest.update(&buffer[..read]);
            snapshot.write_all(&buffer[..read])?;
        }
        snapshot.flush()?;
        Ok((snapshot, digest.finalize().into()))
    };
    copy().map_err(|error| tr!("core-system-could-not-read-the-patch-for", error = error))
}

/// Git mailinfo stops at the first "---" line. In a format-patch
/// message the last one before the diffstat separates the real patch.
/// Surface any intervening message text, even beyond the preview excerpt.
fn omitted_messages(snapshot: &Path) -> Result<Vec<String>, String> {
    use std::io::{BufRead, BufReader, Read};
    let mut input = BufReader::new(std::fs::File::open(snapshot).map_err(|e| e.to_string())?);
    let mut omitted = Vec::new();
    let mut message = Vec::new();
    let mut line = Vec::new();
    let mut in_message = false;
    let mut last_separator = 0;
    let mut budget = 24 * 1024;
    loop {
        line.clear();
        // Bound each read even for a binary file with no line breaks.
        let count = (&mut input).take(64 * 1024).read_until(b'\n', &mut line).map_err(|e| e.to_string())?;
        let envelope = line.starts_with(b"From ") && line.windows(8).any(|s| s == b"Mon Sep ");
        if count == 0 || envelope || line.starts_with(b"diff --git ") {
            if last_separator > 0 {
                let bytes = &message[..last_separator.min(message.len())];
                omitted.push(String::from_utf8_lossy(bytes).trim_end().to_owned());
                budget -= bytes.len();
                if budget == 0 { break; }
            }
            message.clear();
            last_separator = 0;
            in_message = envelope;
            if count == 0 { break; }
        } else if in_message {
            let separator = matches!(line.as_slice(), b"---\n" | b"---\r\n");
            if separator { last_separator = message.len(); }
            if separator || !message.is_empty() {
                let take = line.len().min(budget - message.len());
                message.extend_from_slice(&line[..take]);
            }
        }
    }
    Ok(omitted)
}

pub fn preview_patch_file(dir: &Path, file: &Path) -> Result<PatchPreview, String> {
    use std::io::Read;
    const PREVIEW_BYTES: usize = 24 * 1024;
    let (snapshot, digest) = snapshot_patch(file)?;
    let path = snapshot.path().to_str().ok_or(tr!("core-system-the-temporary-patch-path-contains-unsupported"))?;
    let mut bytes = Vec::new();
    std::fs::File::open(snapshot.path()).and_then(|input| input.take(PREVIEW_BYTES as u64 + 1).read_to_end(&mut bytes))
        .map_err(|error| tr!("core-system-could-not-read-the-patch-preview", error = error))?;
    let mailbox = bytes.starts_with(b"From ");
    let stats = git::run_limited(dir, &["apply", "--stat", "--summary", "--", path], 256 * 1024);
    let summary = if stats.ok {
        stats.stdout
    } else if mailbox {
        tr!("core-system-the-file-summary-is-unavailable-for").into()
    } else {
        return Err(stats.message());
    };
    let direct_error = if mailbox {
        None
    } else {
        let check = git::run_limited(dir, &["apply", "--check", "--index", "--", path], 64 * 1024);
        (!check.ok).then(|| check.message())
    };
    let excerpt_truncated = bytes.len() > PREVIEW_BYTES;
    bytes.truncate(PREVIEW_BYTES);
    let omitted_messages = if mailbox { omitted_messages(snapshot.path())? } else { vec![] };
    Ok(PatchPreview { mailbox, summary, omitted_messages, excerpt: String::from_utf8_lossy(&bytes).into_owned(), excerpt_truncated, direct_error, digest })
}

pub fn apply_reviewed_patch(dir: &Path, file: &Path, expected: [u8; 32], run: &dyn Fn(&[&str]) -> git::GitOut) -> git::GitOut {
    match snapshot_patch(file) {
        Ok((snapshot, digest)) if digest == expected => apply_patch_file(dir, snapshot.path(), run),
        Ok(_) => git::GitOut::failed(tr!("core-system-the-patch-file-changed-after-you")),
        Err(error) => git::GitOut::failed(&error),
    }
}

/// Apply a patch file: mailbox patches become commits (`git am`), plain diffs change the working folder.
pub fn apply_patch_file(dir: &Path, file: &Path, run: &dyn Fn(&[&str]) -> git::GitOut) -> git::GitOut {
    use std::io::{BufRead, BufReader};
    let source = std::fs::File::open(file).map(BufReader::new);
    let mailbox = match source.and_then(|mut source| source.fill_buf().map(|bytes| bytes.starts_with(b"From "))) {
        Ok(mailbox) => mailbox,
        Err(error) => return git::GitOut::failed(&tr!("core-system-could-not-read-the-patch-file", error = error)),
    };
    let Some(f) = file.to_str() else { return git::GitOut::failed(tr!("core-system-the-patch-filename-contains-unsupported-characte")); };
    if mailbox {
        for state in ["rebase-apply", "rebase-merge", "MERGE_HEAD", "CHERRY_PICK_HEAD", "REVERT_HEAD"] {
            let path = git::run(dir, &["rev-parse", "--git-path", state]);
            let path = dir.join(path.stdout.trim());
            if path.exists() {
                return git::GitOut::failed(tr!("core-system-finish-or-abort-the-current-git"));
            }
        }
        // Keep a newly conflicted session so the user can resolve or explicitly abort it.
        run(&["am", "--3way", "--keep-cr", "--keep-non-patch", "--empty=keep", "--", f])
    } else {
        run(&["apply", "--3way", "--", f])
    }
}

#[derive(Serialize, Default, Clone)]
pub struct RepoSummary {
    /// False when the folder or its Git working copy could not be read.
    pub exists: bool,
    pub unavailable: Option<String>,
    pub branch: Option<String>,
    /// Changed files in the working folder (the "WIP summary").
    pub changes: usize,
    pub conflicted: bool,
    pub ahead: u32,
    pub behind: u32,
    /// The checked-out branch's upstream (`origin/main`), when it has one.
    pub upstream: Option<String>,
    pub main_worktree: Option<String>,
}

/// Branch, uncommitted-change count and ahead / behind for the Repository Management list.
pub fn repo_summary(dir: &Path) -> RepoSummary {
    let unavailable = |reason| RepoSummary { unavailable: Some(reason), ..Default::default() };
    match dir.metadata() {
        Ok(metadata) if !metadata.is_dir() => return unavailable(tr!("core-system-the-saved-path-is-a-file").into()),
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => return unavailable(tr!("core-system-the-repository-folder-could-not-be").into()),
        Err(error) => return unavailable(tr!("core-system-could-not-open-the-repository-folder", error = error)),
        Ok(_) => {}
    }
    // Git can walk up from a stale checkout path to its enclosing repo.
    if !crate::workspace::is_checkout_root(dir) {
        return unavailable(tr!("core-system-saved-checkout-missing").into());
    }
    // Use the same recursion and rename rules as the working-directory lists.
    // NUL records keep filenames containing line breaks from inflating the count.
    let options = git::status_options();
    let o = git::run(dir, &["--no-optional-locks", "status", "--porcelain=v2", "--branch", "-z", &options[0], &options[1]]);
    if !o.ok {
        return unavailable(git::redact_diagnostic(&o.message()));
    }
    let mut s = RepoSummary { exists: true, ..Default::default() };
    if dir.join(".git").is_file() {
        s.main_worktree = git::try_worktrees(dir).ok().and_then(|list| list.into_iter().next()).and_then(|first| {
            let target = Path::new(&first.path).canonicalize().ok()?;
            (target != dir.canonicalize().ok()?).then_some(first.path)
        });
    }
    let mut records = o.stdout.split('\0');
    while let Some(line) = records.next() {
        if let Some(b) = line.strip_prefix("# branch.head ") {
            s.branch = (b != "(detached)").then(|| b.to_string());
        } else if let Some(u) = line.strip_prefix("# branch.upstream ") {
            s.upstream = Some(u.to_owned());
        } else if let Some(ab) = line.strip_prefix("# branch.ab ") {
            let mut it = ab.split_whitespace();
            s.ahead = it.next().and_then(|x| x.trim_start_matches('+').parse().ok()).unwrap_or(0);
            s.behind = it.next().and_then(|x| x.trim_start_matches('-').parse().ok()).unwrap_or(0);
        } else if line.starts_with("2 ") {
            s.changes += 1;
            records.next(); // A renamed/copied file has a second NUL record for its old path.
        } else if line.starts_with("1 ") || line.starts_with("u ") || line.starts_with("? ") {
            // Each porcelain entry represents a path, even when both index and worktree changed.
            s.changes += 1;
            s.conflicted |= line.starts_with("u ");
        }
    }
    s
}

#[derive(Serialize)]
pub struct PullRequestTemplate {
    pub name: String,
    pub body: String,
}

pub fn pr_templates(dir: &Path) -> Vec<PullRequestTemplate> {
    use std::io::Read;
    let Ok(root) = dir.canonicalize() else { return Vec::new(); };
    let mut candidates: Vec<PathBuf> = [
        ".github/pull_request_template.md",
        ".github/PULL_REQUEST_TEMPLATE.md",
        "pull_request_template.md",
        "PULL_REQUEST_TEMPLATE.md",
        "docs/pull_request_template.md",
        "docs/PULL_REQUEST_TEMPLATE.md",
        ".gitlab/merge_request_templates/Default.md",
    ].iter().map(|path| root.join(path)).collect();
    for folder in [".github/PULL_REQUEST_TEMPLATE", ".gitlab/merge_request_templates"] {
        if let Ok(directory) = std::fs::read_dir(root.join(folder)) {
            let mut more: Vec<_> = directory.flatten().map(|item| item.path())
                .filter(|path| path.extension().is_some_and(|ext| ext.eq_ignore_ascii_case("md")))
                .collect();
            more.sort();
            candidates.extend(more.into_iter().take(32));
        }
    }
    let mut seen = std::collections::HashSet::new();
    candidates.into_iter().filter_map(|candidate| {
        let path = candidate.canonicalize().ok()?;
        if !path.starts_with(&root) || !path.is_file() || !seen.insert(path.clone()) { return None; }
        const LIMIT: u64 = 32 * 1024;
        let mut text = String::new();
        std::fs::File::open(path).ok()?.take(LIMIT + 1).read_to_string(&mut text).ok()?;
        if text.len() as u64 > LIMIT || text.trim().is_empty() { return None; }
        let name = candidate.strip_prefix(&root).ok()?.to_string_lossy().replace('\\', "/");
        Some(PullRequestTemplate { name, body: text.trim().to_owned() })
    }).take(32).collect()
}

pub fn range_diff(dir: &Path, before: &str, after: &str) -> Result<String, String> {
    let resolve = |range: &str| -> Result<String, String> {
        let (base, tip) = range.trim().split_once("..")
            .filter(|(base, tip)| !base.trim().is_empty() && !tip.trim().is_empty() && !tip.starts_with('.') && !tip.contains(".."))
            .ok_or(tr!("core-system-enter-each-range-as-base-tip"))?;
        let commit = |reference: &str| -> Result<String, String> {
            let expression = format!("{}^{{commit}}", reference.trim());
            let result = git::run(dir, &["rev-parse", "--verify", "-q", "--end-of-options", &expression]);
            if result.ok { Ok(result.stdout.trim().to_owned()) }
            else { Err(tr!("core-system-git-could-not-resolve-to-a", reference = reference.trim())) }
        };
        Ok(format!("{}..{}", commit(base)?, commit(tip)?))
    };
    let before = resolve(before)?;
    let after = resolve(after)?;
    let result = git::run_limited(dir, &["range-diff", "--no-color", "--no-ext-diff", "--no-textconv", &before, &after], 2 * 1024 * 1024);
    if result.ok { Ok(result.stdout) } else { Err(result.message()) }
}

#[derive(Serialize, Default)]
pub struct ConflictCheck {
    pub target: String,
    pub files: Vec<String>,
    /// The check could not run (no target branch, or Git too old).
    pub note: Option<String>,
    /// Exact tips passed to merge-tree, so file previews use the same revisions.
    #[serde(skip)]
    pub revisions: Option<[String; 2]>,
}

/// Prefer the default branch advertised by the current branch's upstream remote.
pub fn default_target(dir: &Path) -> Option<String> {
    let head = git::run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]);
    default_branch_for(dir, head.stdout.trim()).map(|(tracking, _)| tracking)
}

pub fn default_branch_for(dir: &Path, branch: &str) -> Option<(String, String)> {
    let upstream = git::run(dir, &["config", "--get", &format!("branch.{branch}.remote")]);
    let remotes = git::run(dir, &["remote"]);
    let valid = |reference: &str| git::run(dir, &["rev-parse", "--verify", "-q", "--end-of-options", &format!("{reference}^{{commit}}")]).ok;
    let preferred = upstream.stdout.trim();
    let mut names = Vec::new();
    if !preferred.is_empty() && preferred != "." { names.push(preferred); }
    if !names.contains(&"origin") { names.push("origin"); }
    for remote in remotes.stdout.lines() {
        if !names.contains(&remote) { names.push(remote); }
    }
    for remote in names.iter() {
        let head = git::run(dir, &["symbolic-ref", "-q", &format!("refs/remotes/{remote}/HEAD")]);
        if let Some(branch) = head.stdout.trim().strip_prefix(&format!("refs/remotes/{remote}/")).filter(|_| head.ok && valid(head.stdout.trim())) {
            return Some((format!("{remote}/{branch}"), branch.to_owned()));
        }
    }
    for remote in names {
        for branch in ["main", "master"] {
            let target = format!("{remote}/{branch}");
            if valid(&format!("refs/remotes/{target}")) { return Some((target, branch.to_owned())); }
        }
    }
    ["main", "master"].into_iter().find(|branch| valid(&format!("refs/heads/{branch}"))).map(|branch| (branch.to_owned(), branch.to_owned()))
}

/// Whether `text` matches a branch pattern: `*` stands for any run of characters within one path part, `**` for
/// any run including `/`.
pub fn branch_pattern_matches(pattern: &str, text: &str) -> bool {
    fn go(p: &[u8], t: &[u8]) -> bool {
        match p {
            [] => t.is_empty(),
            [b'*', b'*', rest @ ..] => (0..=t.len()).any(|i| go(rest, &t[i..])),
            [b'*', rest @ ..] => (0..=t.len()).take_while(|i| *i == 0 || t[i - 1] != b'/').any(|i| go(rest, &t[i..])),
            [c, rest @ ..] => t.first() == Some(c) && go(rest, &t[1..]),
        }
    }
    go(pattern.as_bytes(), text.as_bytes())
}

/// Conflict Prevention for the checked-out branch with a repository's settings: no check while a branch from
/// `excluded` is checked out, and the target is the first branch matching `base` (lines starting with `!` exclude),
/// else the remote's default branch.
pub fn conflict_check_with(dir: &Path, base: &[String], excluded: &[String]) -> ConflictCheck {
    let head = git::run(dir, &["symbolic-ref", "--short", "-q", "HEAD"]).stdout.trim().to_owned();
    if !head.is_empty() && excluded.iter().map(|p| p.trim()).filter(|p| !p.is_empty()).any(|p| branch_pattern_matches(p, &head)) {
        return ConflictCheck { note: Some(tr!("core-system-conflict-prevention-is-off-while-is", head = head)), ..Default::default() };
    }
    let patterns: Vec<&str> = base.iter().map(|p| p.trim()).filter(|p| !p.is_empty()).collect();
    if patterns.is_empty() {
        return conflict_check(dir, None);
    }
    let refs = git::run(dir, &["for-each-ref", "--format=%(refname:short)", "refs/remotes", "refs/heads"]);
    let names: Vec<&str> = refs.stdout.lines().filter(|n| !n.ends_with("/HEAD") && *n != head).collect();
    let skip = |n: &str| patterns.iter().filter_map(|p| p.strip_prefix('!')).any(|p| branch_pattern_matches(p, n));
    let target = patterns.iter().filter(|p| !p.starts_with('!')).find_map(|p| names.iter().find(|n| branch_pattern_matches(p, n) && !skip(n)));
    match target {
        Some(t) => conflict_check(dir, Some(t)),
        None => ConflictCheck { note: Some(tr!("core-system-no-branch-matches-this-repositorys-base").into()), ..Default::default() },
    }
}

/// Files that would conflict if HEAD were merged with `target` (no working-folder changes).
pub fn conflict_check(dir: &Path, target: Option<&str>) -> ConflictCheck {
    let Some(target) = target.map(|s| s.to_string()).or_else(|| default_target(dir)) else {
        return ConflictCheck { note: Some(tr!("core-system-no-target-branch-to-compare-with").into()), ..Default::default() };
    };
    let full = if !target.starts_with("refs/") {
        ["refs/remotes/", "refs/heads/"].into_iter().map(|prefix| format!("{prefix}{target}"))
            .find(|reference| git::run(dir, &["show-ref", "--verify", "--quiet", reference]).ok)
    } else { None };
    let target_commit = format!("{}^{{commit}}", full.as_ref().unwrap_or(&target));
    let tips = git::run(dir, &["rev-parse", "--revs-only", "--end-of-options", "HEAD^{commit}", &target_commit]);
    let commits: Vec<&str> = tips.stdout.lines().filter(|id| matches!(id.len(), 40 | 64) && id.bytes().all(|b| b.is_ascii_hexdigit())).collect();
    let [head, incoming] = commits.as_slice() else {
        return ConflictCheck { target, note: Some(tr!("core-system-git-could-not-resolve-both-commits").into()), ..Default::default() };
    };
    let mut check = ConflictCheck { target, revisions: Some([(*head).into(), (*incoming).into()]), ..Default::default() };
    // Git 2.38 supports merge-tree. Its default similarity threshold is
    // already 50%, matching the threshold passed explicitly to git merge.
    let args = merge_tree_args(dir, &["--name-only", "--no-messages", "-z", "--", head, incoming]);
    let o = git::run(dir, &args.iter().map(String::as_str).collect::<Vec<_>>());
    // Exit 0 means clean. On conflict, Git emits the tree ID followed by NUL-delimited paths.
    if o.ok {
        return check;
    }
    if let Some((tree, paths)) = o.stdout.split_once('\0') {
        if matches!(tree.len(), 40 | 64) && tree.bytes().all(|byte| byte.is_ascii_hexdigit()) {
            check.files = paths.split_terminator('\0').filter(|path| !path.is_empty()).map(str::to_owned).collect();
            check.note = check.files.is_empty().then(|| tr!("core-system-git-reported-a-merge-conflict-without").into());
            return check;
        }
    }
    check.note = Some(o.message());
    check
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::fs;

    #[test]
    fn branch_patterns() {
        assert!(branch_pattern_matches("origin/main", "origin/main"));
        assert!(branch_pattern_matches("origin/**", "origin/feature/x"));
        assert!(branch_pattern_matches("origin/feature/*", "origin/feature/x"));
        assert!(!branch_pattern_matches("origin/feature/*", "origin/feature/x/y"));
        assert!(!branch_pattern_matches("origin/main", "origin/mainline"));
        assert!(branch_pattern_matches("release-*", "release-1.2"));
    }

    #[test]
    fn private_patch_review_lists_both_paths_of_a_rename() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        let git = |args: &[&str]| {
            let result = git::run(dir, args);
            assert!(result.ok, "{}", result.message());
        };
        git(&["init", "-qb", "main"]);
        git(&["config", "user.name", "Fixture"]);
        git(&["config", "user.email", "fixture@example.invalid"]);
        git(&["config", "commit.gpgsign", "false"]);
        fs::write(dir.join("before name.txt"), "Sample data\n").unwrap();
        git(&["add", "."]);
        git(&["commit", "-qm", "Fixture"]);
        git(&["mv", "before name.txt", "after name.txt"]);
        let patch = make_patch(dir, &[]).unwrap();
        assert_eq!(patch_paths(dir, &patch).unwrap(), ["after name.txt", "before name.txt"]);
        assert!(!git::run(dir, &["diff", "--cached", "--quiet"]).ok);
    }

    #[test]
    fn patches_and_conflict_check() {
        let d = std::env::temp_dir().join(format!("gitcraft-extras-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        let g = |a: &[&str]| assert!(git::run(&d, a).ok, "{a:?}");
        g(&["init", "-q", "-b", "main"]);
        g(&["config", "user.name", "T"]);
        g(&["config", "user.email", "t@e.x"]);
        g(&["config", "commit.gpgsign", "false"]);
        fs::write(d.join(" café.txt"), "base\n").unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "base"]);
        g(&["checkout", "-q", "-b", "side"]);
        fs::write(d.join(" café.txt"), "side\n").unwrap();
        g(&["commit", "-q", "-am", "side change"]);
        let side = git::run(&d, &["rev-parse", "HEAD"]).stdout.trim().to_string();
        g(&["checkout", "-q", "main"]);
        // A clean comparison, then a conflicting one.
        assert!(conflict_check(&d, Some("side")).files.is_empty());
        fs::write(d.join(" café.txt"), "main\n").unwrap();
        g(&["commit", "-q", "-am", "main change"]);
        assert_eq!(conflict_check(&d, Some("side")).files, vec![" café.txt".to_string()]);

        // Personal email settings must not override the default subject rules.
        g(&["config", "format.subjectPrefix", "CUSTOM"]);
        g(&["config", "format.numbered", "true"]);
        g(&["config", "format.coverLetter", "true"]);
        // Patch of a commit, applied as a commit on another branch.
        let patch = String::from_utf8(make_patch(&d, std::slice::from_ref(&side)).unwrap()).unwrap();
        assert!(patch.starts_with("From "));
        assert_eq!(patch_paths(&d, patch.as_bytes()).unwrap(), [" café.txt"]);
        assert!(patch.lines().any(|l| l == "Subject: [PATCH] side change"), "{patch}");
        assert_eq!(patch.lines().filter(|l| l.starts_with("Subject: ")).count(), 1);
        let series = String::from_utf8(make_patch(&d, &[side.clone(), side.clone()]).unwrap()).unwrap();
        assert!(series.lines().any(|l| l == "Subject: [PATCH 1/2] side change"), "{series}");
        assert!(series.lines().any(|l| l == "Subject: [PATCH 2/2] side change"), "{series}");
        assert_eq!(series.lines().filter(|l| l.starts_with("Subject: ")).count(), 2);
        let pf = d.join("..").join(format!("gitcraft-extras-{}.patch", std::process::id()));
        fs::write(&pf, patch).unwrap();
        g(&["checkout", "-q", "-b", "other", "main~1"]);
        let review = preview_patch_file(&d, &pf).unwrap();
        assert!(review.mailbox && review.summary.contains(".txt"));
        assert!(apply_reviewed_patch(&d, &pf, review.digest, &|a: &[&str]| git::run(&d, a)).ok);
        assert_eq!(git::run(&d, &["log", "-1", "--format=%s"]).stdout.trim(), "side change");
        // Patch of uncommitted work.
        fs::write(d.join(" café.txt"), "wip\n").unwrap();
        assert!(String::from_utf8(make_patch(&d, &[]).unwrap()).unwrap().contains("+wip"));
        let _ = fs::remove_file(&pf);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn reviewing_a_patch_reports_mismatches_and_requires_the_reviewed_bytes() {
        let fixture = tempfile::tempdir().unwrap();
        let repo = fixture.path().join("repo");
        fs::create_dir(&repo).unwrap();
        let run = |args: &[&str]| git::run(&repo, args);
        assert!(run(&["init", "-b", "main"]).ok);
        assert!(run(&["config", "core.autocrlf", "false"]).ok);
        let file = repo.join("notes.txt");
        fs::write(&file, "before\n").unwrap();
        assert!(run(&["add", "notes.txt"]).ok);
        fs::write(&file, "after\n").unwrap();
        let plain = run(&["diff", "--binary"]).stdout;
        let patch = fixture.path().join("notes.patch");
        fs::write(&patch, &plain).unwrap();
        let failed = preview_patch_file(&repo, &patch).unwrap();
        assert!(failed.direct_error.as_deref().unwrap().contains("notes.txt"));
        assert_eq!(fs::read_to_string(&file).unwrap(), "after\n");
        fs::write(&file, "before\n").unwrap();
        // Establish the clean index stat entry before checking that the preview leaves it alone.
        let refreshed = run(&["update-index", "--refresh"]);
        assert!(refreshed.ok, "{}", refreshed.message());
        let index_path = repo.join(".git/index");
        let index = fs::read(&index_path).unwrap();
        let preview = preview_patch_file(&repo, &patch).unwrap();
        assert!(!preview.mailbox && preview.direct_error.is_none(), "{:?}", preview.direct_error);
        assert_eq!(fs::read(index_path).unwrap(), index);
        assert!(preview.summary.contains("notes.txt"));
        assert!(preview.excerpt.contains("@@ -1 +1 @@"));
        fs::write(&patch, plain.replace("+after", "+other")).unwrap();
        assert!(apply_reviewed_patch(&repo, &patch, preview.digest, &run).message().contains("changed after you reviewed"));
        assert_eq!(fs::read_to_string(&file).unwrap(), "before\n");
        fs::write(&patch, &plain).unwrap();
        assert!(apply_reviewed_patch(&repo, &patch, preview.digest, &run).ok);
        assert_eq!(fs::read_to_string(&file).unwrap(), "after\n");
    }

    #[test]
    fn patch_exports_keep_hunk_boundaries() {
        let d = std::env::temp_dir().join(format!("gitcraft-patch-context-{}", std::process::id()));
        fs::create_dir_all(&d).unwrap();
        let g = |a: &[&str]| assert!(git::run(&d, a).ok, "{a:?}");
        g(&["init", "-q", "-b", "main"]);
        g(&["config", "user.name", "T"]);
        g(&["config", "user.email", "t@e.x"]);
        g(&["config", "commit.gpgsign", "false"]);
        let base: String = (1..=20).map(|i| format!("line {i}\n")).collect();
        fs::write(d.join("context.txt"), &base).unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "base"]);
        // These settings would remove context and join both changes without explicit overrides.
        g(&["config", "diff.context", "0"]);
        g(&["config", "diff.interHunkContext", "100"]);
        let changed = base.replace("line 5\n", "changed 5\n").replace("line 15\n", "changed 15\n");
        fs::write(d.join("context.txt"), changed).unwrap();
        let check = |patch: Vec<u8>| {
            let patch = String::from_utf8(patch).unwrap();
            assert_eq!(patch.lines().filter(|l| l.starts_with("@@ ")).count(), 2, "{patch}");
            assert!(patch.contains("@@ -2,7 +2,7 @@"), "{patch}");
            assert!(patch.contains("@@ -12,7 +12,7 @@"), "{patch}");
        };
        check(make_patch(&d, &[]).unwrap());
        g(&["commit", "-q", "-am", "two changes"]);
        let sha = git::run(&d, &["rev-parse", "HEAD"]).stdout.trim().to_string();
        check(make_patch(&d, &[sha]).unwrap());
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn rename_limit_uses_zero_and_negative_rules() {
        let d = std::env::temp_dir().join(format!("gitcraft-merge-limits-{}", std::process::id()));
        fs::create_dir_all(&d).unwrap();
        let g = |a: &[&str]| assert!(git::run(&d, a).ok, "{a:?}");
        g(&["init", "-q", "-b", "main"]);
        // Set both keys so inherited user configuration cannot affect the cases.
        g(&["config", "merge.renamelimit", "0"]);
        g(&["config", "diff.renamelimit", "77"]);
        assert_eq!(rename_limit(&d), 77);
        g(&["config", "merge.renamelimit", "-1"]);
        assert_eq!(rename_limit(&d), 1000);
        g(&["config", "merge.renamelimit", "2k"]);
        assert_eq!(rename_limit(&d), 2048);
        g(&["config", "merge.renamelimit", "0"]);
        g(&["config", "diff.renamelimit", "-1"]);
        assert_eq!(rename_limit(&d), 1000);
        g(&["config", "diff.renamelimit", "0"]);
        assert_eq!(rename_limit(&d), 1000);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn patch_subjects_are_numbered_like_libgit2() {
        let p = "From abc Mon Sep 17 00:00:00 2001\nSubject: [PATCH] Fix it\n";
        let mut bytes = p.as_bytes().to_vec();
        number_subject(&mut bytes, 1, 1);
        assert_eq!(bytes, p.as_bytes());
        number_subject(&mut bytes, 2, 3);
        assert!(String::from_utf8(bytes).unwrap().contains("Subject: [PATCH 2/3] Fix it"));
    }

    #[test]
    fn summary_of_a_missing_folder_and_a_repo() {
        let d = std::env::temp_dir().join(format!("gitcraft-summary-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        let absent = repo_summary(&d.join("missing"));
        assert!(!absent.exists && absent.unavailable.as_deref() == Some("The repository folder could not be found."));
        let empty = repo_summary(&d);
        assert!(!empty.exists && empty.unavailable.is_some());
        assert!(git::run(&d, &["init", "-q", "-b", "main"]).ok);
        fs::write(d.join("x.txt"), "x").unwrap();
        let s = repo_summary(&d);
        assert!(s.exists && s.unavailable.is_none() && s.changes == 1 && s.branch.as_deref() == Some("main"));
        // Personal settings must not hide files or collapse a new directory into one change.
        assert!(git::run(&d, &["config", "status.showUntrackedFiles", "no"]).ok);
        fs::create_dir_all(d.join("nested")).unwrap();
        fs::write(d.join("nested/a.txt"), "a").unwrap();
        fs::write(d.join("nested/b.txt"), "b").unwrap();
        assert_eq!(repo_summary(&d).changes, 3);
        let _ = fs::remove_dir_all(&d);
    }

    #[test]
    fn status_finds_staged_renames_even_when_config_turns_them_off() {
        let d = std::env::temp_dir().join(format!("gitcraft-renames-{}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        let g = |a: &[&str]| assert!(git::run(&d, a).ok, "{a:?}");
        g(&["init", "-q", "-b", "main"]);
        g(&["config", "user.name", "T"]);
        g(&["config", "user.email", "t@e.x"]);
        g(&["config", "commit.gpgsign", "false"]);
        g(&["config", "status.renames", "false"]);
        fs::write(d.join("old.txt"), "one\ntwo\nthree\nfour\n").unwrap();
        g(&["add", "-A"]);
        g(&["commit", "-q", "-m", "base"]);
        g(&["mv", "old.txt", "new.txt"]);
        let s = git::status(&d);
        assert_eq!(s.staged.len(), 1, "{:?}", s.staged);
        assert_eq!((s.staged[0].path.as_str(), s.staged[0].status), ("new.txt", 'R'));
        // The repository summary must consume the old-path record and count this rename once.
        assert_eq!(repo_summary(&d).changes, 1);
        fs::write(d.join("new.txt"), "edited after staging\n").unwrap();
        assert_eq!(repo_summary(&d).changes, 1);
        let _ = fs::remove_dir_all(&d);
    }

}
