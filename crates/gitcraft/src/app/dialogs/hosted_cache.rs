//! A session cache of what a dialog's hosted sources answered, shared by the Clone and
//! New/Init dialogs: one entry per service, one read per service at a time, and a generation
//! that drops replies that raced a connect or disconnect.

use std::collections::HashMap;
use std::time::{Duration, Instant};

/// How long a kept answer stays usable. The dialogs read the choice from
/// Preferences > Experimental (`hostedCacheTtl`) and put it on their caches.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(in crate::app) enum Ttl {
    /// The answer lives until GitCraft closes (the default).
    #[default]
    Session,
    /// The answer lives this long after it was read.
    After(Duration),
    /// The answer never ages; Refresh or an account change is the only way to drop it.
    UntilRefreshed,
}

impl Ttl {
    /// The lifetime a `hostedCacheTtl` setting names; anything unknown keeps the default.
    pub(in crate::app) fn of(setting: &str) -> Ttl {
        match setting {
            "5m" => Ttl::After(Duration::from_secs(5 * 60)),
            "15m" => Ttl::After(Duration::from_secs(15 * 60)),
            "1h" => Ttl::After(Duration::from_secs(60 * 60)),
            "1d" => Ttl::After(Duration::from_secs(24 * 60 * 60)),
            "refresh" => Ttl::UntilRefreshed,
            _ => Ttl::Session,
        }
    }

    /// Whether an answer read `age` ago may still be shown.
    fn allows(self, age: Duration) -> bool {
        match self {
            Ttl::Session | Ttl::UntilRefreshed => true,
            Ttl::After(lifetime) => age <= lifetime,
        }
    }
}

/// One kept answer with the moment it was read, so a lifetime can retire it.
struct Kept<T> {
    value: T,
    kept_at: Instant,
}

/// What each hosting service last answered with, kept in memory for the chosen lifetime. A
/// failed read is never kept (the caller decides what `finish` allows it to keep), so Refresh
/// can try that service again.
pub(in crate::app) struct HostedCache<T> {
    entries: HashMap<String, Kept<T>>,
    /// The reads in flight, by service, so one service never reads twice at once.
    in_flight: HashMap<String, u64>,
    /// Counts the cache generations, so a read that raced a connect or disconnect cannot refill
    /// the cache with what the accounts showed before.
    generation: u64,
    /// How long an answer stays usable. Read at every look, so a change applies at once.
    ttl: Ttl,
}

impl<T> Default for HostedCache<T> {
    fn default() -> Self {
        HostedCache { entries: HashMap::new(), in_flight: HashMap::new(), generation: 0, ttl: Ttl::default() }
    }
}

impl<T> HostedCache<T> {
    /// Keep answers for this lifetime from now on: an answer older than it reads as missing at
    /// once, and younger ones (and answers read later) stay.
    pub(in crate::app) fn set_ttl(&mut self, ttl: Ttl) {
        self.ttl = ttl;
    }

    /// What the service last answered with, if its lifetime allows.
    pub(in crate::app) fn get(&self, service: &str) -> Option<&T> {
        self.get_at(service, Instant::now())
    }

    /// The same look, judged by `now` instead of the clock (what the on-disk copy's tests use).
    pub(in crate::app) fn get_at(&self, service: &str, now: Instant) -> Option<&T> {
        let kept = self.entries.get(service)?;
        let age = now.duration_since(kept.kept_at);
        self.ttl.allows(age).then_some(&kept.value)
    }

    /// Keep what the service answered with, read now.
    pub(in crate::app) fn insert(&mut self, service: &str, value: T) {
        self.insert_at(service, value, Instant::now());
    }

    /// Keep what the service answered with, as if it had been read at `kept_at` (the on-disk
    /// copy restores answers with the moment they were first read).
    pub(in crate::app) fn insert_at(&mut self, service: &str, value: T, kept_at: Instant) {
        self.entries.insert(service.to_owned(), Kept { value, kept_at });
    }

    /// Forget the service's answer, so the next look reads it again.
    pub(in crate::app) fn remove(&mut self, service: &str) {
        self.entries.remove(service);
    }

    /// Whether a read for the service is running.
    pub(in crate::app) fn reading(&self, service: &str) -> bool {
        self.in_flight.contains_key(service)
    }

    /// Mark the service's read of `request` as running.
    pub(in crate::app) fn begin(&mut self, service: &str, request: u64) {
        self.in_flight.insert(service.to_owned(), request);
    }

    /// The service's read of `request` finished: release its place, and say whether its result
    /// still fits this cache (a connect or disconnect overtook it otherwise).
    pub(in crate::app) fn finish(&mut self, service: &str, generation: u64, request: u64) -> bool {
        if self.generation != generation || self.in_flight.get(service) != Some(&request) {
            return false;
        }
        self.in_flight.remove(service);
        true
    }

    /// Which generation of the accounts the cache is on.
    pub(in crate::app) fn generation(&self) -> u64 {
        self.generation
    }

    /// The accounts changed: what is cached is out of date, and reads in flight are of an older
    /// generation, so they cannot refill the cache.
    pub(in crate::app) fn hosting_changed(&mut self) {
        self.entries.clear();
        self.in_flight.clear();
        self.generation = self.generation.wrapping_add(1);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A moment `minutes` ago; a desktop's clock looks back at least this far.
    fn past(minutes: u64) -> Instant {
        Instant::now().checked_sub(Duration::from_secs(minutes * 60)).expect("a few minutes back is representable")
    }

    #[test]
    fn a_read_releases_its_place_and_stale_replies_are_dropped() {
        let mut cache: HostedCache<u32> = HostedCache::default();
        assert!(!cache.reading("github"));
        cache.begin("github", 7);
        assert!(cache.reading("github"));
        assert!(cache.finish("github", cache.generation(), 7), "the reply fits the generation");
        assert!(!cache.reading("github"), "the read released its place");
        // A read that raced a connect or disconnect is dropped without a place left behind.
        let generation = cache.generation();
        cache.begin("gitlab", 8);
        cache.hosting_changed();
        assert!(cache.get("github").is_none() && cache.get("gitlab").is_none(), "the accounts changed");
        assert!(!cache.reading("gitlab"), "the new connection can start a read immediately");
        cache.begin("gitlab", 9);
        assert!(!cache.finish("gitlab", generation, 8), "the stale reply is dropped");
        assert!(cache.reading("gitlab"), "the stale reply did not release the newer request");
        assert!(cache.finish("gitlab", cache.generation(), 9));
        cache.insert("gitlab", 3);
        assert_eq!(cache.get("gitlab"), Some(&3));
        cache.remove("gitlab");
        assert!(cache.get("gitlab").is_none(), "forgetting the service reads it again");
    }

    #[test]
    fn answers_retire_when_their_lifetime_ends() {
        let mut cache: HostedCache<u32> = HostedCache::default();
        cache.set_ttl(Ttl::After(Duration::from_secs(10 * 60)));
        cache.insert_at("github", 1, past(4));
        assert_eq!(cache.get("github"), Some(&1), "inside the lifetime");
        cache.insert_at("gitlab", 2, past(11));
        assert_eq!(cache.get("gitlab"), None, "the answer outlived its lifetime");
        // An expired answer is not dropped from memory: the next look reads the service again,
        // and that answer replaces it.
        assert!(!cache.reading("gitlab"));
        cache.insert("gitlab", 2);
        assert_eq!(cache.get("gitlab"), Some(&2), "a fresh answer keeps the service");
        // A lifetime change applies to what is already kept, at once, in both directions.
        cache.set_ttl(Ttl::Session);
        cache.insert_at("gitlab", 9, past(60 * 24 * 30));
        assert_eq!(cache.get("gitlab"), Some(&9), "for the session, an answer never ages");
        cache.set_ttl(Ttl::After(Duration::from_secs(60)));
        assert_eq!(cache.get("gitlab"), None, "the lifetime shrank under the answer");
        cache.set_ttl(Ttl::Session);
        assert_eq!(cache.get("gitlab"), Some(&9), "growing the lifetime back shows it again");
        // Until refreshed, answers never age on their own.
        cache.set_ttl(Ttl::UntilRefreshed);
        cache.insert_at("azure", 3, past(60 * 24 * 365));
        assert_eq!(cache.get("azure"), Some(&3), "only Refresh or an account change retires it");
    }

    #[test]
    fn the_default_lifetime_is_the_whole_session() {
        let mut cache: HostedCache<u32> = HostedCache::default();
        cache.insert_at("github", 5, past(60 * 24));
        assert_eq!(cache.get("github"), Some(&5), "what was read this run stays until GitCraft closes");
        // An unknown or missing choice also keeps the session lifetime.
        assert_eq!(Ttl::of(""), Ttl::Session);
        assert_eq!(Ttl::of("nonsense"), Ttl::Session);
        assert_eq!(Ttl::of("5m"), Ttl::After(Duration::from_secs(5 * 60)));
        assert_eq!(Ttl::of("15m"), Ttl::After(Duration::from_secs(15 * 60)));
        assert_eq!(Ttl::of("1h"), Ttl::After(Duration::from_secs(60 * 60)));
        assert_eq!(Ttl::of("1d"), Ttl::After(Duration::from_secs(24 * 60 * 60)));
        assert_eq!(Ttl::of("refresh"), Ttl::UntilRefreshed);
    }
}
