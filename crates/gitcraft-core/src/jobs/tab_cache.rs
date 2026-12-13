//! Only Git sees credentials. Its cache daemon gets its own process tree because
//! closing a network job kills that job's descendants, even on success.
use super::Jobs;
use crate::{git, process_tree::ProcessTree};
use std::{io::{Read, Write}, path::Path, process::{Child, Command, Stdio}, sync::{Arc, Mutex, Weak, mpsc}, time::Duration};

#[derive(Default)]
pub(super) struct TabCache(Mutex<Option<Daemon>>);

// Capture the registration at UI dispatch. Queued work cannot acquire the
// authority of a replacement tab or retain a cache after Forget all.
pub struct TabJob(Weak<TabCache>);
thread_local! {
    static ACTIVE: std::cell::RefCell<Weak<TabCache>> = const { std::cell::RefCell::new(Weak::new()) };
}

impl TabJob {
    pub fn run<T>(self, job: impl FnOnce() -> T) -> T {
        struct Restore(Weak<TabCache>);
        impl Drop for Restore {
            fn drop(&mut self) { ACTIVE.set(std::mem::take(&mut self.0)); }
        }
        let _restore = Restore(ACTIVE.replace(self.0));
        job()
    }
}

struct Daemon {
    child: Child,
    tree: ProcessTree,
    socket: String,
    _private: tempfile::TempDir,
}

impl Drop for Daemon {
    fn drop(&mut self) {
        self.tree.kill();
        let _ = self.child.wait();
    }
}

impl Daemon {
    fn start() -> Option<Self> {
        // Git for Windows must create the socket's immediate parent itself.
        let private = tempfile::Builder::new().prefix("gc-").tempdir().ok()?;
        let path = private.path().join("git").join("s");
        let socket = path.to_str()?.to_owned();
        #[cfg(windows)]
        let socket = socket.replace('\\', "/");
        if !path.is_absolute() || socket.len() >= 104 { return None; }
        #[cfg(not(unix))]
        let mut cmd = git::git_cmd(private.path());
        // A pipe owned by the desktop closes even on a crash. The Unix
        // supervisor then terminates its child. Windows uses kill-on-close.
        #[cfg(unix)]
        let mut cmd = {
            let mut sh = Command::new("/bin/sh");
            sh.current_dir(private.path()).args(["-c", r#""$@" </dev/null &
pid=$!
read -r unused
kill "$pid" 2>/dev/null
wait "$pid""#, "gitcraft-cache", &crate::prefs::git_program()]);
            sh
        };
        cmd.args(["credential-cache--daemon", &socket])
            .stdin(Stdio::piped()).stdout(Stdio::piped()).stderr(Stdio::null());
        let (child, tree) = ProcessTree::spawn(&mut cmd).ok()?;
        let mut daemon = Self { child, tree, socket, _private: private };
        let mut output = daemon.child.stdout.take()?;
        let (send, recv) = mpsc::channel();
        std::thread::spawn(move || {
            let mut ready = [0; 3];
            let _ = send.send(output.read_exact(&mut ready).is_ok() && ready == *b"ok\n");
        });
        if !recv.recv_timeout(Duration::from_secs(2)).ok()? { return None; }
        // Empty daemons exit after 30 seconds, potentially during the first
        // prompt. A non-HTTPS marker keeps this socket alive independently of
        // the one-hour expiry of real answers. It never matches an HTTPS job.
        let mut marker = git::git_cmd(daemon._private.path())
            .args(["credential-cache", "--socket", &daemon.socket, "--timeout", "86400", "store"])
            .stdin(Stdio::piped()).stdout(Stdio::null()).stderr(Stdio::null()).spawn().ok()?;
        let written = writeln!(marker.stdin.take()?, "protocol=gitcraft-tab\nhost=keepalive.invalid\nusername=marker\npassword=marker\n");
        (marker.wait().ok()?.success() && written.is_ok()).then_some(daemon)
    }
}

impl TabCache {
    fn attach(&self, cmd: &mut Command, origin: &str) {
        let mut cache = self.0.lock().unwrap();
        if !cache.as_mut().is_some_and(|d| matches!(d.child.try_wait(), Ok(None))) {
            *cache = Daemon::start();
        }
        let Some(daemon) = cache.as_ref() else { return };
        // Quote the environment expansion, never interpolate a path into shell code.
        cmd.env("GITCRAFT_TAB_SOCKET", &daemon.socket)
            .env("GIT_CONFIG_COUNT", "1")
            .env("GIT_CONFIG_KEY_0", format!("credential.{origin}.helper"))
            .env("GIT_CONFIG_VALUE_0", r#"cache --timeout=3600 --socket="$GITCRAFT_TAB_SOCKET""#);
    }
}

// A helper scoped to a user or path may not match an origin-only query.
// Avoid putting remote userinfo or paths on a command line. Defer to Git
// whenever a more specific helper exists anywhere on this origin.
fn scoped_helper(dir: &Path, origin: &str) -> bool {
    let Ok(keys) = git::git_cmd(dir).args(["config", "--null", "--name-only", "--get-regexp", r"^credential\..+\.helper$"]).output() else { return true };
    if !keys.status.success() { return keys.status.code() != Some(1); }
    keys.stdout.split(|byte| *byte == 0).filter(|k| !k.is_empty()).any(|key| {
        let scope = std::str::from_utf8(key).ok()
            .and_then(|k| k.strip_prefix("credential.")).and_then(|k| k.strip_suffix(".helper"));
        let Some(scope) = scope else { return true };
        scope.contains('*') || url::Url::parse(scope).map_or(true, |url| url.origin().ascii_serialization() == origin)
    })
}

impl Jobs {
    pub fn tab_job(&self, dir: &Path) -> TabJob {
        TabJob(self.tabs.lock().unwrap().get(dir).map(Arc::downgrade).unwrap_or_default())
    }

    fn active_tab(&self, dir: &Path) -> Option<Weak<TabCache>> {
        let tabs = self.tabs.lock().unwrap();
        let current = Arc::downgrade(tabs.get(dir)?);
        ACTIVE.with_borrow(|active| active.ptr_eq(&current).then_some(current))
    }

    // GitCraft keeps one repository tab per folder, including restored tabs.
    pub fn open_tab(&self, dir: &Path) {
        self.tabs.lock().unwrap().insert(dir.to_owned(), Arc::default());
    }

    pub fn close_tab(&self, dir: &Path) {
        let removed = self.tabs.lock().unwrap().remove(dir);
        drop(removed);
    }

    pub fn forget_tab_credentials(&self) {
        let old: Vec<_> = self.tabs.lock().unwrap().values_mut().map(std::mem::take).collect();
        drop(old);
    }

    pub(super) fn tab_credentials(&self, cmd: &mut Command, dir: &Path, origins: &str) {
        // Leave configured accounts, inherited Git config and ambiguous destinations alone.
        if !origins.starts_with("https://") || origins.contains(' ') || std::env::var_os("GIT_CONFIG_COUNT").is_some()
            || cmd.get_envs().any(|(key, _)| key == "GIT_CONFIG_COUNT") { return; }
        let Some(tab) = self.active_tab(dir) else { return };
        let Ok(config) = git::git_cmd(dir).args(["config", "--get-urlmatch", "credential.helper", origins]).output() else { return };
        // An explicit empty helper resets Git's list and is also a user choice.
        if config.status.code() != Some(1) || scoped_helper(dir, origins) { return; }
        if let Some(tab) = tab.upgrade() { tab.attach(cmd, origins); }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    // Exercise Git independently of the application startup path. Builds
    // without Unix sockets and machines with long temp paths can lack a cache.
    fn cache_available() -> bool {
        let dir = tempfile::tempdir().unwrap();
        let socket = dir.path().join("probe/s");
        let socket = socket.to_str().unwrap().replace('\\', "/");
        if socket.len() >= 104 { return false; }
        let mut child = git::git_cmd(dir.path()).args(["credential-cache", "--socket", &socket, "--timeout", "10", "store"])
            .stdin(Stdio::piped()).stdout(Stdio::null()).stderr(Stdio::null()).spawn().unwrap();
        let _ = writeln!(child.stdin.take().unwrap(), "protocol=https\nhost=fixture.invalid\nusername=test\npassword=fixture\n");
        let available = child.wait().unwrap().success() && Path::new(&socket).exists();
        let _ = git::git_cmd(dir.path()).args(["credential-cache", "--socket", &socket, "exit"]).output();
        available
    }

    #[test]
    fn tab_cache_defers_to_user_and_path_specific_helpers() {
        let dir = tempfile::tempdir().unwrap();
        let dir = dir.path();
        assert!(git::git_cmd(dir).args(["init", "-q"]).status().unwrap().success());
        for key in ["credential.https://fixture.invalid/team.helper", "credential.https://test@fixture.invalid.helper"] {
            assert!(git::git_cmd(dir).args(["config", key, "fixture"]).status().unwrap().success());
            assert!(scoped_helper(dir, "https://fixture.invalid"));
            assert!(git::git_cmd(dir).args(["config", "--unset", key]).status().unwrap().success());
        }
    }

    #[test]
    fn tab_cache_respects_existing_helpers_and_account_config() {
        let jobs = Jobs::default();
        let dir = tempfile::tempdir().unwrap();
        let dir = dir.path();
        let origin = "https://fixture.invalid";
        jobs.open_tab(dir);
        assert!(git::git_cmd(dir).args(["init", "-q"]).status().unwrap().success());
        assert!(git::git_cmd(dir).args(["config", "credential.helper", "fixture"]).status().unwrap().success());
        let mut cmd = git::git_cmd(dir);
        jobs.tab_job(dir).run(|| jobs.tab_credentials(&mut cmd, dir, origin));
        assert!(!cmd.get_envs().any(|(k, _)| k == "GITCRAFT_TAB_SOCKET"));
        assert!(git::git_cmd(dir).args(["config", "credential.helper", ""]).status().unwrap().success());
        cmd.env("GIT_CONFIG_COUNT", "2");
        jobs.tab_job(dir).run(|| jobs.tab_credentials(&mut cmd, dir, origin));
        assert!(!cmd.get_envs().any(|(k, _)| k == "GITCRAFT_TAB_SOCKET"));
        let mut plain = git::git_cmd(dir);
        jobs.tab_job(dir).run(|| jobs.tab_credentials(&mut plain, dir, origin));
        assert!(!plain.get_envs().any(|(k, _)| k == "GITCRAFT_TAB_SOCKET"));
    }

    #[cfg(unix)]
    #[test]
    fn desktop_pipe_eof_stops_the_cache() {
        if !cache_available() { return; }
        let mut daemon = Daemon::start().unwrap();
        drop(daemon.child.stdin.take());
        for _ in 0..100 {
            if daemon.child.try_wait().unwrap().is_some() {
                assert!(std::os::unix::net::UnixStream::connect(&daemon.socket).is_err());
                return;
            }
            std::thread::sleep(Duration::from_millis(20));
        }
        panic!("cache survived desktop pipe closure");
    }

    #[test]
    fn queued_jobs_cannot_use_a_replacement_cache() {
        let jobs = Jobs::default();
        let dir = Path::new("fixture");
        jobs.open_tab(dir);
        let queued = jobs.tab_job(dir);
        jobs.close_tab(dir);
        jobs.open_tab(dir);
        queued.run(|| assert!(jobs.active_tab(dir).is_none()));
        jobs.tab_job(dir).run(|| {
            assert!(jobs.active_tab(dir).is_some());
            jobs.forget_tab_credentials();
            assert!(jobs.active_tab(dir).is_none());
        });
    }

    #[test]
    fn tab_cache_reuses_only_approved_answers_and_forgets_them() { reuse(Duration::ZERO); }

    #[test]
    #[ignore = "waits beyond Git's idle cache deadline"]
    fn delayed_first_sign_in() { reuse(Duration::from_secs(32)); }

    fn reuse(delay: Duration) {
        if !cache_available() { eprintln!("Git credential-cache unavailable"); return; }
        let jobs = Jobs::default();
        let a = tempfile::tempdir().unwrap();
        let b = tempfile::tempdir().unwrap();
        let origin = "https://fixture.invalid";
        let run = |dir: &Path, action: &str| {
            let tab = jobs.tabs.lock().unwrap().get(dir).unwrap().clone();
            let mut cmd = git::git_cmd(dir);
            tab.attach(&mut cmd, origin);
            cmd.env("GIT_CONFIG_NOSYSTEM", "1").env("GIT_CONFIG_GLOBAL", dir.join("empty"))
                .env("GIT_ASKPASS", "false").args(["credential", action]);
            let mut child = cmd.stdin(Stdio::piped()).stdout(Stdio::piped()).stderr(Stdio::piped()).spawn().unwrap();
            let extra = if action == "approve" { "username=test\npassword=fixture\n" } else { "" };
            writeln!(child.stdin.take().unwrap(), "url={origin}\n{extra}").unwrap();
            let out = child.wait_with_output().unwrap();
            if action == "fill" { return out.status.success() && out.stdout.windows(16).any(|w| w == b"password=fixture"); }
            assert!(out.status.success(), "{:?}", out.stderr);
            true
        };
        let (a,b) = (a.path(), b.path());
        jobs.open_tab(a);
        jobs.open_tab(b);
        assert!(!run(a, "fill"));
        std::thread::sleep(delay);
        assert!(jobs.tabs.lock().unwrap()[a].0.lock().unwrap().as_mut().unwrap().child.try_wait().unwrap().is_none());
        run(a, "approve");
        assert!(run(a, "fill"));
        assert!(!run(b, "fill"));
        run(a, "reject");
        assert!(!run(a, "fill"));
        run(a, "approve");
        jobs.forget_tab_credentials();
        assert!(!run(a, "fill"));
        run(a, "approve");
        let socket = jobs.tabs.lock().unwrap()[a].0.lock().unwrap().as_ref().unwrap().socket.clone();
        jobs.close_tab(a);
        assert!(!Path::new(&socket).exists());
        jobs.open_tab(a);
        assert!(!run(a, "fill"));
    }
}
