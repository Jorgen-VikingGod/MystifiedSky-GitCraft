//! Long Git jobs (clone, fetch, pull, push) with live progress and Cancel.
//! git writes progress to stderr with carriage returns ("Receiving objects:  45% (450/1000)");
//! each line is passed to a listener (the window shows it in the status bar).

use crate::git::{self, GitOut};
use std::collections::HashMap;
use std::io::Read;
use std::path::Path;
use std::process::Stdio;
use std::sync::{Arc, Mutex, atomic::{AtomicBool, Ordering}, mpsc};
use std::time::{Duration, Instant};

mod tab_cache;
pub use tab_cache::TabJob;

pub type Listener = Arc<dyn Fn(&str, &str, Option<u32>) + Send + Sync>;

#[derive(Default)]
pub struct Jobs {
    tabs: Mutex<HashMap<std::path::PathBuf, Arc<tab_cache::TabCache>>>,
    running: Mutex<HashMap<String, JobSlot>>,
    listener: Mutex<Option<Listener>>,
    desktop_askpass: std::sync::OnceLock<std::path::PathBuf>,
}

#[derive(Default)]
struct JobSlot {
    child: Option<Arc<Running>>,
    phase_active: bool,
    sequence: bool,
    cancelled: bool,
}

// Reserve the ID across spawn and the final progress event, without
// blocking cancellation of unrelated jobs on a slow process launch.
struct Reservation<'a> {
    jobs: &'a Jobs,
    id: &'a str,
}

impl Drop for Reservation<'_> {
    fn drop(&mut self) {
        let mut running = self.jobs.running.lock().unwrap_or_else(|e| e.into_inner());
        if let Some(slot) = running.get_mut(self.id).filter(|slot| slot.sequence) {
            slot.child = None;
            slot.phase_active = false;
        } else {
            running.remove(self.id);
        }
    }
}

pub(crate) struct JobSequence<'a> {
    jobs: &'a Jobs,
    id: String,
}

impl JobSequence<'_> {
    pub(crate) fn cancelled(&self) -> bool {
        self.jobs.running.lock().unwrap_or_else(|e| e.into_inner()).get(&self.id).is_some_and(|slot| slot.cancelled)
    }
}

impl Drop for JobSequence<'_> {
    fn drop(&mut self) {
        let listener = self.jobs.listener.lock().unwrap_or_else(|e| e.into_inner()).clone();
        if let Some(listener) = listener { listener(&self.id, "", None); }
        self.jobs.running.lock().unwrap_or_else(|e| e.into_inner()).remove(&self.id);
    }
}

struct Running {
    tree: crate::process_tree::ProcessTree,
    cancelled: AtomicBool,
    pending_progress: AtomicBool,
}

/// The percentage at the end of a git progress line, if any ("...  45% (450/1000)").
pub fn percent(line: &str) -> Option<u32> {
    let i = line.rfind('%')?;
    let digits: String = line[..i].chars().rev().take_while(|c| c.is_ascii_digit()).collect::<Vec<_>>().into_iter().rev().collect();
    digits.parse().ok().filter(|p: &u32| *p <= 100)
}

/// Git uses CR for progress updates, CRLF on some platforms, and may omit the last newline.
#[derive(Default)]
struct ProgressOutput {
    pending: Vec<u8>,
    progress: Option<String>,
    stderr: String,
    truncated: bool,
    line_truncated: bool,
}

const OUTPUT_TAIL: usize = 64 * 1024;
const PROGRESS_LINE: usize = 16 * 1024;
fn append_tail(text: &mut String, value: &str) -> bool {
    text.push_str(value);
    if text.len() <= OUTPUT_TAIL { return false; }
    let mut cut = text.len() - OUTPUT_TAIL;
    while !text.is_char_boundary(cut) { cut += 1; }
    text.drain(..cut);
    true
}
impl ProgressOutput {
    fn retain(&mut self, text: &str) {
        self.truncated |= append_tail(&mut self.stderr, text);
        self.truncated |= append_tail(&mut self.stderr, "\n");
    }
    fn push(&mut self, bytes: &[u8]) -> Vec<String> {
        let mut updates = Vec::new();
        for &b in bytes {
            if b == b'\r' || b == b'\n' {
                if !self.pending.is_empty() {
                    let mut text = String::from_utf8_lossy(&self.pending).trim().to_string();
                    if self.line_truncated { text.push_str(" [line truncated]"); self.truncated = true; self.line_truncated = false; }
                    self.pending.clear();
                    // Empty progress is reserved for the completion event.
                    if !text.is_empty() { updates.push(text.clone()); }
                    if b == b'\r' {
                        self.progress = Some(text);
                    } else {
                        self.retain(&text);
                        self.progress = None;
                    }
                } else if b == b'\n' {
                    if let Some(text) = self.progress.take() {
                        self.retain(&text);
                    }
                }
            } else {
                if self.pending.len() < PROGRESS_LINE { self.pending.push(b); } else { self.line_truncated = true; }
            }
        }
        updates
    }

    fn finish(mut self) -> String {
        if !self.pending.is_empty() {
            let mut text = String::from_utf8_lossy(&self.pending).into_owned();
            if self.line_truncated { text.push_str(" [line truncated]"); self.truncated = true; }
            self.retain(&text);
        } else if let Some(text) = self.progress.take() { self.retain(&text); }
        if self.truncated { self.stderr.insert_str(0, "[output truncated; diagnostic tail follows]\n"); }
        self.stderr
    }

}

/// Only the interactive desktop explicitly opts into client dialogs. Auto-fetch,
/// status, background reads and the other core users do not install an askpass.
pub const ASKPASS_LANGUAGE: &str = "GITCRAFT_ASKPASS_LANGUAGE";

/// Git and OpenSSH return askpass answers via a pipe. Refuse direct output to
/// a terminal, regular file, or missing handle before asking for any input.
pub fn askpass_output_is_pipe() -> bool {
    use std::io::IsTerminal;
    let stdout = std::io::stdout();
    !stdout.is_terminal() && is_pipe(&stdout)
}

#[cfg(windows)]
fn is_pipe(output: &impl std::os::windows::io::AsRawHandle) -> bool {
    use windows_sys::Win32::Storage::FileSystem::{GetFileType, FILE_TYPE_PIPE};
    // SAFETY: the borrow keeps this handle alive and GetFileType never takes ownership.
    unsafe { GetFileType(output.as_raw_handle()) == FILE_TYPE_PIPE }
}

#[cfg(unix)]
fn is_pipe(output: &impl std::os::fd::AsFd) -> bool {
    use std::os::unix::fs::FileTypeExt;
    output.as_fd().try_clone_to_owned()
        .and_then(|fd| std::fs::File::from(fd).metadata())
        .is_ok_and(|info| info.file_type().is_fifo())
}

/// Only normalized HTTPS origins, never remote userinfo, paths or query strings.
pub const ASKPASS_ORIGINS: &str = "GITCRAFT_ASKPASS_ORIGINS";

fn https_origin(endpoint: &str) -> Option<String> {
    if endpoint.contains(['\n', '\r', '\t', '\\']) { return None; }
    let url = url::Url::parse(endpoint).ok()?;
    if url.scheme() != "https" || url.host().is_none() { return None; }
    Some(url.origin().ascii_serialization())
}

fn remote_origins(remotes: &str, push: bool, selected: Option<&str>) -> String {
    let suffix = if push { " (push)" } else { " (fetch)" };
    let mut origins = std::collections::BTreeSet::new();
    for line in remotes.lines() {
        let Some((name, url)) = line.split_once('\t') else { continue; };
        if selected.is_some_and(|target| target != name) { continue; }
        if let Some(origin) = url.strip_suffix(suffix).and_then(https_origin) {
            origins.insert(origin);
        }
    }
    let list = origins.into_iter().collect::<Vec<_>>().join(" ");
    if list.len() > 8192 { String::new() } else { list }
}

// Git's human-facing prompt may combine *decoded* user and host fields. Supply
// independent destinations from the client arguments or effective Git remotes.
fn client_origins(dir: Option<&Path>, args: &[&str]) -> String {
    let command = git::command_args(args);
    let target = command.windows(2).find(|pair| pair[0] == "--").map(|pair| pair[1]);
    if command.first() == Some(&"clone") || target.is_some_and(|value| value.contains("://")) {
        return target.and_then(https_origin).unwrap_or_default();
    }
    let Some(dir) = dir else { return String::new(); };
    let remotes = git::run_limited(dir, &["remote", "-v"], 256 * 1024);
    if !remotes.ok { return String::new(); }
    remote_origins(&remotes.stdout, command.first() == Some(&"push"), target)
}

fn client_prompt(cmd: &mut std::process::Command, args: &[&str], program: &Path) -> String {
    let command = git::command_args(args);
    let updates_submodules = matches!(command, ["submodule", "update", ..]);
    if !updates_submodules && !matches!(command, ["fetch" | "pull" | "push" | "clone" | "ls-remote", ..]) {
        return String::new();
    }
    // Git tries SSH_ASKPASS after credential helpers, GIT_ASKPASS and core.askPass.
    // OpenSSH handles host verification and updates known_hosts itself.
    // Recursive updates can contact several remotes from .gitmodules.
    // Provide SSH prompts without lending the parent tab's HTTPS credentials.
    let origins = if updates_submodules { String::new() } else { client_origins(cmd.get_current_dir(), args) };
    cmd.env(ASKPASS_ORIGINS, &origins).env("SSH_ASKPASS", program)
        .env(ASKPASS_LANGUAGE, gitcraft_l10n::language().code());
    if std::env::var_os("SSH_ASKPASS_REQUIRE").is_none() {
        cmd.env("SSH_ASKPASS_REQUIRE", "force");
    }
    // Clone runs in its destination's parent. Never borrow a tab that happens
    // to be open there, even if it uses the same hosting service.
    if command.first() == Some(&"clone") { String::new() } else { origins }
}

impl Jobs {
    pub fn enable_desktop_prompts(&self) {
        if std::env::var_os("SSH_ASKPASS").is_some() { return; }
        if let Ok(program) = std::env::current_exe() {
            let _ = self.desktop_askpass.set(program);
        }
    }

    pub fn set_listener(&self, l: Listener) {
        *self.listener.lock().unwrap_or_else(|error| error.into_inner()) = Some(l);
    }

    pub(crate) fn begin_sequence(&self, id: String, preparing: &str) -> Option<JobSequence<'_>> {
        {
            let mut jobs = self.running.lock().unwrap_or_else(|e| e.into_inner());
            if jobs.contains_key(&id) { return None; }
            jobs.insert(id.clone(), JobSlot { sequence: true, ..Default::default() });
        }
        let listener = self.listener.lock().unwrap_or_else(|e| e.into_inner()).clone();
        if let Some(listener) = listener { listener(&id, preparing, None); }
        Some(JobSequence { jobs: self, id })
    }

    /// Runs git, reporting each progress line as (job id, text, percent). Can be cancelled by id.
    pub fn run(&self, id: &str, dir: &Path, args: &[&str]) -> GitOut {
        self.run_scoped(id, dir, args, args)
    }

    pub(crate) fn run_reviewed_push(&self, id: &str, dir: &Path, url: &str, lease: &str, refspec: &str) -> GitOut {
        let stamp = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap_or_default().as_nanos();
        let remote = format!("gitcraft-review-{}-{stamp}", std::process::id());
        let setting = format!("remote.{remote}.url={url}");
        // The reviewed URL already includes any pushInsteadOf rewrite. As with an
        // explicit pushurl, do not apply a second pushInsteadOf rule to it.
        let push_url = format!("remote.{remote}.pushurl={url}");
        // Refuse a second insteadOf rewrite as well. --get-url is local only.
        let check = git::run(dir, &["ls-remote", "--get-url", "--", url]);
        if !check.ok || !check.stdout.lines().eq([url]) {
            return GitOut::failed(tr!("core-git-the-branch-commit-or-push-destination"));
        }
        let args = ["-c", &setting, "-c", &push_url, "push", "--no-follow-tags", "--progress", lease, "--", &remote, refspec];
        self.run_scoped(id, dir, &args, &["push", "--", url])
    }

    pub(crate) fn run_pull_integration(&self, id: &str, dir: &Path, args: &[&str], remote: &str) -> GitOut {
        debug_assert!(matches!(git::command_args(args), ["merge" | "rebase", ..]));
        self.run_scoped(id, dir, args, &["pull", "--", remote])
    }

    fn run_scoped(&self, id: &str, dir: &Path, args: &[&str], credential_scope: &[&str]) -> GitOut {
        let (_reservation, sequence) = {
            let mut jobs = self.running.lock().unwrap_or_else(|e| e.into_inner());
            let slot = jobs.entry(id.to_owned()).or_default();
            if slot.phase_active {
                return GitOut::failed(tr!("core-system-duplicate-job"));
            }
            if slot.cancelled {
                return GitOut::failed(tr!("core-git-cancelled"));
            }
            slot.phase_active = true;
            (Reservation { jobs: self, id }, slot.sequence)
        };
        let mut cmd = git::git_command_with_scope(dir, args, credential_scope);
        if let Some(program) = self.desktop_askpass.get() {
            let origins = client_prompt(&mut cmd, credential_scope, program);
            self.tab_credentials(&mut cmd, dir, &origins);
        }
        cmd.stdin(Stdio::null()).stdout(Stdio::piped()).stderr(Stdio::piped());
        let started = Instant::now();
        let (mut child, tree) = match crate::process_tree::ProcessTree::spawn(&mut cmd) {
            Ok(process) => process,
            Err(crate::process_tree::StartError::Tree(error)) => return GitOut::failed(&tr!("core-system-could-not-create-a-cancellable-git", error = error)),
            Err(error) => return GitOut::failed(&tr!("core-system-could-not-start-git", error = error)),
        };
        let spawned = Instant::now();
        let running = Arc::new(Running { tree, cancelled: AtomicBool::new(false), pending_progress: AtomicBool::new(false) });
        let cancelled_during_spawn = {
            let mut jobs = self.running.lock().unwrap_or_else(|error| error.into_inner());
            let slot = jobs.get_mut(id).expect("reserved job");
            slot.child = Some(running.clone());
            slot.cancelled
        };
        if cancelled_during_spawn {
            running.cancelled.store(true, Ordering::Release);
            running.tree.kill();
        }
        let mut err_pipe = child.stderr.take().expect("stderr");
        let mut out_pipe = child.stdout.take().expect("stdout");
        let (out_tx, out_rx) = mpsc::sync_channel(1);
        // Bytes the process wrote to stdout so far (for the trace), readable even if the pipe stays open.
        let out_bytes = Arc::new(std::sync::atomic::AtomicUsize::new(0));
        let counted = out_bytes.clone();
        std::thread::spawn(move || {
            let mut tail = Vec::new(); let mut bytes = [0; 4096]; let mut truncated = false;
            loop { match out_pipe.read(&mut bytes) {
                Ok(0) | Err(_) => break,
                Ok(n) => { counted.fetch_add(n, Ordering::Relaxed); tail.extend_from_slice(&bytes[..n]); if tail.len() > OUTPUT_TAIL { tail.drain(..tail.len() - OUTPUT_TAIL); truncated = true; } }
            } }
            let mut text = String::from_utf8_lossy(&tail).into_owned();
            if truncated { text.insert_str(0, "[output truncated; diagnostic tail follows]\n"); }
            let _ = out_tx.send(text);
        });
        let (err_tx, err_rx) = mpsc::sync_channel(16);
        std::thread::spawn(move || {
            let mut bytes = [0; 1024];
            loop { match err_pipe.read(&mut bytes) { Ok(0) | Err(_) => break, Ok(n) => if err_tx.send(bytes[..n].to_vec()).is_err() { break; } } }
        });
        let listener = self.listener.lock().unwrap_or_else(|error| error.into_inner()).clone();
        let mut output = ProgressOutput::default();
        let mut cancelled_at = None;
        loop {
            if running.cancelled.load(Ordering::Acquire) {
                let at = cancelled_at.get_or_insert_with(Instant::now);
                if at.elapsed() > Duration::from_secs(2) { break; }
            }
            match err_rx.recv_timeout(Duration::from_millis(50)) {
                Ok(bytes) => for text in output.push(&bytes) { if let Some(listener) = &listener { if !running.pending_progress.swap(true, Ordering::AcqRel) { listener(id, &git::redact_diagnostic(&text), percent(&text)); } } },
                Err(mpsc::RecvTimeoutError::Disconnected) => break,
                Err(mpsc::RecvTimeoutError::Timeout) => {},
            }
        }
        drop(err_rx);
        let mut stderr = output.finish();
        let status = loop {
            if running.cancelled.load(Ordering::Acquire) { cancelled_at.get_or_insert_with(Instant::now); }
            match child.try_wait() {
                Ok(Some(status)) => break Some(status),
                Ok(None) if cancelled_at.is_none_or(|at| at.elapsed() < Duration::from_secs(2)) => std::thread::sleep(Duration::from_millis(20)),
                _ => { let _ = child.kill(); break None; },
            }
        };
        let exited = Instant::now();
        if let Some(slot) = self.running.lock().unwrap_or_else(|error| error.into_inner()).get_mut(id) { slot.child = None; }
        let stdout = out_rx.recv_timeout(Duration::from_secs(2)).unwrap_or_default();
        let cancelled = running.cancelled.load(Ordering::Acquire);
        if cancelled { stderr = tr!("core-git-cancelled").into(); }
        let ok = !cancelled && status.is_some_and(|status| status.success());
        if crate::read_jobs::trace::enabled() {
            crate::read_jobs::trace::record(&cmd, crate::read_jobs::trace::Timing { queued: Duration::ZERO, spawn: spawned - started, run: exited - spawned, drain: exited.elapsed(), stdout: out_bytes.load(Ordering::Relaxed), ok });
        }
        if !sequence {
            if let Some(l) = &listener { l(id, "", None); }
        }
        GitOut { ok, stdout, stderr }
    }

    /// At most one progress event per running job can await renderer delivery.
    pub fn acknowledge(&self, id: &str) {
        let jobs = self.running.lock().unwrap_or_else(|error| error.into_inner());
        if let Some(job) = jobs.get(id).and_then(|slot| slot.child.as_ref()) { job.pending_progress.store(false, Ordering::Release); }
    }

    /// Stop a running job or prevent the next child of a job sequence.
    pub fn cancel(&self, id: &str) -> bool {
        let (sequence, child) = {
            let mut jobs = self.running.lock().unwrap_or_else(|error| error.into_inner());
            let Some(slot) = jobs.get_mut(id) else { return false; };
            if slot.sequence { slot.cancelled = true; }
            (slot.sequence, slot.child.clone())
        };
        let stopped = match child {
            Some(job) => { job.cancelled.store(true, Ordering::Release); job.tree.kill() },
            None => false,
        };
        sequence || stopped
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_duplicate_job_cannot_replace_the_active_cancellation_handle() {
        let jobs = Arc::new(Jobs::default());
        let (tx, rx) = mpsc::channel();
        jobs.set_listener(Arc::new(move |_, text, _| {
            if text == "ready" { let _ = tx.send(()); }
        }));
        let worker = jobs.clone();
        let handle = std::thread::spawn(move || worker.run("shared", &std::env::temp_dir(),
            &["-c", "alias.waiting=!echo ready >&2; sleep 5", "waiting"]));
        rx.recv_timeout(Duration::from_secs(5)).unwrap();
        let duplicate = jobs.run("shared", &std::env::temp_dir(), &["--version"]);
        let cancelled = jobs.cancel("shared");
        let result = handle.join().unwrap();
        assert!(!duplicate.ok && cancelled && !result.ok);
        assert!(jobs.run("shared", &std::env::temp_dir(), &["--version"]).ok);
    }

    #[test]
    fn cancelling_between_pull_steps_prevents_the_next_process_and_finishes_once() {
        let jobs = Jobs::default();
        let seen = Arc::new(Mutex::new(Vec::<String>::new()));
        let capture = seen.clone();
        jobs.set_listener(Arc::new(move |_, message, _| capture.lock().unwrap().push(message.into())));
        let dir = tempfile::tempdir().unwrap();
        let sequence = jobs.begin_sequence("pull".into(), "Preparing").unwrap();
        assert!(jobs.run("pull", dir.path(), &["--version"]).ok);
        assert!(seen.lock().unwrap().iter().all(|message| !message.is_empty()));
        assert!(jobs.cancel("pull"));
        assert!(sequence.cancelled());
        let next = jobs.run("pull", dir.path(), &["init", "-q"]);
        assert!(!next.ok && next.message().contains("Cancelled"), "{}", next.message());
        assert!(!dir.path().join(".git").exists());
        drop(sequence);
        assert_eq!(seen.lock().unwrap().iter().filter(|message| message.is_empty()).count(), 1);
        assert!(!jobs.cancel("pull"));
        assert!(jobs.run("pull", dir.path(), &["--version"]).ok);
    }

    #[test]
    fn slow_renderer_does_not_accumulate_progress_events() {
        let jobs = Jobs::default(); let seen = Arc::new(Mutex::new(Vec::<String>::new())); let capture = seen.clone();
        jobs.set_listener(Arc::new(move |_, text, _| capture.lock().unwrap().push(text.into())));
        let result = jobs.run("slow-renderer", &std::env::temp_dir(), &["-c", "alias.output=!i=0; while [ $i -lt 5000 ]; do echo diagnostic-progress >&2; i=$((i+1)); done; echo fatal-final-diagnostic >&2; exit 1", "output"]);
        assert!(!result.ok); assert!(result.stderr.contains("fatal-final-diagnostic")); assert!(result.stderr.contains("truncated"));
        assert!(seen.lock().unwrap().len() <= 2, "Unacknowledged progress queued in renderer");
        assert!(seen.lock().unwrap().last().unwrap().is_empty());
    }

    #[test]
    fn output_budgets_bound_lines_and_keep_final_errors() {
        let mut output = ProgressOutput::default();
        assert!(output.push(b"   \n").is_empty());
        for _ in 0..16_384 { output.push(&[b'x'; 1024]); }
        assert!(output.pending.len() <= PROGRESS_LINE);
        output.push(b"\nfatal: final diagnostic\n");
        let result = output.finish(); assert!(result.contains("truncated")); assert!(result.ends_with("fatal: final diagnostic\n"));
        let mut output = ProgressOutput::default();
        for _ in 0..16_384 { output.push(b"diagnostic line repeated many times\n"); }
        assert!(output.stderr.len() <= OUTPUT_TAIL);
        let result = output.finish(); assert!(result.len() < OUTPUT_TAIL + 100); assert!(result.contains("truncated"));
    }

    #[test]
    fn reads_git_progress_percentages() {
        assert_eq!(percent("Receiving objects:  45% (450/1000), 1.2 MiB | 3 MiB/s"), Some(45));
        assert_eq!(percent("Resolving deltas: 100% (20/20), done."), Some(100));
        assert_eq!(percent("remote: Enumerating objects: 5, done."), None);
    }

    #[test]
    fn preserves_crlf_and_unterminated_errors() {
        let mut output = ProgressOutput::default();
        output.push(b"remote: message\r");
        output.push(b"\nfatal: authentication failed");
        assert_eq!(output.finish(), "remote: message\nfatal: authentication failed\n");
    }

    #[test]
    fn keeps_only_the_final_progress_update() {
        let mut output = ProgressOutput::default();
        assert_eq!(output.push(b"Receiving: 10%\rReceiving: 20%\r"), vec!["Receiving: 10%", "Receiving: 20%"]);
        output.push(b"\n");
        assert_eq!(output.finish(), "Receiving: 20%\n");
        let mut output = ProgressOutput::default();
        output.push(b"Resolving: 100%\r");
        assert_eq!(output.finish(), "Resolving: 100%\n");
    }

    #[test]
    fn askpass_origins_come_from_the_client_destination() {
        let args = ["clone", "--progress", "--", "https://tester@sample.invalid:8443/team?dummy", "folder"];
        assert_eq!(client_origins(None, &args), "https://sample.invalid:8443");
        assert_eq!(client_origins(None, &["clone", "--", "git@sample.invalid:repo", "folder"]), "");
        let remotes = "a\thttps://tester@sample.invalid/repo (fetch)\na\thttps://write.invalid/repo (push)\nb\thttps://other.invalid/repo (fetch)\n";
        assert_eq!(remote_origins(remotes, false, Some("a")), "https://sample.invalid");
        assert_eq!(remote_origins(remotes, true, None), "https://write.invalid");
        assert_eq!(remote_origins(remotes, false, None), "https://other.invalid https://sample.invalid");
    }

    #[test]
    fn askpass_matches_the_effective_fetch_and_push_urls_offline() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        assert!(git::run(dir, &["init", "-q"]).ok);
        assert!(git::run(dir, &["remote", "add", "fixture", "https://tester@read.invalid/team"]).ok);
        assert!(git::run(dir, &["remote", "set-url", "--push", "fixture", "https://write.invalid/team"]).ok);
        assert_eq!(client_origins(Some(dir), &["fetch", "--all"]), "https://read.invalid");
        assert_eq!(client_origins(Some(dir), &["push", "--", "fixture", "branch"]), "https://write.invalid");
        assert_eq!(client_origins(Some(dir), &["pull", "--", "missing"]), "");
    }

    #[test]
    fn askpass_requires_a_pipe() {
        let (_reader, writer) = std::io::pipe().unwrap();
        assert!(is_pipe(&writer));
        assert!(!is_pipe(&tempfile::tempfile().unwrap()));
    }

    #[test]
    fn clone_prompts_without_borrowing_the_parent_tab_cache() {
        let mut cmd = std::process::Command::new("git");
        let args = ["clone", "--", "https://fixture.invalid/example", "example"];
        assert!(client_prompt(&mut cmd, &args, Path::new("gitcraft")).is_empty());
        assert!(cmd.get_envs().any(|(key, value)| key == ASKPASS_ORIGINS && value == Some("https://fixture.invalid".as_ref())));
    }

    #[test]
    fn recursive_submodule_updates_prompt_for_ssh_without_borrowing_the_parent_https_cache() {
        let temp = tempfile::tempdir().unwrap();
        let dir = temp.path();
        assert!(git::run(dir, &["init", "-q"]).ok);
        assert!(git::run(dir, &["remote", "add", "origin", "https://parent.invalid/repo"]).ok);
        let mut cmd = std::process::Command::new("git");
        cmd.current_dir(dir);
        let program = Path::new("gitcraft");
        assert!(client_prompt(&mut cmd, &["submodule", "update", "--init", "--recursive"], program).is_empty());
        assert!(cmd.get_envs().any(|(key, value)| key == "SSH_ASKPASS" && value == Some(program.as_os_str())));
        assert!(cmd.get_envs().any(|(key, value)| key == ASKPASS_ORIGINS && value == Some("".as_ref())));

        let mut status = std::process::Command::new("git");
        client_prompt(&mut status, &["submodule", "status"], program);
        assert!(status.get_envs().all(|(key, _)| key != "SSH_ASKPASS"));
    }

    #[test]
    fn askpass_applies_only_to_explicit_network_jobs() {
        for (verb, expected) in [("push", true), ("fetch", true), ("pull", true), ("clone", true), ("status", false), ("maintenance", false)] {
            let mut cmd = std::process::Command::new("git");
            let path = Path::new("sample path/gitcraft");
            client_prompt(&mut cmd, &[verb], path);
            let env: HashMap<_,_> = cmd.get_envs().collect();
            assert_eq!(env.get(std::ffi::OsStr::new("SSH_ASKPASS")).copied().flatten(), expected.then_some(path.as_os_str()));
            assert!(!env.contains_key(std::ffi::OsStr::new("GIT_ASKPASS")));
            assert!(!env.contains_key(std::ffi::OsStr::new("GIT_SSH_COMMAND")));
        }
    }

    #[test]
    fn runs_and_reports() {
        let jobs = Jobs::default();
        let seen = Arc::new(Mutex::new(Vec::<String>::new()));
        let s2 = seen.clone();
        jobs.set_listener(Arc::new(move |_id, t, _p| s2.lock().unwrap().push(t.to_string())));
        let o = jobs.run("v", &std::env::temp_dir(), &["--version"]);
        assert!(o.ok && o.stdout.starts_with("git version"));
        assert!(!jobs.cancel("v"));
        assert!(seen.lock().unwrap().last().map(|s| s.is_empty()).unwrap_or(false));
    }
}
