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


/// The GitLab picture of a private commit address (`<id>-<name>@users.noreply.<host>`), on GitLab.com or the
/// configured GitLab server. GitLab stores avatars by account id, so the user name is not needed.
pub fn gitlab_url(email: &str, _px: u32) -> Option<String> {
    gitlab_url_with(email, &crate::hosting::config().gitlab_host)
}

fn gitlab_url_with(email: &str, configured: &str) -> Option<String> {
    let email = email.trim().to_lowercase();
    let (id, rest) = email.split_once('-')?;
    let (_, domain) = rest.split_once('@')?;
    let host = domain.strip_prefix("users.noreply.")?;
    let valid_id = !id.is_empty() && id.chars().all(|c| c.is_ascii_digit());
    let valid_host = !host.is_empty() && !host.starts_with('.') && !host.ends_with('.') && !host.contains("..")
        && host.chars().all(|c| c.is_ascii_alphanumeric() || c == '.' || c == '-');
    if !valid_id || !valid_host { return None; }
    let origin = if host == "gitlab.com" {
        "https://gitlab.com".to_owned()
    } else {
        configured_gitlab(configured)
            .filter(|url| url.host_str().is_some_and(|configured| configured.eq_ignore_ascii_case(host)))?
            .origin().ascii_serialization()
    };
    Some(format!("{origin}/uploads/-/system/user/avatar/{id}/avatar.png"))
}


fn direct_picture_url(email: &str, px: u32) -> Option<String> {
    let email = email.trim().to_lowercase();
    github_url(&email, px).or_else(|| gitlab_url(&email, px))
}

/// The resolved identity shared by the memory cache, disk cache and network request for one lookup.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct LookupIdentity {
    pub key: String,
    /// Direct picture destination resolved when the lookup started, if the email names one.
    pub direct: Option<String>,
}

fn direct_key_for(email: &str, direct: Option<&str>, author_name: &str) -> String {
    let email = email.trim().to_lowercase();
    if github_url(&email, 64).is_some() { return email; }
    match direct {
        Some(address) => format!("gitlab-direct-v2:{address}\0{email}\0{}", normalize_name(author_name)),
        None => email,
    }
}

/// Resolve the cache key and direct destination once, so the worker fetches under the identity it was given.
pub fn resolve_lookup(email: &str, px: u32, source: Option<&Source>, sha: &str, author_name: &str) -> LookupIdentity {
    let email = email.trim().to_lowercase();
    let direct = direct_picture_url(&email, px);
    let key = match source {
        Some(source) => source.key(&email, sha, author_name, direct.as_deref()),
        None => direct_key_for(&email, direct.as_deref(), author_name),
    };
    LookupIdentity { key, direct }
}

/// Sanitized provider hint. Never keep the actual remote URL.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Source(Provider);

#[derive(Debug, Clone, PartialEq, Eq)]
enum Provider {
    Github(String),
    Gitlab { host: String, path: String },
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
            ("gitlab.com", None) => Some(Self(Provider::Gitlab { host: "https://gitlab.com".into(), path: path.to_owned() })),
            _ => {
                let trusted = configured_gitlab(configured)?;
                if trusted.host_str() != Some(host.as_str())
                    || (parsed.scheme() == "https" && port != trusted.port()) {
                    return None;
                }
                Some(Self(Provider::Gitlab { host: trusted.origin().ascii_serialization(), path: path.to_owned() }))
            }
        }
    }

    fn authorized(&self, configured: &str) -> bool {
        match &self.0 {
            Provider::Github(_) => true,
            Provider::Gitlab { host, .. } => host == "https://gitlab.com"
                || configured_gitlab(configured).is_some_and(|url| url.origin().ascii_serialization() == *host),
        }
    }

    fn direct_fits(&self, address: &str) -> bool {
        match &self.0 {
            Provider::Github(_) => true,
            Provider::Gitlab { host, .. } => url::Url::parse(address).ok()
                .is_some_and(|url| url.origin().ascii_serialization() == *host),
        }
    }

    pub fn key(&self, email: &str, sha: &str, author_name: &str, direct: Option<&str>) -> String {
        if github_url(email, 64).is_some() { return email.to_owned(); }
        let name = normalize_name(author_name);
        match &self.0 {
            Provider::Github(repo) => match direct {
                Some(address) => format!("github:{repo}\0{email}\0{sha}\0{address}"),
                None => format!("github:{repo}\0{email}\0{sha}"),
            },
            Provider::Gitlab { host, path } => {
                let base = format!("gitlab-v4:{host}\0{path}\0{email}\0{sha}\0{name}");
                match direct {
                    Some(address) => format!("{base}\0{address}"),
                    None => base,
                }
            }
        }
    }

    fn github_lookup(&self, sha: &str) -> Option<url::Url> {
        let Provider::Github(repo) = &self.0 else { return None };
        if !matches!(sha.len(), 40 | 64) || !sha.bytes().all(|b| b.is_ascii_hexdigit()) { return None; }
        url::Url::parse(&format!("https://api.github.com/repos/{repo}/commits/{sha}?per_page=1")).ok()
    }

    /// The GraphQL query and variables that ask the GitLab project which account wrote a commit. GitLab matches the
    /// commit email to the account even when the address is private.
    fn gitlab_lookup(&self, sha: &str) -> Option<(url::Url, serde_json::Value)> {
        let Provider::Gitlab { host, path } = &self.0 else { return None };
        if !matches!(sha.len(), 40 | 64) || !sha.bytes().all(|b| b.is_ascii_hexdigit()) { return None; }
        let endpoint = url::Url::parse(&format!("{host}/api/graphql")).ok()?;
        let query = "query($fullPath: ID!, $ref: String!) { project(fullPath: $fullPath) { repository { commit(ref: $ref) { authorEmail author { username avatarUrl } } } } }";
        let body = serde_json::json!({ "query": query, "variables": { "fullPath": path, "ref": sha } });
        Some((endpoint, body))
    }

    /// Look up a user by the email's local part. GitLab's public user endpoint answers without a token.
    fn gitlab_username_lookup(&self, email: &str) -> Option<(url::Url, String)> {
        let Provider::Gitlab { host: origin, .. } = &self.0 else { return None };
        let (local, domain) = email.split_once('@')?;
        if local.is_empty() || local.len() > 255 || !local.bytes().all(|b| b.is_ascii_alphanumeric() || b"_-.".contains(&b)) {
            return None;
        }
        let hostname = url::Url::parse(origin).ok()?.host_str()?.to_ascii_lowercase();
        let domain = domain.trim_end_matches('.').to_ascii_lowercase();
        if !(hostname == domain || hostname.ends_with(&format!(".{domain}"))) { return None; }
        let mut url = url::Url::parse(&format!("{origin}/api/v4/users")).ok()?;
        url.query_pairs_mut().append_pair("username", local);
        Some((url, local.to_owned()))
    }

    fn github_picture(&self, data: &serde_json::Value, email: &str, px: u32) -> Option<String> {
        let Provider::Github(_) = &self.0 else { return None };
        let author = data["commit"]["author"]["email"].as_str()?;
        if !author.eq_ignore_ascii_case(email) { return None; }
        let id = data["author"]["id"].as_u64()?;
        Some(format!("https://avatars.githubusercontent.com/u/{id}?s={px}"))
    }

    fn gitlab_commit_picture(&self, commit: &serde_json::Value, email: &str) -> Option<String> {
        let author = commit["authorEmail"].as_str()?;
        if !author.eq_ignore_ascii_case(email) { return None; }
        self.gitlab_picture(commit["author"]["avatarUrl"].as_str()?)
    }

    fn gitlab_picture(&self, value: &str) -> Option<String> {
        let Provider::Gitlab { host, .. } = &self.0 else { return None };
        let base = url::Url::parse(&format!("{host}/")).ok()?;
        let image = base.join(value).ok()?;
        // Only uploaded user pictures. Gravatar fallbacks and identicons are
        // handled separately with d=404 to preserve the initials fallback.
        if image.origin().ascii_serialization() != *host || !image.username().is_empty()
            || image.password().is_some() || !image.path().starts_with("/uploads/-/system/user/avatar/") {
            return None;
        }
        Some(image.to_string())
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

async fn download_request(request: reqwest::RequestBuilder) -> Result<Option<Vec<u8>>, String> {
    let mut response = request.send().await.map_err(crate::hosting::transport_error)?;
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

async fn download(client: &reqwest::Client, address: &str) -> Result<Option<Vec<u8>>, String> {
    download_request(client.get(address)).await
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

fn api_redirect_allowed(from: &url::Url, to: &url::Url) -> bool {
    if to.scheme() != "https" || !to.username().is_empty() || to.password().is_some()
        || to.port().is_some() { return false; }
    from.host_str() == Some("api.github.com") && to.host_str() == Some("api.github.com")
        && (to.path().starts_with("/repos/") || to.path().starts_with("/repositories/"))
}

fn client(redirects: bool) -> Result<reqwest::Client, String> {
    client_with(redirects, redirect_allowed)
}

fn metadata_client(redirects: bool) -> Result<reqwest::Client, String> {
    client_with(redirects, api_redirect_allowed)
}

// The crate is built on rustls' ring provider; the deprecated alias is still that provider.
#[allow(deprecated)]
fn client_with(redirects: bool, allowed: fn(&url::Url, &url::Url) -> bool) -> Result<reqwest::Client, String> {
    let _ = rustls::crypto::ring::default_provider().install_default();
    let policy = reqwest::redirect::Policy::custom(move |a| {
        if redirects && a.previous().len() <= 3 && a.previous().last().is_some_and(|from| allowed(from, a.url())) {
            a.follow()
        } else { a.stop() }
    });
    reqwest::Client::builder().redirect(policy).referer(false).timeout(TIMEOUT)
        .user_agent(concat!("GitCraft/", env!("CARGO_PKG_VERSION"))).build().map_err(|e| e.to_string())
}

/// The original raw-byte lookup. Only the decoder-aware path writes cache entries.
pub fn fetch(email: &str, px: u32) -> Result<Option<Vec<u8>>, String> {
    let Some(address) = github_url(email, px).or_else(|| gitlab_url(email, px)).or_else(|| url(email, px)) else { return Ok(None) };
    crate::runtime().block_on(async { download(&client(true)?, &address).await })
}

/// Picture bytes at a hosting service's own avatar address, only over HTTPS and without following redirects.
pub fn fetch_url(address: &str) -> Result<Option<Vec<u8>>, String> {
    let Some(url) = url::Url::parse(address).ok() else { return Ok(None) };
    if url.scheme() != "https" || !url.username().is_empty() || url.password().is_some() { return Ok(None); }
    crate::runtime().block_on(async { download(&client(false)?, address).await })
}

fn valid_github_path(path: &str) -> bool {
    let mut parts = path.split('/');
    let (Some(owner), Some(repo), None) = (parts.next(), parts.next(), parts.next()) else { return false };
    [owner, repo].iter().all(|part| !matches!(*part, "" | "." | "..")
        && part.bytes().all(|byte| byte.is_ascii_alphanumeric() || b"-_.".contains(&byte)))
}

/// The picture of a repository's owner on its hosting service, when the service has one.
pub fn repository_picture(remote: &crate::hosting::RemoteRepo) -> Result<Option<Vec<u8>>, String> {
    let origin = url::Url::parse(&remote.web).ok()
        .filter(|url| url.scheme() == "https" && url.username().is_empty() && url.password().is_none())
        .map(|url| url.origin().ascii_serialization());
    crate::runtime().block_on(async {
        match remote.service.as_str() {
            "github" | "github-enterprise" => {
                if !valid_github_path(&remote.path) { return Ok(None); }
                let api = if remote.service == "github" {
                    "https://api.github.com".to_owned()
                } else {
                    let Some(origin) = origin else { return Ok(None) };
                    if !crate::hosting::configured_origin_matches("github-enterprise", &origin) { return Ok(None); }
                    format!("{origin}/api/v3")
                };
                let metadata = metadata_client(true)?;
                let address = format!("{api}/repos/{}", remote.path);
                let request = metadata.get(&address).header("Accept", "application/vnd.github+json").header("X-GitHub-Api-Version", "2022-11-28");
                let Some(bytes) = download_request(request).await? else { return Ok(None) };
                let data: serde_json::Value = serde_json::from_slice(&bytes).map_err(|e| e.to_string())?;
                let Some(address) = github_owner_picture(&remote.service, &data) else { return Ok(None) };
                download(&client(false)?, &address).await
            }
            "gitlab" | "gitlab-self" => {
                let host = if remote.service == "gitlab" {
                    "https://gitlab.com".to_owned()
                } else {
                    let Some(origin) = origin else { return Ok(None) };
                    if !crate::hosting::configured_origin_matches("gitlab-self", &origin) { return Ok(None); }
                    origin
                };
                let allowed = || remote.service != "gitlab-self" || crate::hosting::configured_origin_matches("gitlab-self", &host);
                if !allowed() { return Ok(None); }
                let client = client(false)?;
                let address = format!("{host}/api/v4/projects/{}", crate::hosting_api::q(&remote.path));
                let Some(bytes) = download_request(client.get(&address)).await? else { return Ok(None) };
                let data: serde_json::Value = serde_json::from_slice(&bytes).map_err(|e| e.to_string())?;
                let Some(address) = gitlab_owner_picture(&host, &data) else { return Ok(None) };
                if !allowed() { return Ok(None); }
                download(&client, &address).await
            }
            _ => Ok(None),
        }
    })
}

fn github_owner_picture(service: &str, data: &serde_json::Value) -> Option<String> {
    let address = data["owner"]["avatar_url"].as_str()?;
    crate::hosting::hosted_avatar_allowed(service, address).then(|| address.to_owned())
}

fn normalize_name(value: &str) -> String {
    value.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase()
}

fn gitlab_user_matches(user: &serde_json::Value, username: &str, author: &str) -> bool {
    let author = normalize_name(author);
    !author.is_empty()
        && user["username"].as_str().is_some_and(|name| name.eq_ignore_ascii_case(username))
        && user["name"].as_str().is_some_and(|name| normalize_name(name) == author)
}

#[derive(Debug, PartialEq, Eq)]
enum GitlabMetadata {
    Inconclusive,
    NoProject,
    NoCommit,
    NoPicture,
    Picture(String),
}

fn graphql_has_errors(data: &serde_json::Value) -> bool {
    data.get("errors").is_some_and(|errors| !errors.is_null() && !errors.as_array().is_some_and(Vec::is_empty))
}

fn gitlab_metadata(host: &Source, data: &serde_json::Value, email: &str) -> GitlabMetadata {
    if graphql_has_errors(data) { return GitlabMetadata::Inconclusive; }
    let Some(project) = data.pointer("/data/project") else { return GitlabMetadata::Inconclusive };
    if project.is_null() { return GitlabMetadata::NoProject; }
    let commit = &data["data"]["project"]["repository"]["commit"];
    if commit.is_null() { return GitlabMetadata::NoCommit; }
    match host.gitlab_commit_picture(commit, email) {
        Some(address) => GitlabMetadata::Picture(address),
        None => GitlabMetadata::NoPicture,
    }
}

fn gitlab_owner_picture(host: &str, data: &serde_json::Value) -> Option<String> {
    let base = url::Url::parse(&format!("{host}/")).ok()?;
    let candidates = [data["namespace"]["avatar_url"].as_str(), data["avatar_url"].as_str()];
    candidates.into_iter().flatten().filter(|value| !value.is_empty()).find_map(|raw| {
        let image = base.join(raw).ok()?;
        let uploaded = ["/uploads/-/system/user/avatar/", "/uploads/-/system/group/avatar/", "/uploads/-/system/project/avatar/"]
            .iter().any(|prefix| image.path().starts_with(prefix));
        if image.origin().ascii_serialization() != host || !image.username().is_empty() || image.password().is_some() || !uploaded {
            return None;
        }
        Some(image.to_string())
    })
}

/// Do not redirect GitLab metadata or pictures, even to an otherwise trusted image host.
async fn provider_picture(host: &Source, email: &str, sha: &str, px: u32, author_name: &str) -> Result<Option<Vec<u8>>, ()> {
    // A graph can outlive the preference that authorized its GitLab host. Re-check before each follow-up request.
    let allowed = || host.authorized(&crate::hosting::config().gitlab_host);
    if !allowed() { return Err(()); }
    match &host.0 {
        Provider::Github(_) => {
            let request = host.github_lookup(sha).ok_or(())?;
            // GitHub's API follows a repository rename only on its API origin.
            let metadata = metadata_client(true).map_err(|_| ())?;
            let Some(bytes) = download_request(metadata.get(request.as_str())).await.map_err(|_| ())? else { return Err(()) };
            let data = serde_json::from_slice(&bytes).map_err(|_| ())?;
            let Some(address) = host.github_picture(&data, email, px) else { return Ok(None) };
            download(&client(false).map_err(|_| ())?, &address).await.map_err(|_| ())
        }
        Provider::Gitlab { .. } => {
            // GitLab metadata is never redirected.
            let client = client(false).map_err(|_| ())?;
            let mut metadata_answered = false;
            if let Some((endpoint, body)) = host.gitlab_lookup(sha) {
                if !allowed() { return Err(()); }
                if let Ok(Some(bytes)) = download_request(client.post(endpoint.as_str()).json(&body)).await {
                    if let Ok(data) = serde_json::from_slice::<serde_json::Value>(&bytes) {
                        match gitlab_metadata(host, &data, email) {
                            GitlabMetadata::Inconclusive => {}
                            GitlabMetadata::NoProject | GitlabMetadata::NoCommit => metadata_answered = true,
                            GitlabMetadata::NoPicture => return Ok(None),
                            GitlabMetadata::Picture(address) => {
                                if !allowed() { return Err(()); }
                                return download(&client, &address).await.map_err(|_| ());
                            }
                        }
                    }
                }
            }
            // Without access to the project, GitLab's public user lookup answers by account name; the local part of
            // the commit email is the account name on many instances.
            let Some((url, username)) = host.gitlab_username_lookup(email) else {
                return if metadata_answered { Ok(None) } else { Err(()) };
            };
            if !allowed() { return Err(()); }
            let Some(bytes) = download(&client, url.as_str()).await.map_err(|_| ())? else {
                return if metadata_answered { Ok(None) } else { Err(()) };
            };
            let rows: Vec<serde_json::Value> = serde_json::from_slice(&bytes).map_err(|_| ())?;
            let Some(user) = rows.iter().find(|row| gitlab_user_matches(row, &username, author_name)) else {
                return if metadata_answered { Ok(None) } else { Err(()) };
            };
            let Some(address) = user["avatar_url"].as_str().and_then(|value| host.gitlab_picture(value)) else {
                return if metadata_answered { Ok(None) } else { Err(()) };
            };
            if !allowed() { return Err(()); }
            match download(&client, &address).await {
                Ok(Some(picture)) => Ok(Some(picture)),
                Ok(None) => if metadata_answered { Ok(None) } else { Err(()) },
                Err(_) => Err(()),
            }
        }
    }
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
pub fn fetch_author<T>(email: &str, px: u32, source: Option<&Source>, sha: &str, author_name: &str, identity: &LookupIdentity, decode: impl Fn(&[u8]) -> Option<T>) -> Result<Option<T>, String> {
    let email = email.trim().to_lowercase();
    if !email.contains('@') || email.len() > 320 || email.chars().any(char::is_control) { return Ok(None); }
    let direct = identity.direct.as_deref();
    let slot = crate::paths::prepare_data_dir().ok().map(|dir| Slot::new(&dir.join("avatars"), &identity.key, px));
    if let Some(hit) = slot.as_ref().and_then(Slot::read) {
        let Some(bytes) = hit else { return Ok(None) };
        if let Some(image) = decode(&bytes) { return Ok(Some(image)); }
    }
    crate::runtime().block_on(async {
        let images = client(true)?;
        let candidate = if let Some(address) = github_url(&email, px) {
            download(&images, &address).await.map_err(|_| ())
        } else if let Some(host) = source {
            let provider = provider_picture(host, &email, sha, px, author_name).await;
            let provider_decoded = provider.as_ref().ok().and_then(|picture| picture.as_deref()).is_some_and(|bytes| decode(bytes).is_some());
            if provider_decoded {
                provider
            } else {
                let fallback = direct.filter(|address| host.direct_fits(address) && gitlab_url(&email, px).as_deref() == Some(*address));
                if let Some(address) = fallback {
                    match download(&images, address).await.map_err(|_| ()) {
                        Ok(Some(picture)) => Ok(Some(picture)),
                        Ok(None) => provider,
                        Err(()) => Err(()),
                    }
                } else { provider }
            }
        } else if let Some(address) = direct {
            if gitlab_url(&email, px).as_deref() != Some(address) {
                Err(())
            } else {
                download(&images, address).await.map_err(|_| ())
            }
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
    fn gitlab_private_commit_addresses_use_the_gitlab_picture() {
        let want = "https://gitlab.com/uploads/-/system/user/avatar/12345/avatar.png";
        assert_eq!(gitlab_url("12345-Octo-Cat@users.noreply.gitlab.com", 64).as_deref(), Some(want));
        assert_eq!(gitlab_url("octo@users.noreply.gitlab.com", 64), None);
        assert_eq!(gitlab_url("12345+octo@users.noreply.gitlab.com", 64), None);
        assert_eq!(gitlab_url("12345-octo@gitlab.com", 64), None);
        assert_eq!(gitlab_url("12345-octo@users.noreply..evil.example", 64), None);
        assert_eq!(gitlab_url("12345-octo@users.noreply.evil.example", 64), None);
        assert_eq!(gitlab_url_with("12345-octo@users.noreply.git.example.com", "https://git.example.com:8443").as_deref(), Some("https://git.example.com:8443/uploads/-/system/user/avatar/12345/avatar.png"));
        assert!(direct_key_for("12345-Octo-Cat@users.noreply.gitlab.com", Some(want), "Octo Cat").starts_with("gitlab-direct-v2:https://gitlab.com/uploads/-/system/user/avatar/12345/avatar.png\0"));
        assert_ne!(direct_key_for("12345-octo@users.noreply.gitlab.com", Some(want), "Alice"), direct_key_for("12345-octo@users.noreply.gitlab.com", Some(want), "Bob"));
        assert_eq!(direct_key_for("octo@users.noreply.github.com", Some(want), "Someone"), "octo@users.noreply.github.com");
        assert!(fetch_url("http://example.com/avatar.png").unwrap().is_none());
    }

    #[test]
    fn github_api_renames_redirect_only_on_the_same_origin() {
        let api = url::Url::parse("https://api.github.com/repos/old/name/commits/abc").unwrap();
        let moved = url::Url::parse("https://api.github.com/repositories/42/commits/abc").unwrap();
        let elsewhere = url::Url::parse("https://example.com/repositories/42/commits/abc").unwrap();
        let other_handler = url::Url::parse("https://api.github.com/other/handler").unwrap();
        assert!(api_redirect_allowed(&api, &moved));
        assert!(!api_redirect_allowed(&api, &elsewhere));
        assert!(!api_redirect_allowed(&api, &other_handler));
        // Image clients keep their own GitHub/Gravatar redirect rules and never follow API redirects.
        assert!(!redirect_allowed(&api, &moved));
        assert!(valid_github_path("owner/repo"));
        assert!(!valid_github_path("../repo"));
        assert!(!valid_github_path("owner/repo/extra"));
        assert!(!valid_github_path("owner/repo?x"));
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
        let request = source.github_lookup(&sha).unwrap();
        assert_eq!(request.host_str(), Some("api.github.com"));
        assert_eq!(request.path(), format!("/repos/owner/project/commits/{sha}"));
        assert!(!request.as_str().contains(email));
        assert!(source.github_lookup("HEAD").is_none());
        let data = serde_json::json!({"commit":{"author":{"email":"Person@example.com"}},"author":{"id":42},"committer":{"id":9}});
        assert_eq!(source.github_picture(&data, email, 64).unwrap(), "https://avatars.githubusercontent.com/u/42?s=64");
        assert!(source.github_picture(&data, "someone@example.com", 64).is_none());
        assert!(source.github_picture(&serde_json::Value::Null, email, 64).is_none());
    }

    #[test]
    fn gitlab_commit_lookup_uses_project_and_sha_and_only_uploaded_pictures_on_the_same_host() {
        let source = Source::from_remote("https://gitlab.com/group/sub/project.git").unwrap();
        let sha = "a".repeat(40);
        let email = "alice@example.com";
        let (endpoint, body) = source.gitlab_lookup(&sha).unwrap();
        assert_eq!(endpoint.as_str(), "https://gitlab.com/api/graphql");
        assert_eq!(body["variables"]["fullPath"], "group/sub/project");
        assert_eq!(body["variables"]["ref"], sha);
        assert!(!body.to_string().contains(email));
        assert!(source.gitlab_lookup("HEAD").is_none());

        let valid = "https://gitlab.com/uploads/-/system/user/avatar/42/face.png";
        assert_eq!(source.gitlab_picture("/uploads/-/system/user/avatar/42/face.png?v=1").as_deref(), Some("https://gitlab.com/uploads/-/system/user/avatar/42/face.png?v=1"));
        assert_eq!(source.gitlab_picture(valid).as_deref(), Some(valid));
        for fallback in [
            "https://www.gravatar.com/avatar/abc?d=identicon",
            "https://gitlab.com/assets/no_avatar.png",
            "https://gitlab.com/uploads/-/system/project/avatar/11/logo.png",
            "https://example.com/uploads/-/system/user/avatar/11/a.png",
            "http://gitlab.com/uploads/-/system/user/avatar/11/a.png"
        ] {
            assert!(source.gitlab_picture(fallback).is_none(), "{fallback}");
        }
        let commit = serde_json::json!({"authorEmail": "Alice@Example.com", "author": {"avatarUrl": "/uploads/-/system/user/avatar/42/face.png"}});
        assert!(source.gitlab_commit_picture(&commit, email).is_some());
        assert!(source.gitlab_commit_picture(&commit, "someone@example.com").is_none());
        assert!(source.gitlab_commit_picture(&serde_json::json!({"authorEmail": email, "author": null}), email).is_none());

        let (url, username) = source.gitlab_username_lookup("alice@gitlab.com").unwrap();
        assert_eq!(username, "alice");
        assert_eq!(url.as_str(), "https://gitlab.com/api/v4/users?username=alice");
        assert!(source.gitlab_username_lookup("alice@example.com").is_none());
        assert!(source.gitlab_username_lookup("a+b@gitlab.com").is_none());
        let self_hosted = Source::parse("git@git.example.com:group/name.git", "https://git.example.com:8443").unwrap();
        let (url, _) = self_hosted.gitlab_username_lookup("bob@example.com").unwrap();
        assert_eq!(url.as_str(), "https://git.example.com:8443/api/v4/users?username=bob");
        assert_eq!(url.host_str(), Some("git.example.com"));
        assert_eq!(url.path(), "/api/v4/users");
        assert!(self_hosted.gitlab_username_lookup("bob@other.example").is_none());
        let user = serde_json::json!({"username": "alice", "name": "Alice Example"});
        assert!(gitlab_user_matches(&user, "alice", "  alice   example "));
        assert!(!gitlab_user_matches(&user, "alice", "Alice Other"));
        assert!(!gitlab_user_matches(&user, "bob", "Alice Example"));
        assert!(!gitlab_user_matches(&user, "alice", ""));
    }

    #[test]
    fn repository_owner_pictures_use_uploaded_pictures_on_the_service_host() {
        let github = serde_json::json!({"owner":{"avatar_url":"https://avatars.githubusercontent.com/u/42?v=4"}});
        assert_eq!(github_owner_picture("github", &github).as_deref(), Some("https://avatars.githubusercontent.com/u/42?v=4"));
        assert!(github_owner_picture("github", &serde_json::json!({"owner":{"avatar_url":"https://example.com/avatar.png"}})).is_none());
        let group = serde_json::json!({"namespace":{"avatar_url":"/uploads/-/system/group/avatar/91/logo.png?v=1"}});
        assert_eq!(gitlab_owner_picture("https://git.example.org", &group).as_deref(), Some("https://git.example.org/uploads/-/system/group/avatar/91/logo.png?v=1"));
        let project = serde_json::json!({"namespace":{"avatar_url":null},"avatar_url":"https://gitlab.com/uploads/-/system/project/avatar/5/logo.png"});
        assert_eq!(gitlab_owner_picture("https://gitlab.com", &project).as_deref(), Some("https://gitlab.com/uploads/-/system/project/avatar/5/logo.png"));
        let mixed = serde_json::json!({"namespace":{"avatar_url":"https://www.gravatar.com/avatar/abc"},"avatar_url":"https://gitlab.com/uploads/-/system/project/avatar/5/logo.png"});
        assert_eq!(gitlab_owner_picture("https://gitlab.com", &mixed).as_deref(), Some("https://gitlab.com/uploads/-/system/project/avatar/5/logo.png"));
        let both = serde_json::json!({"namespace":{"avatar_url":"/uploads/-/system/group/avatar/1/group.png"},"avatar_url":"https://gitlab.com/uploads/-/system/project/avatar/5/logo.png"});
        assert_eq!(gitlab_owner_picture("https://gitlab.com", &both).as_deref(), Some("https://gitlab.com/uploads/-/system/group/avatar/1/group.png"));
        for fallback in [
            serde_json::json!({"namespace":{"avatar_url":"https://www.gravatar.com/avatar/abc"}}),
            serde_json::json!({"namespace":{"avatar_url":"https://example.com/uploads/-/system/group/avatar/1/a.png"}}),
            serde_json::json!({"namespace":{"avatar_url":"https://gitlab.com/assets/no_avatar.png"}}),
        ] {
            assert!(gitlab_owner_picture("https://gitlab.com", &fallback).is_none());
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
        let author = "Alice";
        assert_ne!(gh.key(email, "a", author, None), gh.key(email, "b", author, None));
        assert_ne!(gl.key(email, "a", author, None), gl.key(email, "b", author, None));
        let gl2 = Source::parse("git@gitlab.com:owner/other", "").unwrap();
        assert_ne!(gl.key(email, "a", author, None), gl2.key(email, "a", author, None));
        assert_ne!(gl.key(email, "a", author, None), gl.key(email, "a", "Bob", None));
        let private = "42-alice@users.noreply.gitlab.com";
        let direct = |port: u16| format!("https://git.example.com:{port}/uploads/-/system/user/avatar/42/avatar.png");
        assert_ne!(gl.key(private, "a", author, None), gl.key(private, "b", author, None));
        assert_ne!(gl.key(private, "a", author, Some(&direct(8443))), gl.key(private, "a", author, Some(&direct(9443))));
        assert_ne!(gh.key(private, "a", author, Some(&direct(8443))), gh.key(private, "a", author, Some(&direct(9443))));
        assert_ne!(gh.key(private, "a", author, Some(&direct(8443))), gh.key(private, "a", author, None));
        let other = Source::parse("git@git.example.com:owner/repo", "git.example.com").unwrap();
        let invalid = "a_b@users.noreply.github.com";
        assert_ne!(gl.key(invalid, "a", author, None), other.key(invalid, "a", author, None));
        let valid = "octo@users.noreply.github.com";
        assert_eq!(gl.key(valid, "a", author, None), other.key(valid, "a", author, None));
        let on_port = Source::parse("git@git.example.com:owner/repo", "https://git.example.com:8443").unwrap();
        assert!(on_port.direct_fits("https://git.example.com:8443/uploads/-/system/user/avatar/42/avatar.png"));
        assert!(!on_port.direct_fits("https://git.example.com:9443/uploads/-/system/user/avatar/42/avatar.png"));
    }

    #[test]
    fn gitlab_graphql_errors_are_not_conclusive() {
        let source = Source::from_remote("https://gitlab.com/group/project.git").unwrap();
        let email = "alice@example.com";
        for partial in [
            serde_json::json!({"errors":[{"message":"boom"}],"data":{"project":{"repository":{"commit":null}}}}),
            serde_json::json!({"errors":[{"message":"boom"}],"data":{"project":null}}),
            serde_json::json!({"errors":[{"message":"boom"}]}),
            serde_json::json!({}),
        ] {
            assert_eq!(gitlab_metadata(&source, &partial, email), GitlabMetadata::Inconclusive);
        }
        let no_commit = serde_json::json!({"errors":[],"data":{"project":{"repository":{"commit":null}}}});
        assert_eq!(gitlab_metadata(&source, &no_commit, email), GitlabMetadata::NoCommit);
        let no_project = serde_json::json!({"data":{"project":null}});
        assert_eq!(gitlab_metadata(&source, &no_project, email), GitlabMetadata::NoProject);
        let commit = serde_json::json!({"data":{"project":{"repository":{"commit":{"authorEmail":email,"author":{"avatarUrl":"/uploads/-/system/user/avatar/42/face.png"}}}}}});
        assert_eq!(gitlab_metadata(&source, &commit, email), GitlabMetadata::Picture("https://gitlab.com/uploads/-/system/user/avatar/42/face.png".into()));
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
