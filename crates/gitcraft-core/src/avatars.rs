//! Public author pictures. The commit graph can use the repository host.
//! Other views keep the GitHub no-reply and hashed Gravatar lookups.

use sha2::{Digest, Sha256};
use std::time::Duration;

const TIMEOUT: Duration = Duration::from_secs(10);
/// Larger answers are not pictures GitCraft asked for.
const MAX_BYTES: usize = 512 * 1024;

/// The picture's address at `px` pixels, or `None` for something that isn't an address.
pub fn url(email: &str, px: u32) -> Option<String> {
    let email = email.trim().to_lowercase();
    if !email.contains('@') {
        return None;
    }
    let hash: String = Sha256::digest(email.as_bytes()).iter().map(|b| format!("{b:02x}")).collect();
    Some(format!("https://gravatar.com/avatar/{hash}?s={px}&d=404"))
}

/// The GitHub picture of a GitHub no-reply address: by account id (`123+name@…`), else by login (`name@…`).
pub fn github_url(email: &str, px: u32) -> Option<String> {
    let email = email.trim().to_lowercase();
    let local = email.strip_suffix("@users.noreply.github.com")?;
    let valid = |s: &str| !s.is_empty() && s.chars().all(|c| c.is_ascii_alphanumeric() || c == '-');
    match local.split_once('+') {
        Some((id, _)) if !id.is_empty() && id.chars().all(|c| c.is_ascii_digit()) => Some(format!("https://avatars.githubusercontent.com/u/{id}?s={px}")),
        None if valid(local) => Some(format!("https://github.com/{local}.png?size={px}")),
        _ => None,
    }
}


/// Sanitized provider hint. Never keep the actual remote URL.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Source(Provider);

#[derive(Debug, Clone, PartialEq, Eq)]
enum Provider {
    Github(String),
    Gitlab(String),
}

/// Read the existing remote listing once per snapshot. Prefer origin's fetch URL.
pub(crate) fn remote_hint(list: &str) -> (Vec<String>, Option<Source>) {
    let mut names = Vec::new();
    let mut selected = None;
    for line in list.lines() {
        let (name, location) = line.split_once('\t').unwrap_or((line.trim(), ""));
        if name.is_empty() { continue; }
        if names.last().map(String::as_str) != Some(name) { names.push(name.to_owned()); }
        // A push URL may itself contain " (fetch)". Only the final record
        // annotation, optionally followed by Git's partial-clone filter, counts.
        let Some((address, annotation)) = location.rsplit_once(" (") else { continue };
        if (annotation == "fetch)" || (annotation.starts_with("fetch) [") && annotation.ends_with(']')))
            && (name == "origin" || selected.is_none()) {
            selected = Some(address);
        }
    }
    (names, selected.and_then(Source::from_remote))
}

fn configured_gitlab(value: &str) -> Option<url::Url> {
    let value = value.trim().trim_end_matches('/');
    if value.is_empty() || value.starts_with("http://") { return None; }
    let base = url::Url::parse(&format!("https://{}/", value.trim_start_matches("https://"))).ok()?;
    (base.username().is_empty() && base.password().is_none() && base.path() == "/"
        && base.query().is_none() && base.fragment().is_none()).then_some(base)
}

impl Source {
    fn from_remote(address: &str) -> Option<Self> {
        Self::parse(address, &crate::hosting::config().gitlab_host)
    }

    fn parse(address: &str, configured: &str) -> Option<Self> {
        // Split SCP syntax before parsing. For URLs, an '@' in the *path*
        // must never be interpreted as a separator in the authority.
        let parsed = if let Some(rest) = address.strip_prefix("git@") {
            let (host, path) = rest.split_once(':')?;
            if host.contains(['/', '@', '?', '#', '\\']) { return None; }
            url::Url::parse(&format!("ssh://{host}/{path}")).ok()?
        } else {
            url::Url::parse(address).ok()?
        };
        if !matches!(parsed.scheme(), "https" | "ssh" | "git") { return None; }
        let host = parsed.host_str()?.to_ascii_lowercase();
        let path = parsed.path().trim_matches('/').trim_end_matches(".git");
        let (owner, repo) = path.split_once('/')?;
        if owner.is_empty() || repo.is_empty() { return None; }
        let port = parsed.port().filter(|_| parsed.scheme() == "https");
        match (host.as_str(), port) {
            ("github.com", None) => {
                if ![owner, repo].iter().all(|s| !matches!(*s, "" | "." | "..")
                    && s.bytes().all(|b| b.is_ascii_alphanumeric() || b"-_.".contains(&b))) {
                    return None;
                }
                Some(Self(Provider::Github(path.to_owned())))
            }
            ("gitlab.com", None) => Some(Self(Provider::Gitlab("https://gitlab.com".into()))),
            _ => {
                let trusted = configured_gitlab(configured)?;
                if trusted.host_str() != Some(host.as_str())
                    || (parsed.scheme() == "https" && port != trusted.port()) {
                    return None;
                }
                Some(Self(Provider::Gitlab(trusted.origin().ascii_serialization())))
            }
        }
    }

    fn authorized(&self, configured: &str) -> bool {
        match &self.0 {
            Provider::Github(_) => true,
            Provider::Gitlab(host) => host == "https://gitlab.com"
                || configured_gitlab(configured).is_some_and(|url| url.origin().ascii_serialization() == *host),
        }
    }

    pub fn key(&self, email: &str, sha: &str) -> String {
        if email.ends_with("@users.noreply.github.com") && github_url(email, 64).is_some() { return email.to_owned(); }
        match &self.0 {
            Provider::Github(repo) => format!("github:{repo}\0{email}\0{sha}"),
            Provider::Gitlab(host) => format!("gitlab:{host}\0{email}"),
        }
    }

    fn lookup(&self, email: &str, sha: &str, px: u32) -> Option<url::Url> {
        match &self.0 {
            Provider::Github(repo) => {
                if !matches!(sha.len(), 40 | 64) || !sha.bytes().all(|b| b.is_ascii_hexdigit()) { return None; }
                url::Url::parse(&format!("https://api.github.com/repos/{repo}/commits/{sha}?per_page=1")).ok()
            }
            Provider::Gitlab(host) => {
                let mut request = url::Url::parse(&format!("{host}/api/v4/avatar")).ok()?;
                request.query_pairs_mut().append_pair("email", email).append_pair("size", &px.to_string());
                Some(request)
            }
        }
    }

    fn picture(&self, data: &serde_json::Value, email: &str, px: u32) -> Option<String> {
        match &self.0 {
            Provider::Github(_) => {
                let author = data["commit"]["author"]["email"].as_str()?;
                if !author.eq_ignore_ascii_case(email) { return None; }
                let id = data["author"]["id"].as_u64()?;
                Some(format!("https://avatars.githubusercontent.com/u/{id}?s={px}"))
            }
            Provider::Gitlab(host) => {
                let image = url::Url::parse(data["avatar_url"].as_str()?).ok()?;
                // Only uploaded user pictures. Gravatar fallbacks and identicons are
                // handled separately with d=404 to preserve the initials fallback.
                if image.origin().ascii_serialization() != *host || !image.username().is_empty()
                    || image.password().is_some() || !image.path().starts_with("/uploads/-/system/user/avatar/") {
                    return None;
                }
                Some(image.to_string())
            }
        }
    }
}

/// Fixed-size disk cache with 1,024 slots. Compare the full digest in each
/// slot before accepting a hit, including a cached absence.
struct Slot {
    path: std::path::PathBuf,
    digest: [u8; 32],
}

impl Slot {
    fn new(dir: &std::path::Path, key: &str, px: u32) -> Self {
        let mut hash = Sha256::new();
        hash.update(px.to_be_bytes());
        hash.update(key.as_bytes());
        let digest: [u8; 32] = hash.finalize().into();
        let bucket = u16::from_be_bytes([digest[0], digest[1]]) % 1024;
        Self { path: dir.join(format!("{bucket:03x}.avatar")), digest }
    }

    fn read(&self) -> Option<Option<Vec<u8>>> {
        use std::io::Read;
        if !self.path.symlink_metadata().ok()?.is_file() { return None; }
        let mut file = std::fs::File::open(&self.path).ok()?;
        let age = file.metadata().ok()?.modified().ok()?.elapsed().ok()?;
        let mut digest = [0u8; 32];
        file.read_exact(&mut digest).ok()?;
        if digest != self.digest || age >= Duration::from_secs(86400) { return None; }
        let mut bytes = Vec::new();
        file.take(MAX_BYTES as u64 + 1).read_to_end(&mut bytes).ok()?;
        match bytes.len() {
            0 if age < Duration::from_secs(900) => Some(None),
            1..=MAX_BYTES => Some(Some(bytes)),
            _ => None,
        }
    }

    fn store(&self, image: Option<&[u8]>) -> std::io::Result<()> {
        use std::io::Write;
        let dir = self.path.parent().expect("cache directory");
        std::fs::create_dir_all(dir)?;
        let mut temp = tempfile::NamedTempFile::new_in(dir)?;
        temp.write_all(&self.digest)?;
        if let Some(bytes) = image { temp.write_all(bytes)?; }
        temp.persist(&self.path)?;
        Ok(())
    }
}

async fn download(client: &reqwest::Client, address: &str) -> Result<Option<Vec<u8>>, String> {
    let mut response = client.get(address).send().await.map_err(crate::hosting::transport_error)?;
    if response.status() == reqwest::StatusCode::NOT_FOUND { return Ok(None); }
    if !response.status().is_success() {
        return Err(tr!("core-hosting-avatar-response", status = response.status()));
    }
    let too_large = || Err(tr!("core-hosting-the-picture-is-too-large").to_owned());
    if response.content_length().is_some_and(|n| n > MAX_BYTES as u64) { return too_large(); }
    let mut bytes = Vec::new();
    while let Some(chunk) = response.chunk().await.map_err(crate::hosting::transport_error)? {
        if bytes.len() + chunk.len() > MAX_BYTES { return too_large(); }
        bytes.extend_from_slice(&chunk);
    }
    Ok(Some(bytes))
}

fn redirect_allowed(from: &url::Url, to: &url::Url) -> bool {
    if to.scheme() != "https" || !to.username().is_empty() || to.password().is_some()
        || to.port().is_some() { return false; }
    match from.host_str() {
        Some("github.com") => to.host_str() == Some("avatars.githubusercontent.com"),
        Some("gravatar.com" | "www.gravatar.com" | "secure.gravatar.com") =>
            matches!(to.host_str(), Some("gravatar.com" | "www.gravatar.com" | "secure.gravatar.com")),
        _ => false,
    }
}

fn client(redirects: bool) -> Result<reqwest::Client, String> {
    let _ = rustls::crypto::ring::default_provider().install_default();
    let policy = reqwest::redirect::Policy::custom(move |a| {
        if redirects && a.previous().len() <= 3 && a.previous().last().is_some_and(|from| redirect_allowed(from, a.url())) {
            a.follow()
        } else { a.stop() }
    });
    reqwest::Client::builder().redirect(policy).referer(false).timeout(TIMEOUT)
        .user_agent(concat!("GitCraft/", env!("CARGO_PKG_VERSION"))).build().map_err(|e| e.to_string())
}

/// The original raw-byte lookup. Only the decoder-aware path writes cache entries.
pub fn fetch(email: &str, px: u32) -> Result<Option<Vec<u8>>, String> {
    let Some(address) = github_url(email, px).or_else(|| url(email, px)) else { return Ok(None) };
    crate::runtime().block_on(async { download(&client(true)?, &address).await })
}

/// Do not redirect GitLab metadata or pictures, even to an otherwise trusted image host.
async fn provider_picture(host: &Source, client: &reqwest::Client, email: &str, sha: &str, px: u32) -> Result<Option<Vec<u8>>, ()> {
    let request = host.lookup(email, sha, px).ok_or(())?;
    // A graph can outlive the preference that authorized its GitLab host.
    if !host.authorized(&crate::hosting::config().gitlab_host) { return Err(()); }
    let Some(bytes) = download(client, request.as_str()).await.map_err(|_| ())? else { return Ok(None) };
    let data = serde_json::from_slice(&bytes).map_err(|_| ())?;
    let Some(address) = host.picture(&data, email, px) else { return Ok(None) };
    if !host.authorized(&crate::hosting::config().gitlab_host) { return Err(()); }
    download(client, &address).await.map_err(|_| ())
}

fn accepted<T>(bytes: Vec<u8>, decode: &impl Fn(&[u8]) -> Option<T>) -> Option<(Vec<u8>, T)> {
    let picture = decode(&bytes)?;
    Some((bytes, picture))
}

/// A bad response must not suppress a later retry via the negative cache.
async fn first_picture<T>(
    candidate: Result<Option<Vec<u8>>, ()>,
    decode: &impl Fn(&[u8]) -> Option<T>,
    fallback: impl std::future::Future<Output = Result<Option<Vec<u8>>, String>>,
) -> Result<(Option<(Vec<u8>, T)>, bool), String> {
    let retry = !matches!(candidate, Ok(None));
    if let Ok(Some(bytes)) = candidate {
        if let Some(image) = accepted(bytes, decode) {
            return Ok((Some(image), false));
        }
    }
    let second = fallback.await?;
    let Some(bytes) = second else { return Ok((None, retry)) };
    let image = accepted(bytes, decode);
    let rejected = image.is_none();
    Ok((image, rejected))
}

/// Decoding uses the app's bounded image reader on its existing avatar worker.
/// Cached bytes must also pass the decoder before they can end a lookup.
pub fn fetch_author<T>(email: &str, px: u32, source: Option<&Source>, sha: &str, decode: impl Fn(&[u8]) -> Option<T>) -> Result<Option<T>, String> {
    let email = email.trim().to_lowercase();
    if !email.contains('@') || email.len() > 320 || email.chars().any(char::is_control) { return Ok(None); }
    let key = source.map_or_else(|| email.clone(), |host| host.key(&email, sha));
    let slot = crate::paths::prepare_data_dir().ok().map(|dir| Slot::new(&dir.join("avatars"), &key, px));
    if let Some(hit) = slot.as_ref().and_then(Slot::read) {
        let Some(bytes) = hit else { return Ok(None) };
        if let Some(image) = decode(&bytes) { return Ok(Some(image)); }
    }
    crate::runtime().block_on(async {
        let images = client(true)?;
        let candidate = if let Some(address) = github_url(&email, px) {
            download(&images, &address).await.map_err(|_| ())
        } else if let Some(host) = source {
            provider_picture(host, &client(false)?, &email, sha, px).await
        } else { Ok(None) };
        let (result, rejected) = first_picture(candidate, &decode, async {
            let Some(address) = url(&email, px) else { return Ok(None) };
            download(&images, &address).await
        }).await?;
        if let Some(slot) = slot {
            if let Some((bytes, _)) = &result {
                let _ = slot.store(Some(bytes));
            } else if !rejected {
                let _ = slot.store(None);
            }
        }
        Ok(result.map(|(_, image)| image))
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn addresses_are_hashed_trimmed_and_lower_case() {
        // SHA-256 of "test@example.com".
        let want = "https://gravatar.com/avatar/973dfe463ec85785f5f95af5ba3906eedb2d931c24e69824a89ea65dba4e813b?s=64&d=404";
        assert_eq!(url("  Test@Example.com ", 64).as_deref(), Some(want));
        assert_eq!(url("not an address", 64), None);
        assert_eq!(url("", 64), None);
    }

    #[test]
    fn github_no_reply_addresses_use_the_github_picture() {
        assert_eq!(github_url("12345+octo@users.noreply.github.com", 64).as_deref(), Some("https://avatars.githubusercontent.com/u/12345?s=64"));
        assert_eq!(github_url("octo-cat@users.noreply.github.com", 64).as_deref(), Some("https://github.com/octo-cat.png?size=64"));
        assert_eq!(github_url("someone@example.com", 64), None);
        assert_eq!(github_url("../x@users.noreply.github.com", 64), None);
    }

    #[test]
    fn snapshot_keeps_remote_names_but_only_uses_the_preferred_fetch_host() {
        let list = "fork\tgit@gitlab.com:team/test.git (fetch)\n\
                    fork\tgit@gitlab.com:team/test.git (push)\n\
                    origin\thttps://github.com/owner/example.git (fetch) [blob:none]\n\
                    origin\thttps://gitlab.com/elsewhere/test.git (push)\n";
        let (names, hint) = remote_hint(list);
        let misleading = "origin\thttps://example.com/team/repo (fetch)\n\
                          origin\thttps://gitlab.com/group/name (fetch) (push)\n";
        assert!(remote_hint(misleading).1.is_none());
        assert_eq!(names, ["fork", "origin"]);
        assert_eq!(hint.unwrap().0, Provider::Github("owner/example".into()));
        assert!(remote_hint("origin\tfile:///tmp/project (fetch)").1.is_none());
        assert!(Source::from_remote("https://github.com/../test").is_none());
        assert!(Source::from_remote("https://gitlab.com.invalid/a/b").is_none());
    }

    #[test]
    fn github_commit_uses_matching_author_account_only() {
        let source = Source::from_remote("git@github.com:owner/project.git").unwrap();
        let sha = "a".repeat(40);
        let email = "person@example.com";
        let request = source.lookup(email, &sha, 64).unwrap();
        assert_eq!(request.host_str(), Some("api.github.com"));
        assert_eq!(request.path(), format!("/repos/owner/project/commits/{sha}"));
        assert!(!request.as_str().contains(email));
        assert!(source.lookup(email, "HEAD", 64).is_none());
        let data = serde_json::json!({"commit":{"author":{"email":"Person@example.com"}},"author":{"id":42},"committer":{"id":9}});
        assert_eq!(source.picture(&data, email, 64).unwrap(), "https://avatars.githubusercontent.com/u/42?s=64");
        assert!(source.picture(&data, "someone@example.com", 64).is_none());
        assert!(source.picture(&serde_json::Value::Null, email, 64).is_none());
    }

    #[test]
    fn gitlab_uses_encoded_email_and_only_uploaded_pictures_on_the_same_host() {
        let source = Source::from_remote("https://gitlab.com/group/sub/project.git").unwrap();
        let email = "a+b@example.com";
        let request = source.lookup(email, "", 64).unwrap();
        assert_eq!(request.as_str(), "https://gitlab.com/api/v4/avatar?email=a%2Bb%40example.com&size=64");
        let picture = |s| source.picture(&serde_json::json!({"avatar_url":s}), email, 64);
        let valid = "https://gitlab.com/uploads/-/system/user/avatar/42/face.png";
        assert_eq!(picture(valid).as_deref(), Some(valid));
        for fallback in [
            "https://www.gravatar.com/avatar/abc?d=identicon",
            "https://gitlab.com/assets/no_avatar.png",
            "https://gitlab.com/uploads/-/system/project/avatar/11/logo.png",
            "https://example.com/uploads/-/system/user/avatar/11/a.png",
            "http://gitlab.com/uploads/-/system/user/avatar/11/a.png"
        ] {
            assert!(picture(fallback).is_none(), "{fallback}");
        }
    }

    #[test]
    fn disk_cache_is_bounded_and_validates_the_full_identity() {
        let temp = tempfile::tempdir().unwrap();
        let key = "person@example.com";
        let slot = Slot::new(temp.path(), key, 64);
        assert_eq!(slot.read(), None);
        slot.store(Some(b"image")).unwrap();
        assert_eq!(Slot::new(temp.path(), key, 64).read(), Some(Some(b"image".to_vec())));
        assert_eq!(Slot::new(temp.path(), key, 128).read(), None);
        let wrong = Slot { path: slot.path.clone(), digest: [0; 32] };
        assert_eq!(wrong.read(), None);
        assert!(!slot.path.to_string_lossy().contains(key));
        slot.store(None).unwrap();
        assert_eq!(slot.read(), Some(None));
        slot.store(Some(&vec![0; MAX_BYTES+1])).unwrap();
        assert_eq!(slot.read(), None);
    }

    #[test]
    fn authority_and_current_gitlab_setting_control_provider_access() {
        for remote in [
            "https://example.com/path/@gitlab.com/group/name",
            "ssh://git@example.com/@github.com/owner/repo",
            "git@example.com:team/@gitlab.com/group/name.git",
        ] {
            assert!(Source::parse(remote, "").is_none());
        }
        let host = "https://git.example.com:8443";
        let source = Source::parse("git@git.example.com:group/name.git", host).unwrap();
        assert!(source.authorized(host));
        assert!(!source.authorized(""));
        assert!(!source.authorized("git.example.com"));
        assert!(!source.authorized("git.elsewhere.com:8443"));
        assert!(Source::parse("https://git.example.com/group/name", host).is_none());
        let image = url::Url::parse("https://gitlab.com/uploads/-/system/user/avatar/42/face.png").unwrap();
        for target in ["https://avatars.githubusercontent.com/u/42", "https://gravatar.com/avatar/x"] {
            assert!(!redirect_allowed(&image, &url::Url::parse(target).unwrap()));
        }
    }

    #[test]
    fn commit_bound_pictures_never_share_a_cache_key_across_commits() {
        let gh = Source::parse("git@github.com:owner/repo", "").unwrap();
        let gl = Source::parse("git@gitlab.com:owner/repo", "").unwrap();
        let email = "author@example.com";
        assert_ne!(gh.key(email, "a"), gh.key(email, "b"));
        assert_eq!(gl.key(email, "a"), gl.key(email, "b"));
        let other = Source::parse("git@git.example.com:owner/repo", "git.example.com").unwrap();
        let invalid = "a_b@users.noreply.github.com";
        assert_ne!(gl.key(invalid, "a"), other.key(invalid, "a"));
        let valid = "octo@users.noreply.github.com";
        assert_eq!(gl.key(valid, "a"), other.key(valid, "a"));
    }

    #[test]
    fn invalid_provider_body_uses_decodable_fallback_or_retries() {
        let decode = |bytes: &[u8]| (bytes == b"valid").then_some(42);
        crate::runtime().block_on(async {
            let bad = Ok(Some(b"not an image".to_vec()));
            let good = b"valid".to_vec();
            let (picked, _) = first_picture(bad.clone(), &decode, async { Ok(Some(good.clone())) }).await.unwrap();
            assert_eq!(picked, Some((good, 42)));
            let (picked, rejected) = first_picture(bad, &decode, async { Ok(None) }).await.unwrap();
            assert!(picked.is_none() && rejected);
            let failed = first_picture(Err(()), &decode, async { Ok(None) }).await.unwrap();
            assert_eq!(failed, (None, true));
            let absent = first_picture(Ok(None), &decode, async { Ok(None) }).await.unwrap();
            assert_eq!(absent, (None, false));
            let success = first_picture(Err(()), &decode, async { Ok(Some(b"valid".to_vec())) }).await.unwrap();
            assert_eq!(success.0.unwrap().1, 42);
        });
    }
}
