//! A lightweight advisory check. The byte token is still verified on every save.
use gitcraft_core::files::{content_token, repo_file};
use std::{
    fs, io,
    path::Path,
    sync::{
        atomic::{AtomicUsize, Ordering},
        mpsc,
    },
    time::{Duration, Instant, SystemTime},
};

type Stamp = Option<(SystemTime, u64)>;

// A network drive can block a filesystem call indefinitely. A permit is held by
// the worker itself, even when its editor has gone away. Never queue more work.
static ACTIVE: AtomicUsize = AtomicUsize::new(0);
struct Permit<'a>(&'a AtomicUsize);
impl<'a> Permit<'a> {
    fn acquire(count: &'a AtomicUsize) -> Option<Self> {
        count
            .try_update(Ordering::Relaxed, Ordering::Relaxed, |n| {
                (n < 2).then_some(n + 1)
            })
            .ok()
            .map(|_| Self(count))
    }
}
impl Drop for Permit<'_> {
    fn drop(&mut self) {
        self.0.fetch_sub(1, Ordering::Relaxed);
    }
}

fn inspect_repo(
    repo: &Path,
    file: &str,
    token: &str,
    previous: Option<(Stamp, bool)>,
) -> io::Result<(Stamp, bool)> {
    let root = repo.canonicalize()?;
    let path = repo_file(&root, file).map_err(io::Error::other)?;
    let mut component = root.clone();
    for part in path
        .strip_prefix(&root)
        .map_err(io::Error::other)?
        .components()
    {
        component.push(part);
        match fs::symlink_metadata(&component) {
            Ok(meta) => {
                #[cfg(windows)]
                let redirected =
                    std::os::windows::fs::MetadataExt::file_attributes(&meta) & 0x400 != 0;
                #[cfg(not(windows))]
                let redirected = meta.is_symlink();
                if redirected {
                    // Apply the same canonical containment and Git metadata checks as save.
                    let (target, _) = gitcraft_core::files::format_destination(&root, file)
                        .map_err(io::Error::other)?;
                    // Do not reopen a redirected path for a background content
                    // read. Its ancestors can be replaced after canonicalization.
                    // Monitor metadata only. Save still verifies the byte token.
                    let meta = fs::symlink_metadata(target)?;
                    if !meta.is_file() { return Ok((None,true)); }
                    let stamp = Some((meta.modified()?,meta.len()));
                    return Ok((stamp,previous.is_some_and(|(old,changed)| changed || old != stamp)));
                }
            }
            Err(e) if e.kind() == io::ErrorKind::NotFound => {
                return Ok((None, content_token(None) != token));
            }
            Err(e) => return Err(e),
        }
    }
    let target = path.canonicalize()?;
    if !target.starts_with(&root) {
        return Err(io::ErrorKind::PermissionDenied.into());
    }
    inspect(&target, token, previous)
}

#[derive(Default)]
pub struct Watch {
    token: String,
    checked: Option<(Stamp, bool)>,
    pending: Option<mpsc::Receiver<(Stamp, bool)>>,
    next: Option<Instant>,
    started: Option<Instant>,
}

fn inspect(path: &Path, token: &str, previous: Option<(Stamp, bool)>) -> io::Result<(Stamp, bool)> {
    let metadata = match fs::metadata(path) {
        Ok(m) if m.is_file() => m,
        Err(e) if e.kind() == io::ErrorKind::NotFound => {
            return Ok((None, content_token(None) != token));
        }
        _ => return Ok((None, true)),
    };
    let stamp = Some((metadata.modified()?, metadata.len()));
    if let Some((old, changed)) = previous
        && stamp == old
    {
        return Ok((old, changed));
    }
    // Do not load an arbitrarily large replacement into memory.
    use std::io::Read;
    const LIMIT: u64 = 32 * 1024 * 1024;
    if metadata.len() > LIMIT {
        return Ok((stamp, true));
    }
    let mut bytes = Vec::new();
    fs::File::open(path)?
        .take(LIMIT + 1)
        .read_to_end(&mut bytes)?;
    Ok((stamp, content_token(Some(&bytes)) != token))
}

impl Watch {
    pub fn changed(&mut self, ctx: &egui::Context, repo: &str, file: &str, token: &str) -> bool {
        if self.token != token {
            *self = Self {
                token: token.to_owned(),
                ..Default::default()
            };
        }
        if let Some(rx) = &self.pending {
            match rx.try_recv() {
                Ok(result) => {
                    self.checked = Some(result);
                    self.pending = None;
                }
                Err(mpsc::TryRecvError::Disconnected) => self.pending = None,
                Err(mpsc::TryRecvError::Empty) => {}
            }
        }
        let now = Instant::now();
        if self.pending.is_none() && self.next.is_none_or(|due| now >= due) {
            let Some(permit) = Permit::acquire(&ACTIVE) else {
                ctx.request_repaint_after(Duration::from_secs(3));
                return self.checked.is_some_and(|(_, changed)| changed);
            };
            let (repo, file) = (repo.to_owned(), file.to_owned());
            self.started = Some(now);
            let (tx, rx) = mpsc::channel();
            let (ctx, previous, token) = (ctx.clone(), self.checked, self.token.clone());
            self.next = Some(now + Duration::from_secs(3));
            self.pending = Some(rx);
            std::thread::spawn(move || {
                let _permit = permit;
                let result =
                    inspect_repo(Path::new(&repo), &file, &token, previous).unwrap_or((None, true));
                if tx.send(result).is_ok() {
                    ctx.request_repaint();
                }
            });
        }
        if self.pending.is_some()
            && let Some(started) = self.started
        {
            let timeout = started + Duration::from_secs(10);
            if now >= timeout {
                self.pending = None;
                self.checked = Some((None, true));
                self.next = Some(now + Duration::from_secs(3));
            } else {
                ctx.request_repaint_after(timeout.duration_since(now));
            }
        }
        if self.pending.is_none()
            && let Some(next) = self.next
        {
            ctx.request_repaint_after(next.saturating_duration_since(now));
        }
        self.checked.is_some_and(|(_, changed)| changed)
    }
}

#[test]
fn detects_replacement_deletion_and_restoration_without_writing() {
    let dir = tempfile::tempdir().unwrap();
    let file = dir.path().join("document");
    let token = content_token(Some(b"base"));
    fs::write(&file, b"base").unwrap();
    let initial = inspect(&file, &token, None).unwrap();
    assert!(!initial.1);
    fs::write(&file, b"external").unwrap();
    assert!(inspect(&file, &token, Some(initial)).unwrap().1);
    assert_eq!(fs::read(&file).unwrap(), b"external");
    fs::remove_file(&file).unwrap();
    let missing = inspect(&file, &token, None).unwrap();
    assert!(missing.1);
    fs::write(&file, b"base").unwrap();
    assert!(!inspect(&file, &token, Some(missing)).unwrap().1);
}

#[test]
fn watch_limits_outstanding_checks_across_editor_lifetimes() {
    let count = AtomicUsize::new(0);
    let first = Permit::acquire(&count).unwrap();
    let _second = Permit::acquire(&count).unwrap();
    assert!(Permit::acquire(&count).is_none());
    drop(first);
    assert!(Permit::acquire(&count).is_some());
}

#[test]
fn watch_rejects_redirection_before_reading_the_file() {
    let root = tempfile::tempdir().unwrap();
    let outside = tempfile::tempdir().unwrap();
    fs::write(outside.path().join("file"), "external").unwrap();
    assert!(inspect_repo(root.path(), "../file", "", None).is_err());
    #[cfg(unix)]
    std::os::unix::fs::symlink(outside.path(), root.path().join("link")).unwrap();
    #[cfg(windows)]
    if std::os::windows::fs::symlink_dir(outside.path(), root.path().join("link")).is_err() {
        return; // Windows can require the symbolic link privilege.
    }
    assert!(inspect_repo(root.path(), "link/file", "", None).is_err());
}

#[cfg(all(test, unix))]
#[test]
fn in_repo_link_watches_the_actual_file() {
    let root = tempfile::tempdir().unwrap();
    let file = root.path().join("real");
    fs::write(&file,b"one").unwrap();
    std::os::unix::fs::symlink("real",root.path().join("link")).unwrap();
    let token = content_token(Some(b"one"));
    let before = inspect_repo(root.path(),"link",&token,None).unwrap();
    assert!(!before.1);
    fs::write(file,b"updated").unwrap();
    assert!(inspect_repo(root.path(),"link",&token,Some(before)).unwrap().1);
}
