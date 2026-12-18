//! Every AI helper shares a connection, including subscription CLIs and compatible APIs.
//! Credentials stay in their provider's credential store. Requests only follow an AI button press.
//! Compatibility retries stay on the chosen endpoint.

use crate::{ai_cli, git};
use crate::hosting::secret_get;
use serde_json::{json, Value};
use std::path::Path;

const API_URL: &str = "https://api.anthropic.com/v1/messages";
pub(crate) const API_VERSION: &str = "2026-10-21";
const MODEL: &str = "claude-opus-5-5";
const FALLBACK_BETA: &str = "server-side-fallback-2026-07-01";

#[derive(serde::Deserialize, serde::Serialize, Clone, Debug)]
#[serde(rename_all = "camelCase", default)]
pub struct AiConfig {
    pub enabled: bool,
    /// anthropic, openai, codex, claude_code, copilot, google or an OpenAI-compatible endpoint ID.
    pub provider: String,
    pub endpoint: String,
    /// The endpoint that owns the pre-existing, provider-wide credential.
    /// Set on the first URL edit so a new destination cannot inherit that key.
    pub original_endpoint_hash: Option<String>,
    pub cli_path: String,
    pub cli_config_dir: String,
    /// Shared by every feature, including Test Connection; feature models override this.
    pub default_model: String,
    /// auto, json_schema, json_object or text (JSON requested in the prompt).
    pub response_format: String,
    pub instructions: String,
    pub models: std::collections::HashMap<String, String>,
    pub feature_instructions: std::collections::HashMap<String, String>,
    pub instruction_presets: std::collections::HashMap<String, std::collections::BTreeMap<String, String>>,
    pub active_instruction_presets: std::collections::HashMap<String, String>,
    pub review_commit_message: bool,
}

impl Default for AiConfig {
    fn default() -> Self {
        AiConfig {
            enabled: true, provider: "anthropic".into(), endpoint: String::new(), original_endpoint_hash: None,
            cli_path: String::new(), cli_config_dir: String::new(),
            default_model: String::new(), response_format: "auto".into(),
            instructions: String::new(), models: Default::default(), feature_instructions: Default::default(),
            instruction_presets: Default::default(), active_instruction_presets: Default::default(),
            review_commit_message: false,
        }
    }
}

static CONFIG: std::sync::RwLock<Option<AiConfig>> = std::sync::RwLock::new(None);

pub fn set_config(c: AiConfig) {
    if let Ok(mut w) = CONFIG.write() { *w = Some(c); }
}

fn config() -> AiConfig {
    REQUEST_CONFIG.with(|slot| slot.borrow().clone()).unwrap_or_else(|| CONFIG.read().ok().and_then(|c| c.clone()).unwrap_or_default())
}

thread_local! { static REQUEST_CONFIG: std::cell::RefCell<Option<AiConfig>> = const { std::cell::RefCell::new(None) }; }

/// Scope an immutable snapshot to the blocking worker executing this request.
pub fn with_config<T>(value: AiConfig, run: impl FnOnce() -> T) -> T {
    struct Restore(Option<AiConfig>);
    impl Drop for Restore { fn drop(&mut self) { REQUEST_CONFIG.with(|slot| slot.replace(self.0.take())); } }
    let previous = REQUEST_CONFIG.with(|slot| slot.replace(Some(value)));
    let _restore = Restore(previous);
    run()
}

/// Stable IDs keep endpoint settings separate, including the original Ollama
/// and custom connections. An empty base requires an explicit URL.
pub struct EndpointPreset {
    pub id: &'static str,
    pub product: Option<&'static str>,
    pub base: &'static str,
    key: &'static str,
}

pub const ENDPOINT_PRESETS: &[EndpointPreset] = &[
    EndpointPreset { id: "custom", product: None, base: "", key: "custom-ai-key" },
    EndpointPreset { id: "ollama", product: Some("Ollama"), base: "http://localhost:11434/v1", key: "ollama-key" },
    EndpointPreset { id: "lm_studio", product: Some("LM Studio"), base: "http://localhost:1234/v1", key: "lm-studio-key" },
    EndpointPreset { id: "llama_cpp", product: Some("llama.cpp"), base: "http://localhost:8080/v1", key: "llama-cpp-key" },
];

pub fn endpoint_preset(provider: &str) -> Option<&'static EndpointPreset> {
    ENDPOINT_PRESETS.iter().find(|p| p.id == provider)
}

impl AiConfig {
    pub fn endpoint_hash(&self) -> String {
        use sha2::{Digest, Sha256};
        // Use the same normalized route as requests, including proxy queries.
        let route = api_url(self).unwrap_or_else(|_| self.endpoint.trim().to_owned());
        let digest = Sha256::digest(route.as_bytes());
        digest.iter().map(|b| format!("{b:02x}")).collect()
    }

    pub fn credential_name(&self) -> String {
        let name = key_name(&self.provider);
        if let Some(original) = &self.original_endpoint_hash {
            let current = self.endpoint_hash();
            if current != *original {
                return format!("{name}-{current}");
            }
        }
        name.to_owned()
    }
}

fn key_name(provider: &str) -> &'static str {
    match provider {
        "openai" => "openai-key", "google" => "google-key",
        _ => endpoint_preset(provider).map_or("anthropic-key", |preset| preset.key),
    }
}

pub(crate) fn provider_label(p: &str) -> &'static str {
    match p {
        "openai" => "OpenAI", "google" => "Google",
        "codex" => "ChatGPT via Codex", "claude_code" => "Claude Code", "copilot" => "GitHub Copilot",
        _ => match endpoint_preset(p) {
            Some(preset) => preset.product.unwrap_or_else(|| tr!("core-ai-your-compatible-ai-server")),
            None => "Anthropic",
        },
    }
}

/// Accept a server root, API base or complete endpoint, preserving proxy paths and query parameters.
pub(crate) fn api_url(c: &AiConfig) -> Result<String, String> {
    let default = match c.provider.as_str() {
        "anthropic" => API_URL,
        "openai" => "https://api.openai.com/v1/chat/completions",
        "google" => "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
        _ => endpoint_preset(&c.provider).ok_or(tr!("core-ai-choose-a-supported-provider-in-preferences"))?.base,
    };
    let endpoint = if c.endpoint.trim().is_empty() { default } else { c.endpoint.trim() };
    if endpoint.is_empty() { return Err(tr!("core-ai-set-the-api-endpoint-url-in").into()); }
    let mut url = url::Url::parse(endpoint).map_err(|_| tr!("core-ai-enter-a-complete-http-or-https"))?;
    if !["http", "https"].contains(&url.scheme()) || url.host_str().is_none() || !url.username().is_empty() || url.password().is_some() || url.fragment().is_some() {
        return Err(tr!("core-ai-use-an-http-or-https-endpoint").into());
    }
    let path = url.path().trim_end_matches('/');
    let path = if c.provider == "anthropic" {
        if path.ends_with("/messages") { path.to_string() }
        else if path.is_empty() { "/v1/messages".into() }
        else { format!("{path}/messages") }
    } else if path.ends_with("/chat/completions") {
        path.to_string()
    } else if path.is_empty() || (c.provider == "ollama" && path == "/api") {
        "/v1/chat/completions".into()
    } else {
        format!("{path}/chat/completions")
    };
    url.set_path(&path);
    Ok(url.into())
}

fn model_override<'a>(c: &'a AiConfig, feature: &str) -> Option<&'a str> {
    c.models.get(feature).map(|s| s.trim()).filter(|s| !s.is_empty())
        .or_else(|| (!c.default_model.trim().is_empty()).then(|| c.default_model.trim()))
        // Older settings may only have per-feature models; test the commit model in that case.
        .or_else(|| (feature == "test").then(|| c.models.get("commit").map(|s| s.trim()).filter(|s| !s.is_empty())).flatten())
}

fn selected_model(c: &AiConfig, feature: &str) -> Result<String, String> {
    match model_override(c, feature) {
        Some(m) => Ok(m.to_string()),
        None if c.provider == "anthropic" => Ok(MODEL.into()),
        None => Err(tr!("core-ai-set-a-default-model-in-preferences").into()),
    }
}

/// Check configuration without making a network request.
pub fn configured() -> bool {
    let c = config();
    c.enabled && if let Some(agent) = ai_cli::Agent::from_provider(&c.provider) {
        ai_cli::signed_in(agent, &c.cli_path, &c.cli_config_dir)
    } else {
        api_url(&c).is_ok() && selected_model(&c, "test").is_ok()
            && (endpoint_preset(&c.provider).is_some() || secret_get(&c.credential_name()).is_some())
    }
}

/// Validate prompt-only replies before a helper puts them into a commit or file.
fn validate_answer(v: &Value, schema: &Value) -> Result<(), String> {
    match schema["type"].as_str() {
        Some("object") => {
            let obj = v.as_object().ok_or(tr!("core-ai-expected-a-json-object"))?;
            if let Some(required) = schema["required"].as_array() {
                for name in required.iter().filter_map(Value::as_str) {
                    if !obj.contains_key(name) { return Err(tr!("core-ai-missing-field", name = name)); }
                }
            }
            if let Some(props) = schema["properties"].as_object() {
                for (name, value) in obj {
                    if let Some(field) = props.get(name) { validate_answer(value, field).map_err(|e| format!("{name}: {e}"))?; }
                    else if schema["additionalProperties"] == false { return Err(tr!("core-ai-unexpected-field", name = name)); }
                }
            }
        }
        Some("array") => {
            for item in v.as_array().ok_or(tr!("core-ai-expected-an-array"))? { validate_answer(item, &schema["items"])?; }
        }
        Some("string") if !v.is_string() => return Err(tr!("core-ai-expected-text").into()),
        Some("boolean") if !v.is_boolean() => return Err(tr!("core-ai-expected-true-or-false").into()),
        _ => {}
    }
    Ok(())
}

fn parse_answer(text: &str, schema: &Value, provider: &str) -> Result<Value, String> {
    let mut text = text.trim();
    if text.starts_with("<think>") {
        text = text.split_once("</think>").map(|(_, rest)| rest.trim()).unwrap_or(text);
    }
    let fence = char::from(96).to_string().repeat(3);
    if text.starts_with(&fence) || text.starts_with("~~~") {
        if let Some((_, body)) = text.split_once('\n') {
            text = body.trim_end().trim_end_matches(char::from(96)).trim_end_matches('~').trim();
        }
    }
    let v: Value = serde_json::from_str(text).map_err(|_| tr!("core-ai-returned-an-invalid-json-answer-try", name = provider_label(provider)))?;
    validate_answer(&v, schema).map_err(|e| tr!("core-ai-returned-an-incomplete-answer-try-another", name = provider_label(provider), error = e))?;
    Ok(v)
}

fn system_with_instructions(c: &AiConfig, feature: &str, system: &str) -> String {
    let mut system = system.to_string();
    // A connection check shouldn't send saved repository-specific instructions to the provider.
    if feature != "test" {
        let preset = c.active_instruction_presets.get(feature)
            .and_then(|name| c.instruction_presets.get(feature)?.get(name))
            .map(|text| text.trim()).unwrap_or_default();
        for extra in [c.instructions.trim(), c.feature_instructions.get(feature).map(|s| s.trim()).unwrap_or(""), preset] {
            if !extra.is_empty() {
                system.push_str("\n\nFollow these instructions from the user as well:\n");
                system.push_str(extra);
            }
        }
    }
    system
}

/// All features, including PR drafting and conflict resolution, use this connection.
fn ask(feature: &str, system: &str, prompt: String, effort: &str, schema: Value) -> Result<Value, String> {
    crate::read_jobs::check()?;
    let c = config();
    if !c.enabled { return Err(tr!("core-ai-ai-features-are-turned-off-preferences").into()); }
    let system = system_with_instructions(&c, feature, system);
    let prompt = crate::ai_context::redact(&prompt);
    if let Some(agent) = ai_cli::Agent::from_provider(&c.provider) {
        let reply = ai_cli::ask(agent, &c.cli_path, &c.cli_config_dir, model_override(&c, feature), &system, &prompt, &schema)?;
        return parse_answer(&reply, &schema, &c.provider);
    }
    let model = selected_model(&c, feature)?;
    let url = api_url(&c)?;
    let key = secret_get(&c.credential_name()).filter(|k| !k.trim().is_empty());
    if key.is_none() && endpoint_preset(&c.provider).is_none() {
        return Err(tr!("core-ai-add-your-api-key-in-preferences", name = provider_label(&c.provider)));
    }
    if c.provider != "anthropic" {
        return ask_openai_style(&c, &url, &model, key.as_deref(), &system, &prompt, &schema);
    }
    let body = json!({
        "model": model, "max_tokens": 16000, "system": system,
        "messages": [{ "role": "user", "content": prompt }],
        "output_config": { "effort": effort, "format": { "type": "json_schema", "schema": schema } },
        "fallbacks": "default",
    });
    let request = crate::hosting::http_client().post(&url)
        .header("x-api-key", key.as_deref().unwrap_or_default())
        .header("anthropic-version", API_VERSION)
        .header("anthropic-beta", FALLBACK_BETA)
        .json(&body);
    let (status, value) = ai_response(request, &c.provider)?;
    let v = checked_response(status, value, &c.provider, key.as_deref())?;
    match v["stop_reason"].as_str() {
        Some("refusal") => return Err(tr!("core-ai-the-model-declined-this-request").into()),
        Some("max_tokens") => return Err(tr!("core-ai-the-answer-was-cut-off-try").into()),
        _ => {}
    }
    let text: String = v["content"].as_array().into_iter().flatten()
        .filter(|b| b["type"] == "text").filter_map(|b| b["text"].as_str()).collect();
    parse_answer(&text, &schema, &c.provider)
}

fn error_message(v: &Value) -> &str {
    v["error"]["message"].as_str().or(v["error"].as_str())
        .or(v[0]["error"]["message"].as_str()).or(v["message"].as_str()).unwrap_or(tr!("core-ai-request-failed"))
}

fn ai_response(request: reqwest::RequestBuilder, provider: &str) -> Result<(u16, Value), String> {
    let context = crate::read_jobs::context();
    crate::runtime().block_on(crate::read_jobs::wait_http(async {
        let mut response = request.send().await.map_err(crate::hosting::transport_error)?;
        let status = response.status();
        if status.is_redirection() {
            return Err(tr!("core-ai-redirected-the-request-update-the-endpoint", name = provider_label(provider)));
        }
        let mut body = Vec::new();
        while let Some(chunk) = response.chunk().await.map_err(crate::hosting::transport_error)? {
            if body.len() + chunk.len() > 10 * 1024 * 1024 {
                return Err(tr!("core-ai-the-ai-response-exceeded-its-10").into());
            }
            body.extend_from_slice(&chunk);
        }
        let value = match serde_json::from_slice(&body) {
            Ok(value) => value,
            Err(_) if !status.is_success() => Value::Null,
            Err(_) => return Err(tr!("core-ai-returned-an-invalid-api-response", name = provider_label(provider))),
        };
        Ok((status.as_u16(), value))
    }, context, std::time::Duration::from_secs(300)))
}

fn checked_response(status: u16, value: Value, provider: &str, key: Option<&str>) -> Result<Value, String> {
    let label = provider_label(provider);
    match status {
        200..=299 => Ok(value),
        413 => Err(tr!("core-ai-rejected-the-size-of-the-request", name = label)),
        401 | 403 => Err(tr!("core-ai-rejected-access-check-the-api-key", name = label)),
        429 => Err(tr!("core-ai-is-busy-or-its-rate-limit", name = label)),
        _ => {
            let message = error_message(&value);
            let message = key.filter(|key| !key.is_empty()).map_or_else(|| message.to_owned(), |key| message.replace(key, "[redacted]"));
            Err(tr!("core-ai-provider-error", provider = label, status = status, message = message.chars().take(300).collect::<String>()))
        }
    }
}

/// Retry only explicit output-format incompatibility, never auth, rate-limit or model errors.
fn unsupported_format(code: u16, v: &Value) -> bool {
    let message = format!("{} {}", error_message(v), v["error"]["param"].as_str().unwrap_or("")).to_lowercase();
    matches!(code, 400 | 422 | 501)
        && ["response_format", "json_schema", "json_object", "structured output", "structured_output"].iter().any(|s| message.contains(s))
        && ["unsupported", "not support", "does not support", "not available", "unknown", "unrecognized", "not permitted", "not allowed", "invalid", "extra", "must be", "only"].iter().any(|s| message.contains(s))
}

fn ask_openai_style(c: &AiConfig, url: &str, model: &str, key: Option<&str>, system: &str, prompt: &str, schema: &Value) -> Result<Value, String> {
    let modes: &[&str] = match c.response_format.as_str() {
        "" | "auto" => &["json_schema", "json_object", "text"],
        "json_schema" => &["json_schema"],
        "json_object" => &["json_object"],
        "text" => &["text"],
        _ => return Err(tr!("core-ai-choose-a-response-mode-in-preferences").into()),
    };
    let system = format!("{system}\n\nReturn only one JSON object matching this schema. Do not include Markdown or commentary:\n{schema}");
    for (index, mode) in modes.iter().enumerate() {
        let mut body = json!({
            "model": model,
            "messages": [{ "role": "system", "content": system }, { "role": "user", "content": prompt }],
            "stream": false,
        });
        if *mode == "json_schema" {
            body["response_format"] = json!({ "type": "json_schema", "json_schema": { "name": "answer", "strict": true, "schema": schema } });
        } else if *mode == "json_object" {
            body["response_format"] = json!({ "type": "json_object" });
        }
        let mut request = crate::hosting::http_client().post(url).json(&body);
        if let Some(key) = key.filter(|key| !key.is_empty()) { request = request.bearer_auth(key); }
        let (status, value) = ai_response(request, &c.provider)?;
        if index + 1 < modes.len() && unsupported_format(status, &value) { continue; }
        let v = checked_response(status, value, &c.provider, key)?;
        let choice = &v["choices"][0];
        if choice["finish_reason"] == "length" { return Err(tr!("core-ai-the-answer-was-cut-off-try-2").into()); }
        if choice["finish_reason"] == "content_filter" || choice["message"]["refusal"].as_str().is_some_and(|s| !s.is_empty()) {
            return Err(tr!("core-ai-the-model-declined-this-request").into());
        }
        let content = &choice["message"]["content"];
        let text = content.as_str().map(str::to_string).unwrap_or_else(|| content.as_array().into_iter().flatten().filter_map(|p| p["text"].as_str()).collect());
        return parse_answer(&text, schema, &c.provider);
    }
    Err(tr!("core-ai-the-server-could-not-produce-a").into())
}

pub fn test_connection() -> Result<String, String> {
    let schema = json!({ "type": "object", "properties": { "ok": { "type": "boolean" } }, "required": ["ok"], "additionalProperties": false });
    let v = ask("test", "Answer with {\"ok\": true}.", "Reply ok.".into(), "low", schema)?;
    if v["ok"] != true { return Err(tr!("core-ai-the-server-answered-but-did-not").into()); }
    Ok(tr!("core-ai-connected-to-the-selected-model-answered", name = provider_label(&config().provider)))
}

fn staged_or_all(dir: &Path, untracked: &str) -> Result<String, String> {
    let staged = crate::ai_context::diff(dir, &["diff", "--cached"])?;
    if !staged.trim().is_empty() { return Ok(staged); }
    let has_head = git::run(dir, &["rev-parse", "--verify", "HEAD"]).ok;
    let mut diff = if has_head { crate::ai_context::diff(dir, &["diff", "HEAD"])? } else { String::new() };
    diff.push_str(untracked);
    Ok(diff)
}

const COMMIT_SYSTEM: &str = "You write git commit messages. Read the diff and describe what changed and why it matters, \
following the repository's existing message style shown in the recent commits. The summary is one line, imperative mood, \
at most 72 characters, no trailing period. The description explains the change in a few short lines, or is empty for trivial changes.";
const COMMIT_DETAIL_BUDGET: usize = 24 * 1024;

pub(crate) fn size_limited(error: &str) -> bool {
    // GitCraft's own size errors are in the interface language; a provider's are in English.
    if gitcraft_l10n::mentions!(error, "core-ai-the-answer-was-cut-off-try")
        || gitcraft_l10n::mentions!(error, "core-ai-the-answer-was-cut-off-try-2")
        || gitcraft_l10n::mentions!(error, "core-ai-the-ai-process-returned-too-much")
        || gitcraft_l10n::mentions!(error, "core-ai-rejected-the-size-of-the-request", name)
    {
        return true;
    }
    let error = error.to_ascii_lowercase();
    ["context_length_exceeded", "context length", "context window", "context limit", "input is too long",
        "prompt is too long", "too many tokens", "request too large", "payload too large",
        "rejected the size of the request", "answer was cut off", "returned too much output"]
        .iter().any(|limit| error.contains(limit))
}

/// Whether an AI error points to Preferences > AI, so the interface can offer to open it.
pub fn mentions_settings(error: &str) -> bool {
    gitcraft_l10n::mentions!(error, "core-ai-settings")
}

struct CommitContext {
    detail: String,
    history: String,
    changes: Vec<String>,
    include_untracked: bool,
    large: bool,
}

/// Select the saved commit's changes when renaming; never include work in progress.
fn commit_context(dir: &Path, sha: Option<&str>, untracked: &str) -> Result<CommitContext, String> {
    use crate::ai_context::{append_limited, diff_limited};
    let (mut detail, recent, original, changes, include_untracked) = if let Some(sha) = sha {
        let revision = format!("{sha}^{{commit}}");
        let resolved = git::run(dir, &["rev-parse", "--verify", "--end-of-options", &revision]);
        if !resolved.ok {
            return Err(resolved.message());
        }
        let oid = resolved.stdout.trim();
        // --root includes the initial commit; merges are compared with their first parent.
        let args = ["show", "--root", "--format=", "--diff-merges=first-parent", oid];
        let shown = diff_limited(dir, &args, COMMIT_DETAIL_BUDGET)?;
        let original = git::run(dir, &["log", "--encoding=UTF-8", "-1", "--format=%B", oid, "--"]).stdout;
        let recent = git::run(dir, &["log", "--encoding=UTF-8", "-15", "--format=%s", oid, "--"]).stdout;
        (shown, recent, original, args.map(str::to_owned).to_vec(), false)
    } else {
        let staged_args = ["diff", "--cached"];
        let staged = diff_limited(dir, &staged_args, COMMIT_DETAIL_BUDGET)?;
        let recent = git::run(dir, &["log", "--encoding=UTF-8", "-15", "--format=%s"]).stdout;
        if !staged.trim().is_empty() {
            (staged, recent, String::new(), staged_args.map(str::to_owned).to_vec(), false)
        } else if git::run(dir, &["rev-parse", "--verify", "HEAD"]).ok {
            let args = ["diff", "HEAD"];
            (diff_limited(dir, &args, COMMIT_DETAIL_BUDGET)?, recent, String::new(), args.map(str::to_owned).to_vec(), true)
        } else {
            (String::new(), recent, String::new(), Vec::new(), true)
        }
    };
    let mut large = detail.len() >= COMMIT_DETAIL_BUDGET.saturating_sub(4);
    if include_untracked {
        large |= append_limited(&mut detail, untracked, COMMIT_DETAIL_BUDGET);
    }
    if detail.trim().is_empty() {
        return Err(tr!("core-ai-there-are-no-changes-to-describe").into());
    }
    let mut history = String::from("Recent commit summaries in this repository:\n");
    append_limited(&mut history, &recent, 1200);
    if !original.is_empty() {
        history.push_str("\n\nExisting message (context only; describe the diff accurately):\n");
        append_limited(&mut history, &original, 2000);
    }
    Ok(CommitContext { detail, history, changes, include_untracked, large })
}

#[cfg(test)]
fn commit_prompt(dir: &Path, sha: Option<&str>, untracked: &str) -> Result<String, String> {
    let context = commit_context(dir, sha, untracked)?;
    Ok(detailed_commit_prompt(&context))
}

fn detailed_commit_prompt(context: &CommitContext) -> String {
    format!("{}\n\nDiff to describe:\n{}", context.history, context.detail)
}

fn commit_overview(dir: &Path, context: &CommitContext, untracked: &crate::ai_context::Untracked) -> Result<(usize, String), String> {
    let args: Vec<_> = context.changes.iter().map(String::as_str).collect();
    let approved = if context.include_untracked { untracked.files.as_slice() } else { &[] };
    crate::ai_context::summarize_changes(dir, &args, approved)
}

fn sampled_commit_prompt(context: &CommitContext, overview: &str) -> String {
    let mut prompt = format!("Summarize the main themes of this change set. This is a partial view of the changes. Do not infer omitted implementation details.\n\n{overview}\nSelected patch excerpt:\n");
    crate::ai_context::append_limited(&mut prompt, &context.detail, 8 * 1024);
    prompt
}

pub fn preview_commit_request(dir: &Path, untracked: &crate::ai_context::Untracked, config: &AiConfig) -> Result<String, String> {
    let context = commit_context(dir, None, &untracked.text)?;
    let prompt = if context.large {
        let (_, overview) = commit_overview(dir, &context, untracked)?;
        sampled_commit_prompt(&context, &overview)
    } else {
        detailed_commit_prompt(&context)
    };
    let model = if ai_cli::Agent::from_provider(&config.provider).is_some() {
        model_override(config, "commit").unwrap_or(tr!("core-ai-provider-default")).to_owned()
    } else {
        selected_model(config, "commit")?
    };
    Ok(tr!("core-ai-provider-model-instructions-first-request", name = provider_label(&config.provider), model = model, instructions = system_with_instructions(config, "commit", COMMIT_SYSTEM), prompt = crate::ai_context::redact(&prompt)))
}

#[derive(Debug)]
pub struct GeneratedCommitMessage {
    pub summary: String,
    pub description: String,
    pub local_fallback: bool,
}

pub fn commit_message(dir: &Path, sha: Option<&str>, untracked: &crate::ai_context::Untracked) -> Result<GeneratedCommitMessage, String> {
    let context = commit_context(dir, sha, &untracked.text)?;
    let schema = json!({
        "type": "object",
        "properties": { "summary": { "type": "string" }, "description": { "type": "string" } },
        "required": ["summary", "description"],
        "additionalProperties": false
    });
    let generate = |prompt| -> Result<GeneratedCommitMessage, String> {
        let v = ask("commit", COMMIT_SYSTEM, prompt, "low", schema.clone())?;
        let summary = v["summary"].as_str().unwrap_or_default().trim();
        if summary.is_empty() {
            return Err(tr!("core-ai-the-ai-returned-an-empty-commit").into());
        }
        Ok(GeneratedCommitMessage {
            summary: summary.to_owned(),
            description: v["description"].as_str().unwrap_or_default().to_string(),
            local_fallback: false,
        })
    };
    if !context.large {
        match generate(detailed_commit_prompt(&context)) {
            Err(error) if size_limited(&error) => {}
            result => return result,
        }
    }
    let (count, overview) = commit_overview(dir, &context, untracked)?;
    if context.large {
        match generate(sampled_commit_prompt(&context, &overview)) {
            Err(error) if size_limited(&error) => {}
            result => return result,
        }
    }
    let prompt = if context.large {
        format!("Write a short commit message based on this file summary. Avoid implementation details.\n\n{overview}")
    } else {
        format!("Summarize the main themes of this change set. This is a partial view of the changes. Do not infer omitted implementation details.\n\n{overview}")
    };
    match generate(prompt) {
        Err(error) if size_limited(&error) && count > 0 => {
            let files = if count == 1 { "file" } else { "files" };
            Ok(GeneratedCommitMessage {
                summary: format!("Update {count} {files}"),
                description: crate::ai_context::redact(&overview).into_owned(),
                local_fallback: true,
            })
        }
        result => result,
    }
}

pub fn stash_message(dir: &Path, untracked: &str) -> Result<String, String> {
    let diff = staged_or_all(dir, untracked)?;
    if diff.trim().is_empty() {
        return Err(tr!("core-ai-there-are-no-changes-to-stash").into());
    }
    let schema = json!({ "type": "object", "properties": { "title": { "type": "string" } }, "required": ["title"], "additionalProperties": false });
    let v = ask(
        "stash",
        "You name git stashes. Give a short title (under 60 characters) saying what work in progress these changes hold.",
        format!("Changes being stashed:\n{diff}"),
        "low",
        schema,
    )?;
    Ok(v["title"].as_str().unwrap_or_default().to_string())
}

fn explain(prompt: String) -> Result<String, String> {
    let schema = json!({ "type": "object", "properties": { "explanation": { "type": "string" } }, "required": ["explanation"], "additionalProperties": false });
    let v = ask(
        "explain",
        "You explain code changes to someone who may not be a programmer. Say what changed, why it likely matters, and anything risky \
         worth checking, in plain language and short paragraphs or bullet points. Mention file names where helpful.",
        prompt,
        "medium",
        schema,
    )?;
    Ok(v["explanation"].as_str().unwrap_or_default().to_string())
}

pub fn explain_commit(dir: &Path, sha: &str) -> Result<String, String> {
    let metadata = git::run(dir, &["log", "-1", "--format=fuller", sha, "--"]);
    if !metadata.ok { return Err(metadata.message()); }
    let diff = crate::ai_context::diff(dir, &["show", "--root", "--format=", "--diff-merges=first-parent", sha])?;
    explain(format!("Explain this commit:\n{}\n{diff}", metadata.stdout))
}

/// Explain the uncommitted changes to tracked files (staged and not).
pub fn explain_working(dir: &Path) -> Result<String, String> {
    let has_head = git::run(dir, &["rev-parse", "--verify", "-q", "HEAD"]).ok;
    let diff = if has_head { crate::ai_context::diff(dir, &["diff", "HEAD"])? } else { crate::ai_context::diff(dir, &["diff", "--cached"])? };
    if diff.trim().is_empty() {
        return Err(tr!("core-ai-there-are-no-changes-to-tracked").into());
    }
    explain(format!("Explain these uncommitted changes in the working folder (not yet committed):\n{diff}"))
}

/// Explain what a branch adds compared with another (usually the main branch).
pub fn explain_branch(dir: &Path, branch: &str, base: &str) -> Result<String, String> {
    let log = git::run(dir, &["log", "--format=- %s", &format!("{base}..{branch}")]).stdout;
    let diff = crate::ai_context::diff(dir, &["diff", &format!("{base}...{branch}")])?;
    if log.trim().is_empty() && diff.trim().is_empty() {
        return Err(tr!("core-ai-has-no-changes-compared-with", branch = branch, base = base));
    }
    explain(format!("Explain what branch '{branch}' changes compared with '{base}'.\nCommits:\n{log}\nCombined diff:\n{diff}"))
}

#[derive(serde::Serialize, serde::Deserialize, Clone, Debug)]
pub struct ComposedCommit {
    pub summary: String,
    pub description: String,
    pub files: Vec<String>,
}

/// "Compose commits with AI": split the uncommitted changes into a few focused commits (whole files).
pub fn compose(dir: &Path, untracked: crate::ai_context::Untracked) -> Result<Vec<ComposedCommit>, String> {
    let st = git::try_status(dir)?;
    let mut files: Vec<String> = st.unstaged.iter().chain(st.staged.iter()).filter(|f| f.status != '?' && !crate::ai_context::sensitive_path(&f.path)).map(|f| f.path.clone()).chain(untracked.files).collect();
    files.sort();
    files.dedup();
    if files.is_empty() {
        return Err(tr!("core-ai-there-are-no-changes-to-compose").into());
    }
    let has_head = git::run(dir, &["rev-parse", "--verify", "HEAD"]).ok;
    let mut diff = crate::ai_context::diff(dir, if has_head { &["diff", "HEAD"] } else { &["diff", "--cached"] })?;
    diff.push_str(&untracked.text);
    compose_files(files, diff)
}

pub(crate) fn recompose_paths(dir: &Path, base: &str, original: &str) -> Result<Vec<String>, String> {
    let out = git::run(dir, &["diff", "--name-only", "--no-renames", "--ignore-submodules=none", "-z", base, original, "--"]);
    if !out.ok { return Err(out.message()); }
    Ok(out.stdout.split_terminator('\0').map(str::to_owned).collect())
}

/// Review the two committed trees so working-copy conversions and edits cannot enter the plan.
pub fn compose_tree(dir: &Path, base: &str, original: &str) -> Result<Vec<ComposedCommit>, String> {
    // The plan is checked and applied from the top of the working tree, so it names files from there.
    let top = crate::git::repo_root(dir);
    let dir = top.as_deref().unwrap_or(dir);
    let (private, shared): (Vec<_>, Vec<_>) = recompose_paths(dir, base, original)?
        .into_iter().partition(|file| crate::ai_context::sensitive_path(file));
    if private.is_empty() && shared.is_empty() {
        return Err(tr!("core-ai-there-are-no-tree-changes-to").into());
    }
    let mut commits = if shared.is_empty() {
        Vec::new()
    } else {
        let diff = crate::ai_context::diff(dir, &["diff", "--no-renames", base, original])?;
        compose_files(shared, diff)?
    };
    if !private.is_empty() {
        commits.push(ComposedCommit { summary: "Preserve local files".into(), description: String::new(), files: private });
    }
    Ok(commits)
}

fn compose_files(files: Vec<String>, diff: String) -> Result<Vec<ComposedCommit>, String> {
    let prompt = format!("Changed files (every one must appear in exactly one commit):\n{}\n\nDiff:\n{diff}", files.join("\n"));
    let schema = json!({
        "type": "object",
        "properties": {
            "commits": {
                "type": "array",
                "items": {
                    "type": "object",
                    "properties": {
                        "summary": { "type": "string" },
                        "description": { "type": "string" },
                        "files": { "type": "array", "items": { "type": "string" } }
                    },
                    "required": ["summary", "description", "files"],
                    "additionalProperties": false
                }
            }
        },
        "required": ["commits"],
        "additionalProperties": false
    });
    let v = ask(
        "compose",
        "You organise uncommitted work into a small number of focused git commits, oldest first. Group whole files that belong to the \
         same logical change. Every listed file goes in exactly one commit. Each commit gets an imperative one-line summary of at most \
         72 characters and a short description (may be empty).",
        prompt,
        "medium",
        schema,
    )?;
    let mut out: Vec<ComposedCommit> = serde_json::from_value(v["commits"].clone()).map_err(|e| e.to_string())?;
    // Keep only real changed files, each once; anything left out goes into a final commit.
    let mut used = std::collections::HashSet::new();
    for c in &mut out {
        c.files.retain(|f| files.contains(f) && used.insert(f.clone()));
    }
    out.retain(|c| !c.files.is_empty());
    let rest: Vec<String> = files.iter().filter(|f| !used.contains(*f)).cloned().collect();
    if !rest.is_empty() {
        out.push(ComposedCommit { summary: "Remaining changes".into(), description: String::new(), files: rest });
    }
    Ok(out)
}

/// Pull Request (GKAIPreferences-PullRequest): a title and description from a branch's commits and changes.
pub fn pull_request_text(dir: &Path, source: &str, target: &str) -> Result<(String, String), String> {
    let base = format!("{target}...{source}");
    let log = git::run(dir, &["log", "--format=- %s%n%b", &format!("{target}..{source}")]).stdout;
    let diff = crate::ai_context::diff(dir, &["diff", &base])?;
    if log.trim().is_empty() && diff.trim().is_empty() {
        return Err(tr!("core-ai-has-no-changes-compared-with-2", source = source, target = target));
    }
    let prompt = format!("Write a pull request for merging '{source}' into '{target}'.\nCommits:\n{log}\nCombined diff:\n{diff}");
    let schema = json!({ "type": "object", "properties": { "title": { "type": "string" }, "description": { "type": "string" } }, "required": ["title", "description"], "additionalProperties": false });
    let v = ask(
        "pr",
        "You write pull request titles and descriptions. The title is one short line. The description says what changed and why, \
         lists notable changes as bullet points, and mentions anything reviewers should check. Use Markdown.",
        prompt,
        "medium",
        schema,
    )?;
    Ok((v["title"].as_str().unwrap_or_default().to_string(), v["description"].as_str().unwrap_or_default().to_string()))
}

/// Conflict Resolution (GKAIPreferences-ConflictResolution): a merged version of a conflicted file, for the
/// merge tool's Output (the person reviews it before saving).
/// One conflict as the AI resolved it: what it was, how it was resolved, and how sure the AI is.
#[derive(Clone, Debug, PartialEq)]
pub struct ConflictNote {
    pub summary: String,
    pub explanation: String,
    /// "high", "medium" or "low".
    pub confidence: String,
}

pub fn resolve_conflict(base: &str, ours: &str, theirs: &str, file: &str) -> Result<(String, Vec<ConflictNote>), String> {
    let prompt = format!("File: {file}\n\n=== BASE (common ancestor) ===\n{base}\n=== CURRENT (ours) ===\n{ours}\n=== INCOMING (theirs) ===\n{theirs}");
    let note = json!({ "type": "object", "properties": { "summary": { "type": "string" }, "explanation": { "type": "string" }, "confidence": { "type": "string", "enum": ["high", "medium", "low"] } }, "required": ["summary", "explanation", "confidence"], "additionalProperties": false });
    let schema = json!({ "type": "object", "properties": { "merged": { "type": "string" }, "conflicts": { "type": "array", "items": note } }, "required": ["merged", "conflicts"], "additionalProperties": false });
    let v = ask(
        "conflict",
        "You resolve git merge conflicts. Combine the current and incoming versions so both sides' intended changes are kept \
         where possible. Return the complete merged file without conflict markers, preserving formatting and line endings. \
         For each conflicting region, add an entry to `conflicts`: a short summary of the region, how you resolved it and why, \
         and your confidence (high, medium or low) that the resolution keeps both sides' intent.",
        prompt,
        "high",
        schema,
    )?;
    let notes = v["conflicts"].as_array().map(|list| list.iter().map(|n| ConflictNote {
        summary: n["summary"].as_str().unwrap_or_default().to_owned(),
        explanation: n["explanation"].as_str().unwrap_or_default().to_owned(),
        confidence: match n["confidence"].as_str() { Some(c @ ("high" | "medium" | "low")) => c.to_owned(), _ => "low".to_owned() },
    }).collect()).unwrap_or_default();
    Ok((v["merged"].as_str().unwrap_or_default().to_string(), notes))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn own_errors_are_recognized_in_any_interface_language() {
        let before = gitcraft_l10n::language();
        for language in [gitcraft_l10n::Language::English, gitcraft_l10n::Language::Pseudo] {
            gitcraft_l10n::set_language(language);
            let rejected = tr!("core-ai-rejected-the-size-of-the-request", name = provider_label("openai"));
            assert!(size_limited(&rejected), "{language:?}: {rejected}");
            assert!(size_limited(&format!("Codex: {}", tr!("core-ai-the-ai-process-returned-too-much"))));
            assert!(!size_limited(tr!("core-ai-the-model-declined-this-request")));
            let key = tr!("core-ai-add-your-api-key-in-preferences", name = provider_label("google"));
            assert!(mentions_settings(&key), "{language:?}: {key}");
            assert!(!mentions_settings(tr!("core-ai-there-are-no-changes-to-describe")));
        }
        gitcraft_l10n::set_language(before);
        assert!(size_limited("This model's maximum context length is 8192 tokens"));
    }

    #[test]
    fn dependency_context_uses_staged_or_saved_evidence_without_worktree_leaks() {
        let folder = tempfile::tempdir().unwrap();
        let dir = folder.path();
        let run = |args: &[&str]| {
            let result = git::run(dir, args);
            assert!(result.ok, "{}", result.message());
            result.stdout
        };
        run(&["init", "-q"]);
        run(&["config", "user.name", "Test"]);
        run(&["config", "user.email", "test@example.invalid"]);
        run(&["-c", "commit.gpgsign=false", "commit", "--allow-empty", "-qm", "Initial"]);
        std::fs::create_dir_all(dir.join("vendor/example/src")).unwrap();
        std::fs::write(dir.join("vendor/example/src/lib.rs"), "bulk-source\n".repeat(160_000)).unwrap();
        let notes = dir.join("vendor/example/GITCRAFT-PATCH.txt");
        std::fs::write(&notes, "staged security fix: use mutable out pointer\n").unwrap();
        std::fs::write(dir.join("app.txt"), "application change\n").unwrap();
        run(&["add", "."]);
        std::fs::write(&notes, "unstaged private note\n").unwrap();
        let prompt = commit_prompt(dir, None, &crate::ai_context::untracked(dir).unwrap()).unwrap();
        assert!(prompt.len() < 4000);
        assert!(prompt.contains("staged security fix"));
        assert!(prompt.contains("+application change"));
        assert!(prompt.contains("+160000/-0 lines"));
        assert!(!prompt.contains("+bulk-source"));
        assert!(!prompt.contains("unstaged private note"));
        let mut preferences = AiConfig::default();
        preferences.instruction_presets.insert("commit".into(), [("short".into(), "Use a short title.".into())].into());
        preferences.active_instruction_presets.insert("commit".into(), "short".into());
        let review = preview_commit_request(dir, &crate::ai_context::Untracked::default(), &preferences).unwrap();
        assert!(review.contains("Use a short title."));
        assert!(review.contains("app.txt"));
        assert!(review.contains("staged security fix"));
        assert!(!review.contains("unstaged private note"));
        run(&["-c", "commit.gpgsign=false", "commit", "-qm", "Import dependency with security fix"]);
        let saved = run(&["rev-parse", "HEAD"]);
        let renamed = commit_prompt(dir, Some(saved.trim()), "").unwrap();
        assert!(renamed.contains("staged security fix"));
        assert!(!renamed.contains("unstaged private note"));
        std::fs::write(dir.join("new-untracked.txt"), "pending\n").unwrap();
        assert!(commit_prompt(dir, None, &crate::ai_context::untracked(dir).unwrap()).unwrap().contains("new-untracked.txt"));
    }

    #[test]
    fn rename_context_uses_the_selected_commit_without_pending_changes() {
        let d = std::env::temp_dir().join(format!("gitcraft-ai-rename-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&d);
        std::fs::create_dir_all(&d).unwrap();
        let run = |args: &[&str]| {
            let result = git::run(&d, args);
            assert!(result.ok, "{}", result.message());
            result.stdout
        };
        run(&["init", "-q"]);
        run(&["config", "user.name", "Test"]);
        run(&["config", "user.email", "test@example.invalid"]);
        std::fs::write(d.join("saved.txt"), "saved-root-change\n").unwrap();
        run(&["add", "."]);
        run(&["-c", "commit.gpgsign=false", "commit", "-qm", "Original message"]);
        let root = run(&["rev-parse", "HEAD"]).trim().to_string();
        std::fs::write(d.join("later.txt"), "later-commit-change\n").unwrap();
        run(&["add", "."]);
        run(&["-c", "commit.gpgsign=false", "commit", "-qm", "Later message"]);
        std::fs::write(d.join("saved.txt"), "staged-secret-marker\n").unwrap();
        run(&["add", "saved.txt"]);
        std::fs::write(d.join("saved.txt"), "unstaged-secret-marker\n").unwrap();
        run(&["config", "i18n.logOutputEncoding", "UTF-16"]);
        let prompt = commit_prompt(&d, Some(&root), "").unwrap();
        assert!(prompt.contains("+saved-root-change"));
        assert!(prompt.contains("Original message"));
        for excluded in ["later-commit-change", "staged-secret-marker", "unstaged-secret-marker"] {
            assert!(!prompt.contains(excluded), "{excluded}");
        }
        assert!(commit_prompt(&d, None, "").unwrap().contains("staged-secret-marker"));
        assert!(commit_prompt(&d, Some("missing-commit"), "").is_err());
        let _ = std::fs::remove_dir_all(&d);
    }

    #[test]
    fn needs_a_key_and_refuses_empty_changes() {
        // With no changes, nothing is sent to the API.
        let d = std::env::temp_dir().join(format!("gitcraft-ai-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&d);
        std::fs::create_dir_all(&d).unwrap();
        assert!(git::run(&d, &["init", "-q"]).ok);
        assert!(commit_message(&d, None, &Default::default()).unwrap_err().contains("no changes"));
        assert!(compose(&d, Default::default()).unwrap_err().contains("no changes"));
        let _ = std::fs::remove_dir_all(&d);
    }
}


#[cfg(test)]
mod connection_tests {
    use super::*;
    use std::io::{BufRead, Read, Write};
    use std::net::TcpListener;

    fn local_config() -> AiConfig {
        AiConfig { provider: "custom".into(), default_model: "local-model".into(), ..Default::default() }
    }

    #[test]
    fn edited_urls_do_not_inherit_the_previous_servers_key() {
        let mut c = AiConfig { provider: "custom".into(), endpoint: "https://first.test/v1".into(), ..Default::default() };
        let first = c.credential_name();
        assert_eq!(first, "custom-ai-key");
        c.original_endpoint_hash = Some(c.endpoint_hash());
        c.endpoint = "https://second.test/v1".into();
        let second = c.credential_name();
        assert_ne!(second, first);
        for equivalent in ["https://second.test/v1/", "https://second.test/v1/chat/completions", "https://second.test"] {
            c.endpoint = equivalent.into();
            assert_eq!(c.credential_name(), second);
        }
        c.endpoint = "https://third.test/v1".into();
        assert_ne!(c.credential_name(), second);
        c.endpoint = "https://first.test/v1".into();
        assert_eq!(c.credential_name(), first);
    }

    #[test]
    fn endpoint_presets_use_independent_settings_and_standard_chat_routes() {
        let mut keys = std::collections::HashSet::new();
        for preset in ENDPOINT_PRESETS {
            let config = AiConfig { provider: preset.id.into(), ..Default::default() };
            assert!(keys.insert(key_name(preset.id)));
            assert_ne!(key_name(preset.id), key_name("anthropic"));
            if preset.id == "custom" {
                assert!(api_url(&config).is_err());
            } else {
                assert_eq!(api_url(&config).unwrap(), format!("{}/chat/completions", preset.base));
            }
        }
        assert_eq!(key_name("custom"), "custom-ai-key");
        assert_eq!(key_name("ollama"), "ollama-key");
        assert!(endpoint_preset("codex").is_none());
    }

    #[test]
    fn endpoint_roots_bases_complete_urls_and_queries() {
        let mut c = local_config();
        for endpoint in ["http://localhost:1234", "http://localhost:1234/v1/", "http://localhost:1234/v1/chat/completions"] {
            c.endpoint = endpoint.into();
            assert_eq!(api_url(&c).unwrap(), "http://localhost:1234/v1/chat/completions");
        }
        c.endpoint = "https://example.test/proxy/v1/?api-version=1".into();
        assert_eq!(api_url(&c).unwrap(), "https://example.test/proxy/v1/chat/completions?api-version=1");
        for endpoint in ["", "localhost:1234", "file:///tmp/model", "https://user:pass@example.test/v1", "https://example.test/#fragment"] {
            c.endpoint = endpoint.into();
            assert!(api_url(&c).is_err(), "{endpoint}");
        }
        c.provider = "ollama".into();
        c.endpoint = "http://localhost:11434/api".into();
        assert_eq!(api_url(&c).unwrap(), "http://localhost:11434/v1/chat/completions");
        c.provider = "anthropic".into();
        c.endpoint = "https://example.test/v1".into();
        assert_eq!(api_url(&c).unwrap(), "https://example.test/v1/messages");
    }

    #[test]
    fn every_feature_inherits_default_and_keeps_overrides_and_legacy_settings() {
        let mut c = local_config();
        for feature in ["commit", "compose", "stash", "explain", "pr", "conflict", "test"] {
            assert_eq!(selected_model(&c, feature).unwrap(), "local-model");
        }
        c.models.insert("conflict".into(), " larger-local-model ".into());
        assert_eq!(selected_model(&c, "conflict").unwrap(), "larger-local-model");
        assert_eq!(selected_model(&c, "test").unwrap(), "local-model");
        let legacy: AiConfig = serde_json::from_value(json!({"provider":"ollama", "models":{"commit":"old-model"}})).unwrap();
        assert_eq!(selected_model(&legacy, "commit").unwrap(), "old-model");
        assert_eq!(selected_model(&legacy, "test").unwrap(), "old-model");
        assert!(selected_model(&legacy, "pr").is_err());
    }

    #[test]
    fn validates_nested_composition_and_refuses_incomplete_or_wrong_types() {
        let schema = json!({
            "type":"object", "properties":{"commits":{"type":"array","items":{
                "type":"object", "properties":{"summary":{"type":"string"},"files":{"type":"array","items":{"type":"string"}}},
                "required":["summary","files"],"additionalProperties":false
            }}}, "required":["commits"], "additionalProperties":false
        });
        let valid = json!({"commits":[{"summary":"Update file","files":["a.rs"]}]});
        let fence = char::from(96).to_string().repeat(3);
        let answer = format!("<think>reasoning</think>\n{fence}json\n{valid}\n{fence}");
        assert_eq!(parse_answer(&answer, &schema, "custom").unwrap(), valid);
        for bad in [json!({}), json!({"commits":[{"summary":1,"files":[]}]}), json!({"commits":[{"summary":"x","files":[false]}]})] {
            assert!(parse_answer(&bad.to_string(), &schema, "custom").is_err());
        }
        assert!(parse_answer("", &schema, "custom").is_err());
    }

    /// Loopback-only fake server; no external provider or credential store is contacted.
    fn server(replies: Vec<(u16, Value)>) -> (String, std::thread::JoinHandle<Vec<(String, Value)>>) {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        listener.set_nonblocking(true).unwrap();
        let url = format!("http://{}/v1/chat/completions", listener.local_addr().unwrap());
        let handle = std::thread::spawn(move || {
            let mut requests = Vec::new();
            for (status, reply) in replies {
                let deadline = std::time::Instant::now() + std::time::Duration::from_secs(5);
                let stream = loop {
                    match listener.accept() {
                        Ok((stream, _)) => break stream,
                        Err(e) if e.kind() == std::io::ErrorKind::WouldBlock && std::time::Instant::now() < deadline => std::thread::sleep(std::time::Duration::from_millis(10)),
                        Err(e) => panic!("Expected local request: {e}"),
                    }
                };
                // Accepted sockets can inherit the listener's nonblocking mode on macOS.
                stream.set_nonblocking(false).unwrap();
                stream.set_read_timeout(Some(std::time::Duration::from_secs(5))).unwrap();
                let mut reader = std::io::BufReader::new(stream);
                let mut headers = String::new();
                let mut length = 0;
                loop {
                    let mut line = String::new();
                    reader.read_line(&mut line).unwrap();
                    if line == "\r\n" || line.is_empty() { break; }
                    if let Some(n) = line.to_ascii_lowercase().strip_prefix("content-length:") { length = n.trim().parse::<usize>().unwrap(); }
                    headers.push_str(&line);
                }
                let mut body = vec![0; length];
                reader.read_exact(&mut body).unwrap();
                requests.push((headers, serde_json::from_slice(&body).unwrap()));
                let body = reply.to_string();
                let mut stream = reader.into_inner();
                write!(stream, "HTTP/1.1 {status} Test\r\nContent-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}", body.len()).unwrap();
            }
            requests
        });
        (url, handle)
    }

    #[test]
    fn mock_server_reads_fragmented_requests_after_accept() {
        let (url, server) = server(vec![(200, json!({"ok":true}))]);
        let address = url.trim_start_matches("http://").split('/').next().unwrap();
        let mut client = std::net::TcpStream::connect(address).unwrap();
        client.set_read_timeout(Some(std::time::Duration::from_secs(5))).unwrap();
        client.write_all(b"POST /v1/chat/completions HTTP/1.1\r\nContent-Length: 2\r\n").unwrap();
        std::thread::sleep(std::time::Duration::from_millis(50));
        client.write_all(b"\r\n{").unwrap();
        std::thread::sleep(std::time::Duration::from_millis(50));
        client.write_all(b"}").unwrap();
        let mut response = String::new();
        client.read_to_string(&mut response).unwrap();
        assert!(response.starts_with("HTTP/1.1 200"));
        assert_eq!(server.join().unwrap()[0].1, json!({}));
    }

    #[test]
    fn keyless_server_falls_back_to_prompt_json_and_preserves_request() {
        let schema = json!({"type":"object","properties":{"ok":{"type":"boolean"}},"required":["ok"],"additionalProperties":false});
        let rejection = json!({"error":{"message":"response_format is not supported"}});
        let (url, server) = server(vec![
            (400, rejection.clone()), (422, rejection),
            (200, json!({"choices":[{"message":{"content":"{\"ok\":true}"},"finish_reason":"stop"}]})),
        ]);
        let c = local_config();
        assert_eq!(ask_openai_style(&c, &url, "local-model", None, "instructions", "changes", &schema).unwrap(), json!({"ok":true}));
        let requests = server.join().unwrap();
        assert_eq!(requests.len(), 3);
        assert_eq!(requests[0].1["response_format"]["type"], "json_schema");
        assert_eq!(requests[1].1["response_format"]["type"], "json_object");
        assert!(requests[2].1.get("response_format").is_none());
        for (headers, body) in requests {
            assert!(!headers.to_lowercase().contains("authorization:"));
            assert_eq!(body["model"], "local-model");
            assert_eq!(body["messages"][1]["content"], "changes");
            assert!(body["messages"][0]["content"].as_str().unwrap().contains("instructions"));
            assert!(body["messages"][0]["content"].as_str().unwrap().contains("\"ok\""));
        }
    }

    #[test]
    fn generating_a_commit_message_rejects_a_blank_summary() {
        let dir = tempfile::tempdir().unwrap();
        assert!(git::run(dir.path(), &["init", "-q"]).ok);
        std::fs::write(dir.path().join("example.txt"), "fixture change\n").unwrap();
        assert!(git::run(dir.path(), &["add", "example.txt"]).ok);
        let reply = json!({"choices":[{"message":{"content":json!({"summary":"  ","description":"Example"}).to_string()},"finish_reason":"stop"}]});
        let (url, server) = server(vec![(200, reply)]);
        let config = AiConfig { enabled: true, endpoint: url, response_format: "text".into(), ..local_config() };
        let result = with_config(config, || commit_message(dir.path(), None, &Default::default()));
        assert!(result.unwrap_err().contains("empty commit summary"));
        assert_eq!(server.join().unwrap().len(), 1);
    }

    #[test]
    fn a_large_commit_uses_an_overview_and_retries_without_patch_text() {
        let dir = tempfile::tempdir().unwrap();
        assert!(git::run(dir.path(), &["init", "-q"]).ok);
        std::fs::write(dir.path().join("early.txt"), "bulk change\n".repeat(6000)).unwrap();
        std::fs::write(dir.path().join("z-later.txt"), "important follow-up\n").unwrap();
        std::fs::write(dir.path().join(".env"), "fixture secret\n").unwrap();
        assert!(git::run(dir.path(), &["add", "."]).ok);
        let reply = json!({"choices":[{"message":{"content":json!({"summary":"Update project files","description":"Review both changed files."}).to_string()},"finish_reason":"stop"}]});
        let (url, worker) = server(vec![(413, json!({})), (200, reply)]);
        let config = AiConfig { enabled: true, endpoint: url, response_format: "text".into(), ..local_config() };
        let untracked = crate::ai_context::Untracked {
            files: vec!["outside-the-index.txt".into()],
            text: "outside-the-index contents".into(),
        };
        let result = with_config(config, || commit_message(dir.path(), None, &untracked)).unwrap();
        assert_eq!(result.summary, "Update project files");
        assert!(!result.local_fallback);
        let requests = worker.join().unwrap();
        let first = requests[0].1["messages"][1]["content"].as_str().unwrap();
        let second = requests[1].1["messages"][1]["content"].as_str().unwrap();
        assert!(first.len() <= 8 * 1024 && second.len() < first.len());
        assert!(first.contains("2 changed files") && first.contains("z-later.txt") && first.contains("Selected patch excerpt"));
        assert!(second.contains("z-later.txt") && !second.contains("bulk change"));
        assert!(!first.contains(".env") && !second.contains("fixture secret"));
        assert!(!first.contains("outside-the-index") && !second.contains("outside-the-index"));
    }

    #[test]
    fn a_persistent_size_limit_returns_a_local_file_summary() {
        let dir = tempfile::tempdir().unwrap();
        assert!(git::run(dir.path(), &["init", "-q"]).ok);
        std::fs::write(dir.path().join("example.txt"), "fixture change\n").unwrap();
        assert!(git::run(dir.path(), &["add", "example.txt"]).ok);
        let (url, worker) = server(vec![(413, json!({})), (413, json!({}))]);
        let config = AiConfig { enabled: true, endpoint: url, response_format: "text".into(), ..local_config() };
        let result = with_config(config, || commit_message(dir.path(), None, &Default::default())).unwrap();
        assert_eq!(result.summary, "Update 1 file");
        assert!(result.description.contains("example.txt"));
        assert!(result.local_fallback);
        assert_eq!(worker.join().unwrap().len(), 2);
    }

    #[test]
    fn commit_message_access_errors_still_report_the_provider_failure() {
        let dir = tempfile::tempdir().unwrap();
        assert!(git::run(dir.path(), &["init", "-q"]).ok);
        std::fs::write(dir.path().join("example.txt"), "fixture change\n").unwrap();
        assert!(git::run(dir.path(), &["add", "example.txt"]).ok);
        let (url, worker) = server(vec![(401, json!({}))]);
        let config = AiConfig { enabled: true, endpoint: url, response_format: "text".into(), ..local_config() };
        let result = with_config(config, || commit_message(dir.path(), None, &Default::default()));
        assert!(result.unwrap_err().contains("rejected access"));
        assert_eq!(worker.join().unwrap().len(), 1);
    }

    #[test]
    fn authenticated_server_and_explicit_modes_work_without_retry() {
        let (url, server) = server(vec![(200, json!({"choices":[{"message":{"content":"{\"ok\":true}"}}]}))]);
        let c = AiConfig { response_format: "text".into(), ..local_config() };
        let schema = json!({"type":"object","properties":{"ok":{"type":"boolean"}},"required":["ok"]});
        assert!(ask_openai_style(&c, &url, "model", Some("test-key"), "system", "prompt", &schema).is_ok());
        let requests = server.join().unwrap();
        assert_eq!(requests.len(), 1);
        assert!(requests[0].0.to_lowercase().contains("authorization: bearer test-key"));
        assert!(requests[0].1.get("response_format").is_none());
        let format_error = json!({"error":{"message":"response_format unsupported"}});
        for status in [401, 403, 404, 429, 500] { assert!(!unsupported_format(status, &format_error)); }
        assert!(!unsupported_format(400, &json!({"error":{"message":"model not found"}})));
    }
}


#[cfg(test)]
mod isolation_tests {
    use super::*;
    #[test]
    fn concurrent_workers_retain_their_request_snapshot_and_restore_it_afterwards() {
        let barrier=std::sync::Arc::new(std::sync::Barrier::new(2));
        std::thread::scope(|scope| {
            for model in ["first-connection","second-connection"] {
                let barrier=barrier.clone();
                scope.spawn(move || with_config(AiConfig {default_model:model.into(),..Default::default()},|| {
                    barrier.wait();assert_eq!(config().default_model,model);
                    with_config(AiConfig {default_model:"nested".into(),..Default::default()},||assert_eq!(config().default_model,"nested"));
                    assert_eq!(config().default_model,model);
                }));
            }
        });
        assert!(REQUEST_CONFIG.with(|slot|slot.borrow().is_none()));
    }
}
