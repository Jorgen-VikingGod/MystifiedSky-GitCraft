//! Read model catalogs from the same connection used to generate drafts.

use crate::{ai, ai_cli, hosting::secret_get};
use serde_json::Value;
use std::{collections::HashSet, time::Duration};

#[derive(Debug, PartialEq, Eq, serde::Serialize, Clone)]
pub struct Model {
    pub id: String,
    pub name: String,
}

impl Model {
    pub fn from_fields(row: &Value, id: &str, name: &str) -> Option<Self> {
        let id = row[id].as_str()?.trim();
        if id.is_empty() {
            return None;
        }
        let name = row[name]
            .as_str()
            .map(str::trim)
            .filter(|s| !s.is_empty())
            .unwrap_or(id);
        Some(Self {
            id: id.into(),
            name: name.into(),
        })
    }
}

pub fn list(config: &ai::AiConfig) -> Result<Vec<Model>, String> {
    let mut models = if let Some(agent) = ai_cli::Agent::from_provider(&config.provider) {
        ai_cli::list_models(agent, &config.cli_path, &config.cli_config_dir)?
    } else {
        let key = secret_get(&config.credential_name()).filter(|k| !k.trim().is_empty());
        list_api(config, key.as_deref())?
    };
    let mut seen = HashSet::new();
    models.retain(|model| seen.insert(model.id.clone()));
    Ok(models)
}

fn catalog_url(config: &ai::AiConfig) -> Result<url::Url, String> {
    let mut url =
        url::Url::parse(&ai::api_url(config)?).map_err(|_| tr!("core-ai-invalid-ai-endpoint-url"))?;
    let suffix = if config.provider == "anthropic" {
        "/messages"
    } else {
        "/chat/completions"
    };
    let base = url
        .path()
        .strip_suffix(suffix)
        .ok_or(tr!("core-ai-could-not-locate-the-model-list"))?;
    let path = format!("{base}/models");
    url.set_path(&path);
    Ok(url)
}

fn list_api(config: &ai::AiConfig, key: Option<&str>) -> Result<Vec<Model>, String> {
    let mut url = catalog_url(config)?;
    let provider = config.provider.as_str();
    let name = ai::provider_label(provider);
    if key.is_none() && ai::endpoint_preset(provider).is_none() {
        return Err(tr!("core-ai-save-your-api-key-first-then", name = name));
    }
    let client = crate::hosting::http_client();
    let anthropic = provider == "anthropic";
    if anthropic && !url.query_pairs().any(|(k, _)| k == "limit") {
        url.query_pairs_mut().append_pair("limit", "100");
    }
    let mut models = Vec::new();
    let mut cursor: Option<String> = None;
    for _ in 0..10 {
        let mut page = url.clone();
        if let Some(cursor) = &cursor {
            page.query_pairs_mut().append_pair("after_id", cursor);
        }
        let mut request = client.get(page.as_str()).header("Accept", "application/json");
        if let Some(key) = key {
            request = if anthropic {
                request
                    .header("x-api-key", key)
                    .header("anthropic-version", ai::API_VERSION)
            } else {
                request.bearer_auth(key)
            };
        }
        let context = crate::read_jobs::context();
        let body: Value = crate::runtime().block_on(crate::read_jobs::wait_http(async {
            let mut response = request.send().await.map_err(crate::hosting::transport_error)?;
            let status = response.status().as_u16();
            match status {
                200..=299 => {}
                300..=399 => return Err(tr!("core-ai-redirected-the-model-request-set-the", name = name)),
                401 | 403 => return Err(tr!("core-ai-rejected-access-to-the-model-list", name = name)),
                404 | 405 => return Err(tr!("core-ai-does-not-expose-a-model-list", name = name)),
                code => return Err(tr!("core-ai-returned-http-while-listing-models", name = name, code = code)),
            }
            let mut data = Vec::new();
            while let Some(chunk) = response.chunk().await.map_err(crate::hosting::transport_error)? {
                if data.len() + chunk.len() > 4 * 1024 * 1024 {
                    return Err(tr!("core-ai-returned-a-model-list-larger-than", name = name));
                }
                data.extend_from_slice(&chunk);
            }
            serde_json::from_slice(&data).map_err(|_| tr!("core-ai-did-not-return-a-readable-model", name = name))
        }, context, Duration::from_secs(12)))?;
        let rows = body["data"].as_array().ok_or_else(|| {
            tr!("core-ai-did-not-return-a-model-list", name = name)
        })?;
        models.extend(rows.iter().filter_map(|row| {
            let mut model = Model::from_fields(row, "id", "display_name")?;
            if provider == "google" {
                if let Some(id) = model.id.strip_prefix("models/") {
                    if model.name == model.id {
                        model.name = id.to_owned();
                    }
                    model.id = id.to_owned();
                }
            }
            Some(model)
        }));
        if !anthropic || body["has_more"] != true {
            return Ok(models);
        }
        let next = body["last_id"]
            .as_str()
            .ok_or(tr!("core-ai-the-model-list-did-not-include"))?;
        if cursor.as_deref() == Some(next) {
            return Err(tr!("core-ai-the-model-server-returned-the-same").into());
        }
        cursor = Some(next.into());
    }
    Err(tr!("core-ai-the-model-list-exceeded-the-page").into())
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::{
        io::{BufRead, BufReader, Write},
        net::TcpListener,
        thread,
    };

    #[test]
    fn catalogs_use_the_configured_api_base_and_keep_proxy_queries() {
        for (provider, endpoint, expected) in [
            ("openai", "", "https://api.openai.com/v1/models"),
            ("lm_studio", "", "http://localhost:1234/v1/models"),
            ("llama_cpp", "", "http://localhost:8080/v1/models"),
            ("ollama", "", "http://localhost:11434/v1/models"),
            (
                "google",
                "",
                "https://generativelanguage.googleapis.com/v1beta/openai/models",
            ),
            (
                "ollama",
                "http://localhost:11434/api",
                "http://localhost:11434/v1/models",
            ),
            (
                "custom",
                "https://example.com/proxy/v1/chat/completions?api-version=1",
                "https://example.com/proxy/v1/models?api-version=1",
            ),
            (
                "anthropic",
                "https://example.com/proxy/v1/messages",
                "https://example.com/proxy/v1/models",
            ),
        ] {
            let config = ai::AiConfig {
                provider: provider.into(),
                endpoint: endpoint.into(),
                ..Default::default()
            };
            assert_eq!(catalog_url(&config).unwrap().as_str(), expected);
        }
    }

    #[test]
    fn requests_anthropic_pages_with_the_saved_key_and_reads_display_names() {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let endpoint = format!("http://{}/proxy/v1", listener.local_addr().unwrap());
        let server = thread::spawn(move || {
            for (query, body) in [
                (
                    "limit=100",
                    r#"{"data":[{"id":"one","display_name":"Model One"}],"has_more":true,"last_id":"one"}"#,
                ),
                (
                    "limit=100&after_id=one",
                    r#"{"data":[{"id":"two"}],"has_more":false}"#,
                ),
            ] {
                let (mut socket, _) = listener.accept().unwrap();
                let request: Vec<_> = BufReader::new(&mut socket)
                    .lines()
                    .map(Result::unwrap)
                    .take_while(|l| !l.is_empty())
                    .collect();
                assert_eq!(request[0], format!("GET /proxy/v1/models?{query} HTTP/1.1"));
                assert!(request
                    .iter()
                    .any(|line| line.eq_ignore_ascii_case("x-api-key: test-key")));
                write!(socket, "HTTP/1.1 200 OK\r\nContent-Length: {}\r\nContent-Type: application/json\r\nConnection: close\r\n\r\n{body}", body.len()).unwrap();
            }
        });
        let config = ai::AiConfig {
            endpoint,
            ..Default::default()
        };
        let models = list_api(&config, Some("test-key")).unwrap();
        assert_eq!(
            models,
            [
                Model {
                    id: "one".into(),
                    name: "Model One".into()
                },
                Model {
                    id: "two".into(),
                    name: "two".into()
                }
            ]
        );
        server.join().unwrap();
    }
}
