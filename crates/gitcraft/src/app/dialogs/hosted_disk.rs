//! The on-disk copy of the dialogs' hosted lists (`hostedCacheOnDisk`): the repository lists the
//! Clone dialog shows and the destination lists of the New Repository and Add Remote dialogs,
//! in one file under the app's state folder. It keeps names, addresses and target labels only —
//! never a token or another credential — and a copy that is missing, damaged or of another
//! format version is ignored and replaced, never an error the person using GitCraft sees.

use super::clone_picker::Choice;
use super::hosted_cache::Ttl;
use super::{App, CloneRepos, InitTargets};
use crate::app::Msg;
use gitcraft_core::hosting::Config;
use gitcraft_core::publishing::Target;
use gitcraft_core::settings_file::write_atomic;
use serde::{Deserialize, Serialize};
use std::collections::HashMap;
use std::fs::{self, File};
use std::io;
use std::path::{Path, PathBuf};
use std::sync::mpsc;
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

/// The format of the file. Anything written under another number is ignored and replaced, so an
/// older GitCraft never shows lists it cannot read correctly.
const VERSION: u32 = 1;

/// The whole copy: one entry per service, each holding what that service answered with.
#[derive(Serialize, Deserialize, Clone, Debug, PartialEq)]
struct Disk {
    version: u32,
    #[serde(default)]
    generation: u64,
    #[serde(default, skip_serializing_if = "HashMap::is_empty")]
    service_generations: HashMap<String, u64>,
    #[serde(default)]
    services: HashMap<String, ServiceEntries>,
}

impl Default for Disk {
    fn default() -> Self {
        Disk { version: VERSION, generation: 0, service_generations: HashMap::new(), services: HashMap::new() }
    }
}

/// A service's kept lists: what the Clone dialog showed, and where New Repository can publish.
#[derive(Serialize, Deserialize, Clone, Debug, Default, PartialEq)]
struct ServiceEntries {
    #[serde(default, skip_serializing_if = "Option::is_none")]
    repos: Option<Saved<Vec<StoredRepo>>>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    targets: Option<Saved<Vec<Target>>>,
}

/// A kept list with the account it was read for and the moment it was read.
#[derive(Serialize, Deserialize, Clone, Debug, PartialEq)]
struct Saved<T> {
    /// The service's account identity (a host or user name from the settings, never a token) as
    /// it was when the list was read. Lists read for another account are not shown again.
    account: String,
    /// Seconds since the Unix epoch, so a lifetime can retire the list across runs.
    kept_at: u64,
    list: T,
}

/// One repository choice of the Clone dialog, as it is kept on disk: what a person reads. The
/// searchable form of the name and the checked web address are rebuilt when it is restored.
#[derive(Serialize, Deserialize, Clone, Debug, PartialEq)]
pub(in crate::app) struct StoredRepo {
    name: String,
    url: String,
    private: bool,
}

impl StoredRepo {
    /// What the Clone dialog showed for one repository.
    pub(in crate::app) fn of(name: String, url: String, private: bool) -> StoredRepo {
        StoredRepo { name, url, private }
    }
}

impl Disk {
    /// Keep the Clone dialog's repository list for the service, as read for `account`.
    fn keep_repos(&mut self, service: &str, account: &str, kept_at: u64, repos: Vec<StoredRepo>) {
        self.services.entry(service.to_owned()).or_default().repos =
            Some(Saved { account: account.to_owned(), kept_at, list: repos });
    }

    /// Keep the destinations for the service, as read for `account`.
    fn keep_targets(&mut self, service: &str, account: &str, kept_at: u64, targets: Vec<Target>) {
        self.services.entry(service.to_owned()).or_default().targets =
            Some(Saved { account: account.to_owned(), kept_at, list: targets });
    }

    fn generation_for(&self, service: &str) -> Generation {
        Generation { all: self.generation, service: self.service_generations.get(service).copied().unwrap_or_default() }
    }

    /// Drop this service's lists and invalidate its outstanding reads.
    fn forget(&mut self, service: String) {
        self.services.remove(&service);
        *self.service_generations.entry(service).or_default() += 1;
    }

    /// Drop the saved lists and invalidate every outstanding read.
    fn forget_all(&mut self) {
        self.generation += 1;
        self.services.clear();
        self.service_generations.clear();
    }

    /// The lists that may be shown again: those read for the accounts signed in now, and, with a
    /// lifetime, those it has not retired yet. With "Until GitCraft closes" nothing comes back —
    /// a session's lists end when the session does, so the on-disk copy only helps with a
    /// lifetime or "Until refreshed".
    fn usable(self, ttl: Ttl, account: &impl Fn(&str) -> String) -> Disk {
        let mut disk = self;
        disk.services.retain(|service, entries| {
            let account_now = account(service);
            if entries.repos.as_ref().is_some_and(|saved| retired(ttl, saved, &account_now)) {
                entries.repos = None;
            }
            if entries.targets.as_ref().is_some_and(|saved| retired(ttl, saved, &account_now)) {
                entries.targets = None;
            }
            entries.repos.is_some() || entries.targets.is_some()
        });
        disk
    }
}

/// Whether a kept list must not be shown again: it was read for another account, the whole
/// session it belonged to is over, or its lifetime ended.
fn retired<T>(ttl: Ttl, saved: &Saved<T>, account_now: &str) -> bool {
    if saved.account != account_now {
        return true;
    }
    match ttl {
        Ttl::Session => true,
        Ttl::UntilRefreshed => false,
        Ttl::After(lifetime) => match kept_instant(saved.kept_at) {
            Some(kept_at) => kept_at.elapsed() > lifetime,
            // Older than this run's clock can name: retired.
            None => true,
        },
    }
}

/// When the list was read, as this run's clock says it. A moment in the future (the clock moved
/// back) reads as just now.
fn kept_instant(kept_at: u64) -> Option<Instant> {
    match SystemTime::now().duration_since(UNIX_EPOCH + Duration::from_secs(kept_at)) {
        Ok(age) => Instant::now().checked_sub(age),
        Err(_) => Some(Instant::now()),
    }
}

/// The account a service's lists belong to, from the service's settings alone: hosts and user
/// names, never a token. An empty identity (github.com and gitlab.com, where only the token says
/// who is signed in) keeps the lists keyed by service; an account change clears them instead.
pub(in crate::app) fn account_of(service: &str, config: &Config) -> String {
    let host = |h: &str| h.trim().trim_start_matches("https://").trim_start_matches("http://").trim_end_matches('/').to_lowercase();
    let user = |u: &str| u.trim().to_lowercase();
    match service {
        "github-enterprise" => host(&config.github_enterprise_host),
        "gitlab-self" => host(&config.gitlab_host),
        "bitbucket" => user(&config.bitbucket_user),
        "bitbucket-server" => format!("{}/{}", host(&config.bitbucket_server_host), user(&config.bitbucket_server_user)),
        "azure" => user(&config.azure_org),
        "azure-server" => host(&config.azure_server_collection),
        "gitea" => format!("{}/{}", host(&config.gitea_host), user(&config.gitea_user)),
        "forgejo" => format!("{}/{}", host(&config.forgejo_host), user(&config.forgejo_user)),
        "codeberg" => user(&config.codeberg_user),
        _ => String::new(),
    }
}

/// Where the lists are kept: `hosted-cache.json` in the app's state folder.
pub(in crate::app) fn path() -> PathBuf {
    gitcraft_core::paths::state_dir().join("hosted-cache.json")
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(in crate::app) struct Generation {
    all: u64,
    service: u64,
}

/// One ordered disk operation. Keep operations carry the generation from before the network
/// request, so a clear in another process can discard an older response.
pub(in crate::app) enum Operation {
    ReadGeneration { service: String, reply: mpsc::Sender<Generation> },
    Keep { generation: Generation, service: String, account: String, kept_at: u64, list: List },
    Forget(String),
    Clear,
    Remove,
    Repair,
}

pub(in crate::app) enum List {
    Repos(Vec<StoredRepo>),
    Targets(Vec<Target>),
}

fn optional_file(path: &Path) -> io::Result<Option<Vec<u8>>> {
    match fs::read(path) {
        Ok(bytes) => Ok(Some(bytes)),
        Err(error) if error.kind() == io::ErrorKind::NotFound => Ok(None),
        Err(error) => Err(error),
    }
}

fn json_error(error: serde_json::Error) -> io::Error {
    io::Error::new(io::ErrorKind::InvalidData, error)
}

/// When the copy is removed, keep a generation floor beside it so a stale response cannot
/// recreate the removed file. An old version of the file has generation zero.
fn load(path: &Path) -> io::Result<(Disk, bool)> {
    let bytes = optional_file(path)?;
    let floor = optional_file(&path.with_extension("json.generation"))?
        .map_or(Ok(0), |bytes| serde_json::from_slice::<u64>(&bytes).map_err(json_error))?;
    let empty = || Disk { generation: floor, ..Default::default() };
    let Some(bytes) = bytes else { return Ok((empty(), false)) };
    Ok(match serde_json::from_slice::<Disk>(&bytes) {
        Ok(disk) if disk.version != VERSION => (empty(), true),
        Ok(disk) if disk.generation >= floor => (disk, false),
        Ok(_) => (empty(), false),
        Err(_) => (empty(), true),
    })
}

fn save(path: &Path, disk: &Disk) -> io::Result<()> {
    write_atomic(path, &serde_json::to_vec_pretty(disk).map_err(json_error)?)
}

fn remove(path: &Path) -> io::Result<()> {
    match fs::remove_file(path) {
        Ok(()) => Ok(()),
        Err(error) if error.kind() == io::ErrorKind::NotFound => Ok(()),
        Err(error) => Err(error),
    }
}

/// Serialize the read, merge and replacement with other processes. Keep the lock file so
/// subsequent processes always lock the same file, including after removing the cached lists.
fn apply(path: &Path, operation: Operation) -> io::Result<()> {
    fs::create_dir_all(path.parent().ok_or(io::ErrorKind::InvalidInput)?)?;
    let lock = File::options().write(true).create(true).truncate(false).open(path.with_extension("json.lock"))?;
    lock.lock()?;
    let (mut disk, damaged) = load(path)?;
    match operation {
        Operation::ReadGeneration { service, reply } => {
            let _ = reply.send(disk.generation_for(&service));
            return Ok(());
        }
        Operation::Keep { generation, service, account, kept_at, list } => {
            if generation != disk.generation_for(&service) {
                return Ok(());
            }
            match list {
                List::Repos(repos) => disk.keep_repos(&service, &account, kept_at, repos),
                List::Targets(targets) => disk.keep_targets(&service, &account, kept_at, targets),
            }
        }
        Operation::Forget(service) => disk.forget(service),
        Operation::Clear => disk.forget_all(),
        Operation::Remove => {
            let floor = disk.generation + 1;
            write_atomic(&path.with_extension("json.generation"), &serde_json::to_vec(&floor).map_err(json_error)?)?;
            return remove(path);
        }
        Operation::Repair if !damaged => return Ok(()),
        Operation::Repair => {}
    }
    save(path, &disk)
}

impl App {
    /// Record the disk generation after earlier changes from this window and before starting
    /// the network fetch. The fetch worker can wait for the response away from the UI thread.
    pub(super) fn hosted_disk_generation(&mut self, service: &str) -> Option<mpsc::Receiver<Generation>> {
        if !self.hosted_disk_enabled {
            return None;
        }
        let (reply, receive) = mpsc::channel();
        self.queue_hosted_disk(Operation::ReadGeneration { service: service.to_owned(), reply });
        Some(receive)
    }

    pub(super) fn keep_hosted_repos(&mut self, generation: Generation, service: &str, repos: &[Choice]) {
        self.keep_hosted(generation, service, List::Repos(repos.iter().map(StoredRepo::from).collect()));
    }

    pub(super) fn keep_hosted_targets(&mut self, generation: Generation, service: &str, targets: &[Target]) {
        self.keep_hosted(generation, service, List::Targets(targets.to_vec()));
    }

    fn keep_hosted(&mut self, generation: Generation, service: &str, list: List) {
        if self.hosted_disk_enabled {
            let account = account_of(service, &self.hosting_config());
            self.queue_hosted_disk(Operation::Keep {
                generation, service: service.to_owned(), account, kept_at: kept_at_now(), list,
            });
        }
    }

    /// Drop this service's cached lists. Other services can still be restored next time.
    pub(crate) fn forget_hosted(&mut self, service: &str) {
        if self.hosted_disk_enabled {
            self.queue_hosted_disk(Operation::Forget(service.to_owned()));
        }
    }

    pub(crate) fn forget_all_hosted(&mut self) {
        if !self.hosted_disk_enabled && self.settings.flag("hostedCacheOnDisk", false) {
            // A profile can enable persistence in the same change that replaces its hosts.
            self.hosted_disk_enabled = true;
        }
        if self.hosted_disk_enabled {
            self.queue_hosted_disk(Operation::Clear);
        }
    }

    /// Restore the lists at startup or when the copy is enabled. The worker rechecks a damaged
    /// file before repairing it in case another process has already replaced it.
    pub(crate) fn load_hosted_disk(&mut self) {
        if self.hosted_disk_enabled || !self.settings.flag("hostedCacheOnDisk", false) {
            return;
        }
        self.hosted_disk_enabled = true;
        if self.hosted_disk_writing {
            // A disable in this window is still removing the previous copy.
            return;
        }
        match load(&path()) {
            Ok((disk, damaged)) => {
                let config = self.hosting_config();
                let usable = disk.usable(self.hosted_ttl(), &|service| account_of(service, &config));
                self.restore_hosted_disk(usable);
                if damaged {
                    self.queue_hosted_disk(Operation::Repair);
                }
            }
            Err(error) => eprintln!("GitCraft: the saved hosting lists could not be read: {error}"),
        }
    }

    pub(crate) fn unload_hosted_disk(&mut self) {
        if std::mem::take(&mut self.hosted_disk_enabled) {
            self.queue_hosted_disk(Operation::Remove);
        }
    }

    /// Restore lists that passed the lifetime and account checks, with their original read time.
    fn restore_hosted_disk(&mut self, disk: Disk) {
        for (service, entries) in disk.services {
            if let Some(saved) = entries.repos
                && let Some(kept_at) = kept_instant(saved.kept_at)
            {
                let repos = saved.list.into_iter().map(|repo| Choice::from_stored(repo.name, repo.url, repo.private)).collect();
                self.clone_repos.insert_at(&service, CloneRepos::Ready(repos), kept_at);
            }
            if let Some(saved) = entries.targets
                && let Some(kept_at) = kept_instant(saved.kept_at)
            {
                self.init_targets.insert_at(&service, InitTargets::Ready(saved.list), kept_at);
            }
        }
    }

    fn queue_hosted_disk(&mut self, operation: Operation) {
        self.hosted_disk_queue.push(operation);
        self.flush_hosted_disk();
    }

    fn flush_hosted_disk(&mut self) {
        if self.hosted_disk_writing || self.hosted_disk_queue.is_empty() {
            return;
        }
        self.hosted_disk_writing = true;
        let operations = std::mem::take(&mut self.hosted_disk_queue);
        self.spawn(move || {
            let path = path();
            for operation in operations {
                if let Err(error) = apply(&path, operation) {
                    eprintln!("GitCraft: the saved hosting lists could not be updated: {error}");
                }
            }
            Msg::Apply(Box::new(|app: &mut App| {
                app.hosted_disk_writing = false;
                app.flush_hosted_disk();
            }))
        });
    }
}

/// The moment a list answered, as seconds since the Unix epoch.
fn kept_at_now() -> u64 {
    SystemTime::now().duration_since(UNIX_EPOCH).map(|since| since.as_secs()).unwrap_or_default()
}

#[cfg(test)]
mod tests {
    use super::*;
    use gitcraft_core::hosting;

    fn repo(name: &str, url: &str) -> StoredRepo {
        StoredRepo { name: name.into(), url: url.into(), private: false }
    }

    fn target(id: &str) -> Target {
        Target { id: id.into(), label: format!("Team {id}") }
    }

    fn written(path: &Path) -> Disk {
        let mut disk = Disk::default();
        disk.keep_repos("github", "", kept_at_now(), vec![repo("acme/api", "https://github.com/acme/api")]);
        disk.keep_repos("gitea", "git.example.org/alice", kept_at_now(), vec![repo("acme/web", "https://git.example.org/acme/web")]);
        disk.keep_targets("github", "", kept_at_now(), vec![target("acme")]);
        save(path, &disk).unwrap();
        disk
    }

    #[test]
    fn a_round_trip_through_the_file_keeps_every_list() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("hosted-cache.json");
        let disk = written(&path);
        let (loaded, damaged) = load(&path).unwrap();
        assert!(!damaged, "a copy this version wrote can be read again");
        assert_eq!(loaded, disk);
    }

    #[test]
    fn a_damaged_or_foreign_copy_is_ignored_and_replaced() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("hosted-cache.json");
        for body in ["", "not json at all", r#"{"version":99,"services":{}}"#, r#"{"services":{}}"#, "[1,2,3]"] {
            std::fs::write(&path, body).unwrap();
            let (disk, damaged) = load(&path).unwrap();
            assert!(damaged && disk.services.is_empty(), "{body} holds nothing usable");
            save(&path, &disk).unwrap();
            let (reread, damaged) = load(&path).unwrap();
            assert!(!damaged, "the replaced copy reads again");
            assert_eq!(reread, Disk::default());
        }
    }

    #[test]
    fn a_missing_copy_is_empty_and_not_rewritten_for_its_own_sake() {
        let dir = tempfile::tempdir().unwrap();
        let (disk, damaged) = load(&dir.path().join("hosted-cache.json")).unwrap();
        assert_eq!(disk, Disk::default());
        assert!(!damaged);
    }

    #[test]
    fn lists_of_other_accounts_and_expired_lists_are_not_shown_again() {
        let mut disk = Disk::default();
        let now = kept_at_now();
        disk.keep_repos("gitea", "git.example.org/alice", now, vec![repo("acme/web", "https://git.example.org/acme/web")]);
        disk.keep_repos("forgejo", "git.example.org/bob", now, vec![repo("acme/ops", "https://git.example.org/acme/ops")]);
        disk.keep_repos("github", "", now, vec![repo("acme/api", "https://github.com/acme/api")]);
        disk.keep_targets("gitea", "git.example.org/alice", now, vec![target("acme")]);
        let config = hosting::Config { gitea_host: "https://Git.Example.org".into(), gitea_user: "alice".into(), ..Default::default() };
        let account = |service: &str| account_of(service, &config);
        // The gitea lists belong to alice's account there; the forgejo ones to someone else's.
        let usable = disk.clone().usable(Ttl::UntilRefreshed, &account);
        assert!(usable.services.contains_key("gitea") && usable.services.contains_key("github"));
        assert!(!usable.services.contains_key("forgejo"), "lists read for another account are dropped");
        assert_eq!(usable.services["gitea"].targets.as_ref().unwrap().list, vec![target("acme")]);
        // With a lifetime, an old list retires and a young one stays.
        let mut disk = Disk::default();
        disk.keep_repos("github", "", now - 6 * 60, vec![repo("acme/api", "https://github.com/acme/api")]);
        disk.keep_targets("github", "", now - 60, vec![target("acme")]);
        let usable = disk.clone().usable(Ttl::After(Duration::from_secs(5 * 60)), &account);
        assert!(usable.services["github"].repos.is_none(), "the repository list outlived its lifetime");
        assert!(usable.services["github"].targets.is_some(), "the destinations are still young enough");
        let usable = disk.usable(Ttl::UntilRefreshed, &account);
        assert!(usable.services["github"].repos.is_some(), "until refreshed, lists never age on their own");
    }

    #[test]
    fn with_the_session_lifetime_nothing_comes_back_from_the_file() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("hosted-cache.json");
        written(&path);
        let (disk, damaged) = load(&path).unwrap();
        assert!(!damaged);
        let usable = disk.usable(Ttl::Session, &|_| String::new());
        assert!(usable.services.is_empty(), "a session's lists end when the session does");
    }

    #[test]
    fn a_clock_that_moved_back_reads_lists_as_brand_new() {
        let mut disk = Disk::default();
        let future = kept_at_now() + 60 * 60 * 24 * 365;
        disk.keep_repos("github", "", future, vec![repo("acme/api", "https://github.com/acme/api")]);
        let usable = disk.usable(Ttl::After(Duration::from_secs(60)), &|_| String::new());
        assert!(usable.services.contains_key("github"), "a list from after a clock change is not retired as ancient");
    }

    fn keep(generation: Generation, service: &str, list: List) -> Operation {
        Operation::Keep { generation, service: service.into(), account: String::new(), kept_at: kept_at_now(), list }
    }

    #[test]
    fn concurrent_writers_merge_their_own_lists() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("hosted-cache.json");
        let gate = std::sync::Barrier::new(2);
        std::thread::scope(|scope| {
            scope.spawn(|| {
                gate.wait();
                apply(&path, keep(Generation::default(), "github", List::Repos(vec![repo("acme/api", "https://github.com/acme/api")]))).unwrap();
            });
            scope.spawn(|| {
                gate.wait();
                apply(&path, keep(Generation::default(), "github", List::Targets(vec![target("acme")]))).unwrap();
                apply(&path, keep(Generation::default(), "gitlab", List::Targets(vec![target("team")]))).unwrap();
            });
        });
        let (disk, damaged) = load(&path).unwrap();
        assert!(!damaged);
        assert!(disk.services["github"].repos.is_some());
        assert!(disk.services["github"].targets.is_some());
        assert!(disk.services["gitlab"].targets.is_some());
    }

    #[test]
    fn stale_reads_cannot_restore_a_forgotten_service() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("hosted-cache.json");
        written(&path);
        apply(&path, Operation::Forget("github".into())).unwrap();
        apply(&path, keep(Generation::default(), "github", List::Targets(vec![target("stale")]))).unwrap();
        apply(&path, keep(Generation::default(), "gitea", List::Targets(vec![target("team")]))).unwrap();
        let (disk, _) = load(&path).unwrap();
        assert!(!disk.services.contains_key("github"));
        assert_eq!(disk.services["gitea"].targets.as_ref().unwrap().list, vec![target("team")]);
        let (reply, receive) = mpsc::channel();
        apply(&path, Operation::ReadGeneration { service: "github".into(), reply }).unwrap();
        apply(&path, keep(receive.recv().unwrap(), "github", List::Targets(vec![target("fresh")]))).unwrap();
        assert_eq!(load(&path).unwrap().0.services["github"].targets.as_ref().unwrap().list, vec![target("fresh")]);
        apply(&path, Operation::Clear).unwrap();
        apply(&path, keep(disk.generation_for("github"), "github", List::Targets(vec![target("stale")]))).unwrap();
        assert!(load(&path).unwrap().0.services.is_empty());
    }

    #[test]
    fn switching_the_copy_off_takes_its_file_away_and_rejects_an_old_read() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("hosted-cache.json");
        written(&path);
        apply(&path, Operation::Remove).unwrap();
        apply(&path, keep(Generation::default(), "github", List::Targets(vec![target("stale")]))).unwrap();
        assert!(!path.exists());
        let current = load(&path).unwrap().0.generation_for("github");
        apply(&path, keep(current, "github", List::Targets(vec![target("fresh")]))).unwrap();
        assert!(path.exists());
        apply(&path, Operation::Remove).unwrap();
        apply(&path, Operation::Remove).unwrap();
        assert!(!path.exists());
    }
}
