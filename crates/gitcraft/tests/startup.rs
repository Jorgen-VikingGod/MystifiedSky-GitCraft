#![cfg(target_os = "linux")]

//! Real CLI forwarding must not read a profile that belongs to a different process.

use craft_ipc::server::{Activate, Activation, ControlSink, FrameOpen, Frames, Server, ServerConfig};
use craft_ipc::{Discovery, LinkError, RuntimeDir};
use serde_json::{json, Value};
use std::fs;
use std::os::unix::fs::PermissionsExt;
use std::path::Path;
use std::process::{Child, Command, Output, Stdio};
use std::sync::{mpsc, Arc};
use std::time::{Duration, Instant};

struct Receive(mpsc::Sender<Value>);

impl Activate for Receive {
    fn activate(&self, _: Option<String>, _: Option<u32>, open: Option<Value>) -> Activation {
        self.0.send(open.unwrap_or(Value::Null)).unwrap();
        Activation::Yes
    }
}

struct Nothing;
impl ControlSink for Nothing {
    fn submit(&self, _: String, _: Value) -> Option<mpsc::Receiver<Value>> { None }
}
impl Frames for Nothing {
    fn open(&self, _: &serde_json::Map<String, Value>) -> Result<FrameOpen, LinkError> { Err(LinkError::NotReady("fixture".into())) }
    fn render(&self, _: &str, _: &Value) -> Result<(Value, Vec<u8>), LinkError> { Err(LinkError::NotReady("fixture".into())) }
    fn close_ticket(&self, _: &str) {}
}

fn profile() -> tempfile::TempDir {
    let root = tempfile::tempdir().unwrap();
    for name in ["home", "runtime", "tmp", "repo"] {
        fs::create_dir(root.path().join(name)).unwrap();
        fs::set_permissions(root.path().join(name), fs::Permissions::from_mode(0o700)).unwrap();
    }
    // Unusable regardless of whether the test runner itself has root privileges.
    fs::write(root.path().join("config"), b"keep config entry").unwrap();
    fs::write(root.path().join("state"), b"keep state entry").unwrap();
    root
}

fn command(root: &Path) -> Command {
    let binary = std::env::var_os("GITCRAFT_TEST_EXECUTABLE").unwrap_or_else(|| env!("CARGO_BIN_EXE_gitcraft").into());
    let mut command = Command::new(binary);
    command.arg(root.join("repo"))
        .env("HOME", root.join("home")).env_remove("LOCALAPPDATA")
        .env("XDG_CONFIG_HOME", root.join("config")).env("XDG_STATE_HOME", root.join("state"))
        .env("XDG_DATA_HOME", root.join("data")).env("XDG_RUNTIME_DIR", root.join("runtime"))
        .env("TMPDIR", root.join("tmp"))
        .env("DISPLAY", "").env("WAYLAND_DISPLAY", "").env("XDG_SESSION_TYPE", "x11")
        .env("GIT_CONFIG_GLOBAL", "/dev/null").env("GIT_CONFIG_NOSYSTEM", "1")
        .stdout(Stdio::piped()).stderr(Stdio::piped());
    command
}

fn wait(mut child: Child) -> Output {
    let deadline = Instant::now() + Duration::from_secs(15);
    while child.try_wait().unwrap().is_none() {
        if Instant::now() >= deadline { let _ = child.kill(); break; }
        std::thread::sleep(Duration::from_millis(10));
    }
    child.wait_with_output().unwrap()
}

fn server(runtime: &RuntimeDir, sender: mpsc::Sender<Value>) -> Server {
    Server::start(ServerConfig { app: "gitcraft".into(), app_version: "fixture".into(), instance: None,
        runtime: Some(runtime.clone()), tcp_port: None, sink: Arc::new(Nothing),
        activate: Arc::new(Receive(sender)), frames: Arc::new(Nothing) }).unwrap()
}

#[test]
fn secondary_forwards_without_opening_its_unused_profile() {
    for preparing in [false, true] {
        let fixture = profile();
        let root = fixture.path();
        let runtime = RuntimeDir::at(root.join("runtime/craft")).unwrap();
        let lock = fs::File::options().create(true).truncate(false).write(true).open(runtime.path().join("gitcraft.lock")).unwrap();
        lock.lock().unwrap();
        let (sent, received) = mpsc::channel();
        let mut running = if preparing { None } else { Some(server(&runtime, sent.clone())) };
        let mut child = command(root).spawn().unwrap();
        if preparing {
            std::thread::sleep(Duration::from_millis(200));
            let premature = child.try_wait().unwrap();
            running = Some(server(&runtime, sent));
            let output = wait(child);
            assert!(premature.is_none(), "a preparing primary must not cause profile access: {}", String::from_utf8_lossy(&output.stderr));
            assert!(output.status.success(), "{}", String::from_utf8_lossy(&output.stderr));
        } else {
            let output = wait(child);
            assert!(output.status.success(), "{}", String::from_utf8_lossy(&output.stderr));
        }
        let path = fs::canonicalize(root.join("repo")).unwrap();
        assert_eq!(received.recv_timeout(Duration::from_secs(2)).unwrap(), json!({"gitcraft":[{"kind":"repository","path":path.to_str().unwrap()}]}));
        assert!(received.try_recv().is_err(), "one launch produces one activation");
        assert_eq!(fs::read(root.join("config")).unwrap(), b"keep config entry");
        assert_eq!(fs::read(root.join("state")).unwrap(), b"keep state entry");
        assert!(!root.join("home/GitCraft").exists());
        running.take().unwrap().shutdown().unwrap();
    }
}

#[test]
fn a_blocked_real_primary_does_not_publish_or_lose_a_waiting_launch() {
    let fixture = profile();
    let root = fixture.path();
    fs::rename(root.join("config"), root.join("blocked-config")).unwrap();
    fs::rename(root.join("state"), root.join("blocked-state")).unwrap();
    fs::create_dir_all(root.join("config/gitcraft")).unwrap();
    let migration_lock = fs::File::options().create(true).truncate(false).write(true)
        .open(root.join("config/gitcraft/.migration.lock")).unwrap();
    migration_lock.lock().unwrap();
    let runtime = RuntimeDir::at(root.join("runtime/craft")).unwrap();
    let probe = fs::File::options().create(true).truncate(false).write(true).open(runtime.path().join("gitcraft.lock")).unwrap();
    let mut primary = command(root).spawn().unwrap();
    let deadline = Instant::now() + Duration::from_secs(5);
    let reserved = loop {
        match probe.try_lock() {
            Err(fs::TryLockError::WouldBlock) => break true,
            Ok(()) => { probe.unlock().unwrap(); }
            Err(error) => panic!("{error}"),
        }
        if Instant::now() >= deadline { break false; }
        std::thread::sleep(Duration::from_millis(10));
    };
    let mut secondary = command(root).env("XDG_CONFIG_HOME", root.join("blocked-config"))
        .env("XDG_STATE_HOME", root.join("blocked-state")).spawn().unwrap();
    std::thread::sleep(Duration::from_millis(200));
    let published = !Discovery::scan(&runtime).unwrap().is_empty();
    let premature = secondary.try_wait().unwrap();
    // Simulate a preparation failure while the real primary is blocked in migration.
    let _ = primary.kill();
    let _ = primary.wait();
    migration_lock.unlock().unwrap();
    let output = wait(secondary);
    assert!(reserved, "the primary should reserve its runtime lock before migration");
    assert!(!published, "an unprepared primary must not publish a server");
    assert!(premature.is_none(), "the secondary should wait, without an activation ACK");
    assert!(!output.status.success(), "the secondary must own its failed launch, not report successful forwarding");
    assert!(String::from_utf8_lossy(&output.stderr).contains("could not migrate"));
    assert!(Discovery::scan(&runtime).unwrap().is_empty());
    probe.try_lock().unwrap();
}

#[test]
fn a_failed_primary_releases_its_reservation_without_publication() {
    let fixture = profile();
    let root = fixture.path();
    let runtime = RuntimeDir::at(root.join("runtime/craft")).unwrap();
    let output = wait(command(root).spawn().unwrap());
    assert!(!output.status.success());
    assert!(String::from_utf8_lossy(&output.stderr).contains("could not migrate"));
    assert!(Discovery::scan(&runtime).unwrap().is_empty());
    let lock = fs::File::options().write(true).open(runtime.path().join("gitcraft.lock")).unwrap();
    lock.try_lock().unwrap();
}
