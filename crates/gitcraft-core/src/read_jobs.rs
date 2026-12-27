//! Bounded Git subprocess execution with an independent concurrency limit for reads.
use std::{collections::HashMap, sync::{Arc, Mutex, OnceLock}, time::{Duration, Instant}, process::{Command, Stdio}, io::Read};
use crate::git::GitOut;
use std::{future::Future, sync::atomic::{AtomicBool, Ordering}};
#[derive(Clone)]
pub struct Context { cancelled: tokio::sync::watch::Sender<bool>, deadline: Instant }
thread_local! { static CONTEXT: std::cell::RefCell<Option<Context>> = const { std::cell::RefCell::new(None) }; }
fn requests() -> &'static Mutex<HashMap<String, Context>> { static REQUESTS: OnceLock<Mutex<HashMap<String, Context>>> = OnceLock::new(); REQUESTS.get_or_init(Default::default) }
pub fn cancel(id: &str) {
    let mut map = requests().lock().unwrap_or_else(|error| error.into_inner());
    if let Some(context) = map.get(id) { context.cancelled.send_replace(true); }
    else {
        map.retain(|_, c| c.deadline > Instant::now());
        if map.len() < 1024 { map.insert(id.into(), Context { cancelled: tokio::sync::watch::channel(true).0, deadline: Instant::now() + Duration::from_secs(120) }); }
    }
}
pub fn scope<T>(id: Option<String>, f: impl FnOnce() -> T) -> T {
    scope_for(id, Duration::from_secs(120), f)
}
pub fn scope_for<T>(id: Option<String>, timeout: Duration, f: impl FnOnce() -> T) -> T {
    let context = Context { cancelled: tokio::sync::watch::channel(false).0, deadline: Instant::now() + timeout };
    let context = if let Some(id) = &id {
        let mut map = requests().lock().unwrap_or_else(|error| error.into_inner());
        map.retain(|_, c| c.deadline > Instant::now());
        map.entry(id.clone()).or_insert(context).clone()
    } else { context };
    let result = with(context, f);
    if let Some(id) = id { requests().lock().unwrap_or_else(|error| error.into_inner()).remove(&id); }
    result
}
fn with<T>(context: Context, f: impl FnOnce() -> T) -> T {
    struct Restore(Option<Context>);
    impl Drop for Restore { fn drop(&mut self) { CONTEXT.with(|c| c.replace(self.0.take())); } }
    let _restore = Restore(CONTEXT.with(|c| c.replace(Some(context))));
    f()
}
pub fn inherit<T>(f: impl FnOnce() -> T) -> impl FnOnce() -> T {
    let context = CONTEXT.with(|c| c.borrow().clone());
    move || match context { Some(context) => with(context, f), None => f() }
}
pub fn context() -> Option<Context> { CONTEXT.with(|c| c.borrow().clone()) }
pub async fn wait_http<T>(operation: impl Future<Output = Result<T, String>>, context: Option<Context>, timeout: Duration) -> Result<T, String> {
    let expiry = context.as_ref().map_or(timeout, |context| timeout.min(context.deadline.saturating_duration_since(Instant::now())));
    let cancelled = async {
        if let Some(context) = &context {
            let mut receiver = context.cancelled.subscribe();
            let _ = receiver.wait_for(|cancelled| *cancelled).await;
        } else {
            std::future::pending::<()>().await;
        }
    };
    tokio::select! {
        biased;
        () = cancelled => Err(tr!("core-system-request-cancelled").into()),
        result = tokio::time::timeout(expiry, operation) => result.map_err(|_| tr!("core-system-the-request-timed-out").to_string())?,
    }
}
pub fn check() -> Result<(), String> {
    if CONTEXT.with(|c| c.borrow().as_ref().is_some_and(stopped)) { Err(tr!("core-system-read-cancelled-or-timed-out").into()) } else { Ok(()) }
}
pub fn lock<T>(mutex: &Mutex<T>) -> Result<std::sync::MutexGuard<'_, T>, String> {
    loop {
        check()?;
        match mutex.try_lock() {
            Ok(guard) => return Ok(guard),
            Err(std::sync::TryLockError::Poisoned(error)) => return Ok(error.into_inner()),
            Err(std::sync::TryLockError::WouldBlock) => std::thread::sleep(Duration::from_millis(10)),
        }
    }
}
pub fn has_context() -> bool { CONTEXT.with(|c| c.borrow().is_some()) }
#[derive(Default)]
struct ReadBudget {
    active: Mutex<usize>,
    changed: std::sync::Condvar,
}

fn budget() -> &'static ReadBudget {
    static BUDGET: OnceLock<ReadBudget> = OnceLock::new();
    BUDGET.get_or_init(Default::default)
}
pub fn active_count() -> usize { *budget().active.lock().unwrap_or_else(|error| error.into_inner()) }
fn stopped(context: &Context) -> bool { *context.cancelled.borrow() || Instant::now() >= context.deadline }
pub struct ReadOutput { pub ok: bool, pub exit_code: Option<i32>, pub stdout: Vec<u8>, pub stderr: Vec<u8> }
impl ReadOutput { fn failed(error: &str) -> Self { Self { ok: false, exit_code: None, stdout: vec![], stderr: error.as_bytes().to_vec() } } }
pub fn run(command: Command, limit: usize, input: Option<Vec<u8>>) -> GitOut {
    let output = run_bytes(command, limit, input);
    GitOut { ok: output.ok, stdout: String::from_utf8_lossy(&output.stdout).into_owned(), stderr: String::from_utf8_lossy(&output.stderr).into_owned() }
}
pub fn run_mutation(command: Command, input: Option<Vec<u8>>) -> GitOut {
    run_bounded(command, input, Duration::from_secs(300), tr!("core-system-git-command-timed-out-review-the"))
}

pub fn run_bounded(command: Command, input: Option<Vec<u8>>, timeout: Duration, timeout_message: &'static str) -> GitOut {
    let context = Context { cancelled: tokio::sync::watch::channel(false).0, deadline: Instant::now() + timeout };
    let output = execute(command, 64 * 1024 * 1024, input, None, &context, timeout_message, false, Duration::ZERO);
    GitOut { ok: output.ok, stdout: String::from_utf8_lossy(&output.stdout).into_owned(), stderr: String::from_utf8_lossy(&output.stderr).into_owned() }
}

/// Use when Git produces a binary stream whose only useful effect is a local cache write.
pub(crate) fn run_discarding_stdout(command: Command, input: Vec<u8>, timeout: Duration) -> GitOut {
    let context = Context { cancelled: tokio::sync::watch::channel(false).0, deadline: Instant::now() + timeout };
    let output = execute(command, 0, Some(input), None, &context, tr!("core-system-git-command-timed-out-review-the"), true, Duration::ZERO);
    GitOut { ok: output.ok, stdout: String::new(), stderr: String::from_utf8_lossy(&output.stderr).into_owned() }
}

pub fn run_bytes(command: Command, limit: usize, input: Option<Vec<u8>>) -> ReadOutput {
    run_with_budget(command, limit, input, budget())
}

/// Talks with a Git process that answers requests as they come (such as `cat-file
/// --batch-command`): `talk` gets its input and output and must bound what it reads. Counts
/// against the read limit like [`run_bytes`], and stops Git on cancellation or the deadline,
/// which ends `talk`'s reads. The output's `stdout` is empty.
pub(crate) fn run_talking(command: Command, talk: Talk) -> ReadOutput {
    talk_with_budget(command, talk, budget())
}

/// What [`run_talking`] runs on its own thread with Git's input and output.
pub(crate) type Talk = Box<dyn FnOnce(std::process::ChildStdin, std::process::ChildStdout) + Send>;

thread_local! { static KEEP_CONSOLE: std::cell::Cell<bool> = const { std::cell::Cell::new(false) }; }

/// Runs `f` with every Git read it starts on this thread keeping the hidden console, as reads did
/// before some started without one: for asking again when an answer from a read without a console
/// may depend on a program that needs one.
pub(crate) fn with_console<T>(f: impl FnOnce() -> T) -> T {
    let before = KEEP_CONSOLE.with(|keep| keep.replace(true));
    let result = f();
    KEEP_CONSOLE.with(|keep| keep.set(before));
    result
}

fn run_with_budget(mut command: Command, limit: usize, input: Option<Vec<u8>>, budget: &ReadBudget) -> ReadOutput {
    let console = if KEEP_CONSOLE.with(|keep| keep.get()) { None } else { crate::git::detach_read(&mut command).map(|console| (console, input.clone())) };
    with_permit(budget, tr!("core-system-git-read-cancelled-or-timed-out"), |context, queued| {
        let (output, fatal) = execute_once(command, limit, input, None, context, tr!("core-system-git-read-cancelled-or-timed-out"), false, Invocation::Git(queued));
        // A read started without a console that Git stopped with a fatal error (exit code 128)
        // runs once more the way it used to start, in case something Git started for it needed
        // the console.
        match console {
            Some((console, input)) if fatal && !stopped(context) => execute(console, limit, input, None, context, tr!("core-system-git-read-cancelled-or-timed-out"), false, Duration::ZERO),
            _ => output,
        }
    })
}

fn talk_with_budget(command: Command, talk: Talk, budget: &ReadBudget) -> ReadOutput {
    with_permit(budget, tr!("core-system-git-read-cancelled-or-timed-out"), |context, queued| execute(command, 0, None, Some(talk), context, tr!("core-system-git-read-cancelled-or-timed-out"), false, queued))
}

/// Runs `read` once one of the read limit's places is free, in the current request's context.
fn with_permit(budget: &ReadBudget, timeout: &'static str, read: impl FnOnce(&Context, Duration) -> ReadOutput) -> ReadOutput {
    let context = CONTEXT.with(|c| c.borrow().clone()).unwrap_or_else(|| Context { cancelled: tokio::sync::watch::channel(false).0, deadline: Instant::now() + Duration::from_secs(120) });
    let queued = Instant::now();
    let mut count = budget.active.lock().unwrap_or_else(|error| error.into_inner());
    while *count >= 8 && !stopped(&context) { count = budget.changed.wait_timeout(count, Duration::from_millis(20)).unwrap_or_else(|error| error.into_inner()).0; }
    if stopped(&context) { return ReadOutput::failed(timeout); }
    *count += 1; drop(count);
    struct Permit<'a>(&'a ReadBudget);
    impl Drop for Permit<'_> {
        fn drop(&mut self) {
            *self.0.active.lock().unwrap_or_else(|error| error.into_inner()) -= 1;
            self.0.changed.notify_one();
        }
    }
    let _permit = Permit(budget);
    read(&context, queued.elapsed())
}

#[allow(clippy::too_many_arguments)]
fn execute(command: Command, limit: usize, input: Option<Vec<u8>>, talk: Option<Talk>, context: &Context, timeout: &'static str, discard_stdout: bool, queued: Duration) -> ReadOutput {
    execute_once(command, limit, input, talk, context, timeout, discard_stdout, Invocation::Git(queued)).0
}

enum Invocation {
    /// Only Git commands and their queue times belong in the diagnostic trace.
    Git(Duration),
    Formatter,
}

/// Keep user tools out of the Git queue, Git retries and Git trace (including their arguments).
pub(crate) fn run_formatter(command: Command, input: Vec<u8>, limit: usize, deadline: Duration) -> ReadOutput {
    static FORMATTERS: OnceLock<ReadBudget> = OnceLock::new();
    let timeout = tr!("core-system-the-request-timed-out");
    scope_for(None, deadline, || {
        with_permit(FORMATTERS.get_or_init(Default::default), timeout, |context, _| {
            execute_once(command, limit, Some(input), None, context, timeout, false, Invocation::Formatter).0
        })
    })
}

/// A wrapper can exit while a detached helper still owns any of stdin, stdout or stderr.
/// Wait for useful output until the original deadline, never join a blocked pipe on timeout.
fn pipes_drained(context: &Context, overflow: &AtomicBool, done: impl Fn() -> bool) -> bool {
    while !done() {
        if stopped(context) || overflow.load(Ordering::Acquire) {
            return false;
        }
        std::thread::sleep(Duration::from_millis(2).min(context.deadline.saturating_duration_since(Instant::now())));
    }
    !stopped(context)
}

#[test]
fn formatter_waits_for_inherited_pipes_only_until_timeout() {
    use std::io::Write;
    const ROLE: &str = "GITCRAFT_FORMATTER_PIPE_TEST";
    let subprocess = |role: &str| {
        let mut command = Command::new(std::env::current_exe().unwrap());
        command.args(["--exact", "read_jobs::formatter_waits_for_inherited_pipes_only_until_timeout", "--nocapture"]);
        command.env(ROLE, role);
        command
    };
    if let Ok(role) = std::env::var(ROLE) {
        if let Some(child) = role.strip_prefix("wrapper-") {
            // Exercise a wrapper that exits without waiting for an output-producing helper.
            // The helper finishes on its own even if it is outside the tracked process tree.
            #[allow(clippy::zombie_processes)]
            let _helper = subprocess(child).spawn().unwrap();
        } else {
            std::thread::sleep(Duration::from_millis(if role == "quick" { 50 } else { 4000 }));
            std::io::stdout().write_all(b"formatter helper completed").unwrap();
        }
        return;
    }
    let result = run_formatter(subprocess("wrapper-quick"), Vec::new(), 4096, Duration::from_secs(5));
    assert!(result.ok && String::from_utf8_lossy(&result.stdout).contains("formatter helper completed"));
    let start = Instant::now();
    let result = run_formatter(subprocess("wrapper-slow"), Vec::new(), 4096, Duration::from_millis(500));
    assert!(!result.ok && result.stdout.is_empty());
    assert!(start.elapsed() < Duration::from_secs(3));
}

#[test]
fn formatter_pipes_share_the_original_deadline() {
    use std::sync::mpsc;
    let overflow = AtomicBool::new(false);
    let (tx, rx) = mpsc::channel::<()>();
    let held = std::thread::spawn(move || rx.recv().unwrap());
    scope_for(None, Duration::from_millis(20), || {
        assert!(!pipes_drained(&context().unwrap(), &overflow, || held.is_finished()));
    });
    tx.send(()).unwrap();
    scope_for(None, Duration::from_secs(2), || {
        assert!(pipes_drained(&context().unwrap(), &overflow, || held.is_finished()));
    });
    held.join().unwrap();
}

const STDERR_LIMIT: usize = 64 * 1024;

/// Git may emit a warning per path. Keep reading so a full pipe cannot stop an
/// index update. Preserve the first diagnostics and the final error in place.
fn git_stderr(mut pipe: impl Read) -> Vec<u8> {
    let mut bytes = Vec::new();
    let _ = (&mut pipe).take(STDERR_LIMIT as u64).read_to_end(&mut bytes);
    if bytes.len() < STDERR_LIMIT { return bytes; }

    const GAP: &[u8] = b"\n[...]\n";
    let (head, tail) = bytes.split_at_mut(STDERR_LIMIT / 2);
    let mut next = 0;
    let mut truncated = false;
    loop {
        match pipe.read(&mut tail[next..]) {
            Ok(0) => break,
            Ok(n) => {
                truncated = true;
                next = (next + n) % tail.len();
            }
            Err(error) if error.kind() == std::io::ErrorKind::Interrupted => continue,
            Err(_) => break,
        }
    }
    if truncated {
        tail.rotate_left(next);
        let start = head.len() - GAP.len();
        head[start..].copy_from_slice(GAP);
    }
    bytes
}

/// Also tells whether Git itself stopped with a fatal error (exit code 128).
#[allow(clippy::too_many_arguments)]
fn execute_once(mut command: Command, limit: usize, input: Option<Vec<u8>>, talk: Option<Talk>, context: &Context, timeout: &'static str, discard_stdout: bool, invocation: Invocation) -> (ReadOutput, bool) {
    if stopped(context) { return (ReadOutput::failed(timeout), false); }
    command.stdout(if discard_stdout { Stdio::null() } else { Stdio::piped() }).stderr(Stdio::piped());
    if input.is_some() || talk.is_some() { command.stdin(Stdio::piped()); } else { command.stdin(Stdio::null()); }
    let started = Instant::now();
    let (mut child, tree) = match crate::process_tree::ProcessTree::spawn(&mut command) {
        Ok(process) => process,
        Err(crate::process_tree::StartError::Tree(error)) => return (ReadOutput::failed(&error), false),
        Err(error) if matches!(invocation, Invocation::Formatter) => return (ReadOutput::failed(&error.to_string()), false),
        Err(error) => return (ReadOutput::failed(&tr!("core-system-could-not-start-git", error = error)), false),
    };
    let spawned = Instant::now();
    let overflow = Arc::new(AtomicBool::new(false));
    // Each reader says when its pipe closed: a process closes its pipes as it exits.
    let (closed, pipe_closed) = std::sync::mpsc::channel::<()>();
    fn reader(mut pipe: impl Read + Send + 'static, limit: usize, overflow: Arc<AtomicBool>, closed: std::sync::mpsc::Sender<()>) -> std::thread::JoinHandle<Vec<u8>> {
        std::thread::spawn(move || { let mut bytes = Vec::new(); let _ = (&mut pipe).take(limit as u64 + 1).read_to_end(&mut bytes); if bytes.len() > limit { overflow.store(true, Ordering::Release); bytes.truncate(limit); } let _ = closed.send(()); bytes })
    }
    let stderr = child.stderr.take().unwrap();
    let stderr = match invocation {
        Invocation::Formatter => reader(stderr, STDERR_LIMIT, overflow.clone(), closed.clone()),
        Invocation::Git(_) => {
            let closed = closed.clone();
            std::thread::spawn(move || {
                let bytes = git_stderr(stderr);
                let _ = closed.send(());
                bytes
            })
        }
    };
    let (stdout, writer) = match talk {
        // The conversation reads stdout itself; stderr still says when Git exits.
        Some(talk) => {
            let (stdin, stdout) = (child.stdin.take().unwrap(), child.stdout.take().unwrap());
            (None, Some(std::thread::spawn(move || talk(stdin, stdout))))
        }
        None => (child.stdout.take().map(|pipe| reader(pipe, limit, overflow.clone(), closed)),
            input.map(|input| { let mut stdin = child.stdin.take().unwrap(); std::thread::spawn(move || { use std::io::Write; let _ = stdin.write_all(&input); }) })),
    };
    let mut open_pipes = 1 + usize::from(stdout.is_some());
    // How long to wait for an exit once the pipes have closed: from 1 ms up to the usual 10 ms.
    let mut after_pipes = 1;
    let mut failure = None;
    let status = loop {
        if stopped(context) || overflow.load(Ordering::Acquire) {
            failure = Some(if overflow.load(Ordering::Acquire) { tr!("core-system-git-output-exceeded-the-read-budget") } else { timeout });
            tree.kill(); let _ = child.kill(); break child.wait().ok();
        }
        match child.try_wait() {
            Ok(Some(status)) => break Some(status),
            // Sleep until a pipe closes, so an exit is seen at once rather than up to 10 ms later.
            // Cancellation, the deadline and the output budget are still checked every 10 ms, and
            // a process that keeps running with its pipes closed (or hands them to a
            // descendant) is polled as before.
            Ok(None) if open_pipes > 0 => match pipe_closed.recv_timeout(Duration::from_millis(10)) {
                Ok(()) => open_pipes -= 1,
                Err(std::sync::mpsc::RecvTimeoutError::Timeout) => {}
                Err(std::sync::mpsc::RecvTimeoutError::Disconnected) => open_pipes = 0,
            },
            // The pipes closed a moment before the process finished exiting, or it goes on without them.
            Ok(None) => {
                std::thread::sleep(Duration::from_millis(after_pipes));
                after_pipes = (after_pipes * 2).min(10);
            }
            Err(_) => { tree.kill(); let _ = child.wait(); break None; }
        }
    };
    let exited = Instant::now();
    // Git helpers in the tracked tree must close their pipes now. Formatter
    // wrappers may still have a helper producing the requested output.
    if matches!(invocation, Invocation::Git(_)) { drop(tree); }
    let done = || stderr.is_finished()
        && stdout.as_ref().is_none_or(|pipe| pipe.is_finished())
        && writer.as_ref().is_none_or(|pipe| pipe.is_finished());
    // An escaped descendant may still hold any pipe. Never join a blocked
    // worker after cancellation, overflow or the original deadline.
    let drained = failure.is_none() && pipes_drained(context, &overflow, done);
    if overflow.load(Ordering::Acquire) {
        failure = Some(match invocation {
            Invocation::Git(_) => tr!("core-system-git-output-exceeded-the-read-budget"),
            Invocation::Formatter => tr!("core-system-formatter-output-limit"),
        });
    } else if !drained {
        failure = Some(timeout);
    }
    let (out, err) = if failure.is_none() {
        let out = stdout.map(|pipe| pipe.join().unwrap_or_default()).unwrap_or_default();
        let err = stderr.join().unwrap_or_default();
        if let Some(writer) = writer { let _ = writer.join(); }
        (out, err)
    } else {
        (Vec::new(), Vec::new())
    };
    let ok = failure.is_none() && status.is_some_and(|s| s.success());
    if let Invocation::Git(queued) = invocation {
        if trace::enabled() {
            trace::record(&command, trace::Timing { queued, spawn: spawned - started, run: exited - spawned, drain: exited.elapsed(), stdout: out.len(), ok });
        }
    }
    if let Some(error) = failure { return (ReadOutput::failed(error), false); }
    let exit_code = status.and_then(|s| s.code());
    (ReadOutput { ok, exit_code, stdout: out, stderr: err }, exit_code == Some(128))
}

/// Waits up to `timeout` until the lines `GITCRAFT_GIT_TRACE` has queued are handled; whether
/// every line so far was written (none dropped, none still queued, and the file could be opened
/// and written). For the back-end benchmark, before it exits.
#[doc(hidden)]
pub fn flush_git_trace(timeout: Duration) -> bool {
    let deadline = Instant::now() + timeout;
    while trace::pending() > 0 && Instant::now() < deadline { std::thread::sleep(Duration::from_millis(5)); }
    trace::pending() == 0 && trace::lost() == 0
}

/// Opt-in timings of every Git process the back end starts, for profiling: with
/// `GITCRAFT_GIT_TRACE=<file>` each process appends one JSON line to the file (see TESTING.md,
/// "Back-end benchmarks"). Off unless the variable is set; then one check per process.
///
/// A thread of its own opens and writes the file, so a destination that stops accepting data
/// never holds up a Git result, its place in the read limit or its process: once
/// [`QUEUED_LINES`] lines wait, new ones are dropped and counted in the next line's `dropped`.
pub(crate) mod trace {
    use std::{io::Write, sync::{atomic::{AtomicUsize, Ordering}, mpsc, Mutex, OnceLock}, time::Duration};

    const QUEUED_LINES: usize = 4096;
    /// Lines queued and not yet written.
    static PENDING: AtomicUsize = AtomicUsize::new(0);
    /// Lines dropped since the last one queued.
    static DROPPED: AtomicUsize = AtomicUsize::new(0);
    /// Lines dropped or not written (the file couldn't be opened or written) since the start.
    static LOST: AtomicUsize = AtomicUsize::new(0);

    fn queue() -> Option<&'static Mutex<mpsc::SyncSender<String>>> {
        static QUEUE: OnceLock<Option<Mutex<mpsc::SyncSender<String>>>> = OnceLock::new();
        QUEUE.get_or_init(|| {
            let path = std::env::var_os("GITCRAFT_GIT_TRACE").filter(|path| !path.is_empty())?;
            let (sender, lines) = mpsc::sync_channel::<String>(QUEUED_LINES);
            std::thread::Builder::new().name("git-trace".into()).spawn(move || {
                let mut options = std::fs::OpenOptions::new();
                options.create(true).append(true);
                // The lines name folders and commands: readable by their owner only.
                #[cfg(unix)]
                std::os::unix::fs::OpenOptionsExt::mode(&mut options, 0o600);
                let mut file = options.open(path).ok();
                for line in lines {
                    if !file.as_mut().is_some_and(|file| writeln!(file, "{line}").is_ok()) { LOST.fetch_add(1, Ordering::AcqRel); }
                    PENDING.fetch_sub(1, Ordering::AcqRel);
                }
            }).ok()?;
            Some(Mutex::new(sender))
        }).as_ref()
    }

    pub(crate) fn enabled() -> bool { queue().is_some() }

    pub(crate) fn pending() -> usize { PENDING.load(Ordering::Acquire) }

    pub(crate) fn lost() -> usize { LOST.load(Ordering::Acquire) }

    /// `queued`: waiting for the read limit; `spawn`: starting the process and its job or group;
    /// `run`: from the start until the process was seen to exit; `drain`: collecting its output after.
    pub(crate) struct Timing { pub queued: Duration, pub spawn: Duration, pub run: Duration, pub drain: Duration, pub stdout: usize, pub ok: bool }

    pub(crate) fn record(command: &std::process::Command, timing: Timing) {
        let Some(queue) = queue() else { return };
        let args: Vec<String> = command.get_args().map(|arg| arg.to_string_lossy().into_owned()).collect();
        let micros = |d: Duration| d.as_micros() as u64;
        let line = serde_json::json!({
            "at_ms": std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).map_or(0, |d| d.as_millis() as u64),
            "program": command.get_program().to_string_lossy(),
            "args": crate::git::redact_diagnostic(&args.join(" ")),
            "cwd": command.get_current_dir().map(|dir| dir.to_string_lossy().into_owned()),
            "queued_us": micros(timing.queued), "spawn_us": micros(timing.spawn), "run_us": micros(timing.run), "drain_us": micros(timing.drain),
            "stdout_bytes": timing.stdout, "ok": timing.ok,
        });
        let dropped = DROPPED.swap(0, Ordering::AcqRel);
        let mut line = line;
        if dropped > 0 { line["dropped"] = dropped.into(); }
        PENDING.fetch_add(1, Ordering::AcqRel);
        if queue.lock().unwrap_or_else(|error| error.into_inner()).try_send(line.to_string()).is_err() {
            PENDING.fetch_sub(1, Ordering::AcqRel);
            DROPPED.fetch_add(dropped + 1, Ordering::AcqRel);
            LOST.fetch_add(1, Ordering::AcqRel);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn queued_read_locks_can_be_cancelled_without_waiting_for_a_mutation() {
        let lock = Arc::new(Mutex::new(())); let guard = lock.lock().unwrap(); let held = lock.clone();
        let (started, ready) = std::sync::mpsc::channel();
        let worker = std::thread::spawn(move || scope(Some("queued-read-lock".into()), || { started.send(()).unwrap(); super::lock(&held).is_err() }));
        ready.recv_timeout(Duration::from_secs(2)).unwrap(); cancel("queued-read-lock");
        assert!(worker.join().unwrap()); drop(guard);
    }
    #[test]
    fn eight_read_processes_are_the_limit_and_mutations_still_run() {
        let dir = tempfile::tempdir().unwrap(); let mut workers = Vec::new();
        let budget = Arc::new(ReadBudget::default());
        for i in 0..12 {
            let path = dir.path().to_owned();
            let budget = budget.clone();
            workers.push(std::thread::spawn(move || scope(Some(format!("budget-read-{i}")), || {
                let mut command = crate::git::git_cmd(&path);
                command.args(["-c", &format!("alias.busy=!echo ready > helper-{i}; sleep 30"), "busy"]);
                run_with_budget(command, 4096, None, &budget)
            })));
        }
        let deadline = Instant::now() + Duration::from_secs(10);
        while std::fs::read_dir(dir.path()).unwrap().count() < 8 { assert!(Instant::now() < deadline); std::thread::sleep(Duration::from_millis(10)); }
        assert_eq!(*budget.active.lock().unwrap(), 8); assert_eq!(std::fs::read_dir(dir.path()).unwrap().count(), 8);
        let started = Instant::now(); assert!(crate::git::run(dir.path(), &["init"]).ok); assert!(started.elapsed() < Duration::from_secs(5));
        for i in 0..12 { cancel(&format!("budget-read-{i}")); }
        for worker in workers { assert!(!worker.join().unwrap().ok); }
        assert_eq!(*budget.active.lock().unwrap(), 0);
    }

    #[test]
    fn cancelled_repository_load_is_an_error_instead_of_empty_success() {
        let dir = tempfile::tempdir().unwrap();
        assert!(crate::git::run(dir.path(), &["init"]).ok);
        cancel("cancelled-repo-load");
        let result = scope(Some("cancelled-repo-load".into()), || crate::git::load_view_checked(dir.path(), 500, &Default::default()));
        assert!(result.unwrap_err().contains("cancelled"));
    }

    #[test]
    fn cancelled_before_start_never_spawns_and_deadlines_are_explicit() {
        cancel("cancel-before-start");
        let result = scope(Some("cancel-before-start".into()), || {
            let mut command = Command::new("git"); command.arg("--version"); run(command, 4096, None)
        });
        assert!(!result.ok); assert!(result.stderr.contains("cancelled"));
        let result = with(Context { cancelled: tokio::sync::watch::channel(false).0, deadline: Instant::now() }, || {
            let mut command = Command::new("git"); command.arg("--version"); run(command, 4096, None)
        });
        assert!(!result.ok); assert!(result.stderr.contains("timed out"));
    }
    #[test]
    fn cancelling_a_read_kills_its_helper_and_inherited_pipes() {
        let temp = tempfile::tempdir().unwrap(); let path = temp.path().to_path_buf();
        let marker = path.join("helper-ready");
        let worker = std::thread::spawn(move || scope(Some("read-helper".into()), || {
            let mut command = crate::git::git_cmd(&path);
            command.args(["-c", "alias.slow=!echo ready > helper-ready; sleep 30; echo leaked > late-marker", "slow"]);
            run(command, 4096, None)
        }));
        let deadline = Instant::now() + Duration::from_secs(10);
        while !marker.exists() && Instant::now() < deadline { std::thread::sleep(Duration::from_millis(10)); }
        assert!(marker.exists()); let now = Instant::now(); cancel("read-helper");
        let result = worker.join().unwrap(); assert!(!result.ok); assert!(now.elapsed() < Duration::from_secs(5));
        assert!(!temp.path().join("late-marker").exists());
    }
    /// The wait wakes when the pipes close, but the exit decides: a descendant that keeps the
    /// pipes open must not hold the read up, and a process that closes them early is still
    /// waited for, with its own exit status.
    #[test]
    fn reads_end_with_the_process_not_with_its_pipes() {
        let temp = tempfile::tempdir().unwrap();
        let mut command = crate::git::git_cmd(temp.path());
        command.args(["-c", "alias.early=!sleep 8 & echo early", "early"]);
        let started = Instant::now();
        let result = run(command, 4096, None);
        assert!(result.ok, "{}", result.stderr);
        assert_eq!(result.stdout.trim(), "early");
        assert!(started.elapsed() < Duration::from_secs(6), "the read waited for a descendant holding its pipes");
        #[cfg(unix)]
        for (script, ok) in [("exec >&- 2>&-; sleep 1; exit 3", false), ("exec >&- 2>&-; sleep 1", true)] {
            let mut command = Command::new("sh");
            command.args(["-c", script]);
            let started = Instant::now();
            assert_eq!(run(command, 4096, None).ok, ok, "{script}");
            assert!(started.elapsed() >= Duration::from_millis(900), "{script} was reported before it exited");
        }
    }

    #[cfg(unix)]
    #[test]
    fn detached_stderr_obeys_deadline_and_keeps_late_diagnostics() {
        use std::io::Write;
        use std::os::unix::process::CommandExt;
        const ROLE: &str = "GITCRAFT_TEST_STDERR_HELPER";
        if let Ok(delay) = std::env::var(ROLE) {
            std::io::stderr().write_all(&vec![b'x'; STDERR_LIMIT + 1]).unwrap();
            // A separate group escapes Git's process-tree cleanup. Only stderr
            // is inherited and the helper exits on its own.
            #[allow(clippy::zombie_processes)]
            let _helper = Command::new("sh").process_group(0)
                .args(["-c", "sleep \"$1\"; echo final >&2", "sh", &delay])
                .stdin(Stdio::null()).stdout(Stdio::null()).spawn().unwrap();
            return;
        }
        let run_helper = |delay: &str, timeout| {
            let mut command = Command::new(std::env::current_exe().unwrap());
            command.args(["--exact", "read_jobs::tests::detached_stderr_obeys_deadline_and_keeps_late_diagnostics", "--nocapture"]);
            command.env(ROLE, delay);
            scope_for(None, timeout, || run_bytes(command, 4096, None))
        };
        let quick = run_helper("1", Duration::from_secs(5));
        assert!(quick.ok && quick.stderr.ends_with(b"final\n"));
        let start = Instant::now();
        let slow = run_helper("5", Duration::from_secs(1));
        assert!(!slow.ok && slow.exit_code.is_none());
        assert!(start.elapsed() < Duration::from_secs(4));
    }

    #[test]
    fn git_drain_releases_the_permit_before_a_blocked_worker_finishes() {
        use std::sync::mpsc;
        for cancel_request in [false, true] {
            let budget = Arc::new(ReadBudget::default());
            let held = budget.clone();
            let (ready, exited) = mpsc::channel();
            let (release, wait) = mpsc::channel::<()>();
            let request = format!("git-drain-{cancel_request}");
            let id = request.clone();
            let worker = std::thread::spawn(move || {
                let timeout = Duration::from_secs(if cancel_request { 20 } else { 2 });
                scope_for(Some(id), timeout, || {
                    let mut command = Command::new("git");
                    command.arg("--version");
                    talk_with_budget(command, Box::new(move |_, mut stdout| {
                        let mut version = String::new();
                        stdout.read_to_string(&mut version).unwrap();
                        ready.send(version).unwrap();
                        // Simulate a worker that cannot finish when the process tree is dropped.
                        let _ = wait.recv_timeout(Duration::from_secs(8));
                    }), &held)
                })
            });
            assert!(exited.recv_timeout(Duration::from_secs(5)).unwrap().starts_with("git version"));
            if cancel_request {
                std::thread::sleep(Duration::from_millis(100));
                cancel(&request);
            }
            let start = Instant::now();
            let result = worker.join().unwrap();
            drop(release);
            assert!(start.elapsed() < Duration::from_secs(5));
            assert!(!result.ok && result.exit_code.is_none());
            assert_eq!(*budget.active.lock().unwrap(), 0);
        }
    }

    #[test]
    fn diagnostics_preserve_short_output_and_wrap_the_tail() {
        for len in [0, STDERR_LIMIT - 1, STDERR_LIMIT, STDERR_LIMIT + 1, 4 * STDERR_LIMIT + 37] {
            let input: Vec<u8> = (0..len).map(|i| (i % 251) as u8).collect();
            let output = git_stderr(input.as_slice());
            if len <= STDERR_LIMIT {
                assert_eq!(output, input);
            } else {
                assert_eq!(output.len(), STDERR_LIMIT);
                assert!(output.starts_with(&input[..STDERR_LIMIT / 2 - 7]));
                assert!(output.ends_with(&input[len - STDERR_LIMIT / 2..]));
            }
        }
    }

    #[test]
    fn staging_many_line_ending_warnings_preserves_the_index() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path();
        assert!(crate::git::run(path, &["init", "-q"]).ok);
        std::fs::write(path.join(".gitattributes"), b"*.txt text eol=crlf\n").unwrap();
        for i in 0..1000 {
            std::fs::write(path.join(format!("example-file-{i:04}.txt")), b"line\n").unwrap();
        }
        let result = crate::git::run(path, &["-c", "core.safecrlf=warn", "add", "-A"]);
        assert!(result.ok, "{}", result.stderr);
        assert!(result.stderr.contains("example-file-0000.txt"));
        assert!(result.stderr.contains("example-file-0999.txt"));
        assert!(result.stderr.len() <= 64 * 1024);
        let files = crate::git::run(path, &["ls-files", "-z"]);
        assert!(files.ok);
        assert_eq!(files.stdout.matches('\0').count(), 1001);
    }

    #[test]
    fn noisy_git_failure_keeps_the_real_error_and_exit_code() {
        let dir = tempfile::tempdir().unwrap();
        let mut command = crate::git::git_cmd(dir.path());
        command.args(["-c", "alias.noisy=!echo first >&2; i=0; while test $i -lt 3000; do echo another-long-warning-message >&2; i=$((i+1)); done; echo last >&2; exit 42", "noisy"]);
        let result = run_bytes(command, 64, None);
        assert!(!result.ok);
        assert_eq!(result.exit_code, Some(42));
        assert!(result.stderr.starts_with(b"first"));
        assert!(result.stderr.ends_with(b"last\n"));
        assert!(result.stderr.len() <= 64 * 1024);
    }

    #[test]
    fn oversized_reads_fail_instead_of_returning_partial_success() {
        let mut command = Command::new("git"); command.arg("--version");
        let result = run(command, 2, None); assert!(!result.ok); assert!(result.stderr.contains("budget"));
    }
}
