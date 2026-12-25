use std::{sync::Arc, time::Duration};

use reqwest::{header::RETRY_AFTER, Request, Response};
use reqwest_middleware::{ClientBuilder, Middleware, Next};

use crate::apis::{configuration::Configuration, Api, ApiClient, *};

/// The Uremot API: `Uremot::new(key).agents().hire(...)`.
///
/// A call answered with 429 or 503, or whose connection was lost, is sent again twice.
pub struct Uremot(ApiClient);

impl Uremot {
    pub fn new(api_key: impl Into<String>) -> Self {
        Self::with_base_url(api_key, Configuration::default().base_path)
    }

    pub fn with_base_url(api_key: impl Into<String>, base_url: impl Into<String>) -> Self {
        Self(ApiClient::new(Arc::new(Configuration {
            base_path: base_url.into(),
            bearer_access_token: Some(api_key.into()),
            client: ClientBuilder::new(reqwest::Client::new()).with(Retry).build(),
            ..Default::default()
        })))
    }

    pub fn agents(&self) -> &dyn agents_api::AgentsApi { self.0.agents_api() }
    pub fn apps(&self) -> &dyn apps_api::AppsApi { self.0.apps_api() }
    pub fn computes(&self) -> &dyn computes_api::ComputesApi { self.0.computes_api() }
    pub fn connections(&self) -> &dyn connections_api::ConnectionsApi { self.0.connections_api() }
    pub fn desks(&self) -> &dyn desks_api::DesksApi { self.0.desks_api() }
    pub fn instances(&self) -> &dyn instances_api::InstancesApi { self.0.instances_api() }
    pub fn me(&self) -> &dyn me_api::MeApi { self.0.me_api() }
    pub fn messages(&self) -> &dyn messages_api::MessagesApi { self.0.messages_api() }
    pub fn models(&self) -> &dyn models_api::ModelsApi { self.0.models_api() }
    pub fn regions(&self) -> &dyn regions_api::RegionsApi { self.0.regions_api() }
}

struct Retry;

#[async_trait::async_trait]
impl Middleware for Retry {
    async fn handle(&self, mut request: Request, extensions: &mut http::Extensions, next: Next<'_>) -> reqwest_middleware::Result<Response> {
        request.timeout_mut().get_or_insert(Duration::from_secs(60));
        // An act that got no answer may have happened, so it is not sent again.
        let act = request.url().path().ends_with("/act");
        for attempt in 0.. {
            let mut wait = Duration::from_millis(500 << attempt);
            let again = request.try_clone().filter(|_| attempt < 2);
            match (next.clone().run(request, extensions).await, again) {
                (Ok(response), Some(again)) if matches!(response.status().as_u16(), 429 | 503) => {
                    let after = response.headers().get(RETRY_AFTER).and_then(|value| value.to_str().ok()?.parse().ok());
                    wait = after.map_or(wait, Duration::from_secs);
                    if wait > Duration::from_secs(60) {
                        return Ok(response);
                    }
                    request = again;
                }
                (Err(reqwest_middleware::Error::Reqwest(_)), Some(again)) if !act => request = again,
                (result, _) => return result,
            }
            tokio::time::sleep(wait).await;
        }
        unreachable!()
    }
}
