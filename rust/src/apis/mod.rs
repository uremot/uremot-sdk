use std::error;
use std::fmt;

#[derive(Debug, Clone)]
pub struct ResponseContent<T> {
    pub status: reqwest::StatusCode,
    pub content: String,
    pub entity: Option<T>,
}

#[derive(Debug)]
pub enum Error<T> {
    Reqwest(reqwest::Error),
    ReqwestMiddleware(reqwest_middleware::Error),
    Serde(serde_json::Error),
    Io(std::io::Error),
    ResponseError(ResponseContent<T>),
}

impl <T> fmt::Display for Error<T> {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let (module, e) = match self {
            Error::Reqwest(e) => ("reqwest", e.to_string()),
            Error::ReqwestMiddleware(e) => ("reqwest-middleware", e.to_string()),
            Error::Serde(e) => ("serde", e.to_string()),
            Error::Io(e) => ("IO", e.to_string()),
            Error::ResponseError(e) => ("response", format!("{} {}", e.status, e.content)),
        };
        write!(f, "error in {}: {}", module, e)
    }
}

impl <T: fmt::Debug> error::Error for Error<T> {
    fn source(&self) -> Option<&(dyn error::Error + 'static)> {
        Some(match self {
            Error::Reqwest(e) => e,
            Error::ReqwestMiddleware(e) => e,
            Error::Serde(e) => e,
            Error::Io(e) => e,
            Error::ResponseError(_) => return None,
        })
    }
}

impl <T> From<reqwest::Error> for Error<T> {
    fn from(e: reqwest::Error) -> Self {
        Error::Reqwest(e)
    }
}

impl<T> From<reqwest_middleware::Error> for Error<T> {
    fn from(e: reqwest_middleware::Error) -> Self {
        Error::ReqwestMiddleware(e)
    }
}

impl <T> From<serde_json::Error> for Error<T> {
    fn from(e: serde_json::Error) -> Self {
        Error::Serde(e)
    }
}

impl <T> From<std::io::Error> for Error<T> {
    fn from(e: std::io::Error) -> Self {
        Error::Io(e)
    }
}

/// Encode everything in path param, except unreserved characters.
/// RFC3986 refers (src: https://www.rfc-editor.org/info/rfc3986/#section-2.3).
const PATH_ENCODING_SET: &percent_encoding::AsciiSet = &percent_encoding::NON_ALPHANUMERIC
    .remove(b'-').remove(b'.').remove(b'_').remove(b'~');

pub fn urlencode<T: AsRef<str>>(s: T) -> String {
    percent_encoding::utf8_percent_encode(s.as_ref(), PATH_ENCODING_SET).to_string()
}

pub fn parse_deep_object(prefix: &str, value: &serde_json::Value) -> Vec<(String, String)> {
    if let serde_json::Value::Object(object) = value {
        let mut params = vec![];

        for (key, value) in object {
            match value {
                serde_json::Value::Object(_) => params.append(&mut parse_deep_object(
                    &format!("{}[{}]", prefix, key),
                    value,
                )),
                serde_json::Value::Array(array) => {
                    for (i, value) in array.iter().enumerate() {
                        params.append(&mut parse_deep_object(
                            &format!("{}[{}][{}]", prefix, key, i),
                            value,
                        ));
                    }
                },
                serde_json::Value::String(s) => params.push((format!("{}[{}]", prefix, key), s.clone())),
                _ => params.push((format!("{}[{}]", prefix, key), value.to_string())),
            }
        }

        return params;
    }

    unimplemented!("Only objects are supported with style=deepObject")
}

/// Internal use only
/// A content type supported by this client.
#[allow(dead_code)]
enum ContentType {
    Json,
    Text,
    Unsupported(String)
}

impl From<&str> for ContentType {
    fn from(content_type: &str) -> Self {
        if content_type.starts_with("application") && content_type.contains("json") {
            return Self::Json;
        } else if content_type.starts_with("text/plain") {
            return Self::Text;
        } else {
            return Self::Unsupported(content_type.to_string());
        }
    }
}

pub mod agents_api;
pub mod apps_api;
pub mod computes_api;
pub mod connections_api;
pub mod desks_api;
pub mod instances_api;
pub mod me_api;
pub mod messages_api;
pub mod models_api;
pub mod regions_api;

pub mod configuration;

use std::sync::Arc;

pub trait Api {
    fn agents_api(&self) -> &dyn agents_api::AgentsApi;
    fn apps_api(&self) -> &dyn apps_api::AppsApi;
    fn computes_api(&self) -> &dyn computes_api::ComputesApi;
    fn connections_api(&self) -> &dyn connections_api::ConnectionsApi;
    fn desks_api(&self) -> &dyn desks_api::DesksApi;
    fn instances_api(&self) -> &dyn instances_api::InstancesApi;
    fn me_api(&self) -> &dyn me_api::MeApi;
    fn messages_api(&self) -> &dyn messages_api::MessagesApi;
    fn models_api(&self) -> &dyn models_api::ModelsApi;
    fn regions_api(&self) -> &dyn regions_api::RegionsApi;
}

pub struct ApiClient {
    agents_api: Box<dyn agents_api::AgentsApi>,
    apps_api: Box<dyn apps_api::AppsApi>,
    computes_api: Box<dyn computes_api::ComputesApi>,
    connections_api: Box<dyn connections_api::ConnectionsApi>,
    desks_api: Box<dyn desks_api::DesksApi>,
    instances_api: Box<dyn instances_api::InstancesApi>,
    me_api: Box<dyn me_api::MeApi>,
    messages_api: Box<dyn messages_api::MessagesApi>,
    models_api: Box<dyn models_api::ModelsApi>,
    regions_api: Box<dyn regions_api::RegionsApi>,
}

impl ApiClient {
    pub fn new(configuration: Arc<configuration::Configuration>) -> Self {
        Self {
            agents_api: Box::new(agents_api::AgentsApiClient::new(configuration.clone())),
            apps_api: Box::new(apps_api::AppsApiClient::new(configuration.clone())),
            computes_api: Box::new(computes_api::ComputesApiClient::new(configuration.clone())),
            connections_api: Box::new(connections_api::ConnectionsApiClient::new(configuration.clone())),
            desks_api: Box::new(desks_api::DesksApiClient::new(configuration.clone())),
            instances_api: Box::new(instances_api::InstancesApiClient::new(configuration.clone())),
            me_api: Box::new(me_api::MeApiClient::new(configuration.clone())),
            messages_api: Box::new(messages_api::MessagesApiClient::new(configuration.clone())),
            models_api: Box::new(models_api::ModelsApiClient::new(configuration.clone())),
            regions_api: Box::new(regions_api::RegionsApiClient::new(configuration.clone())),
        }
    }
}

impl Api for ApiClient {
    fn agents_api(&self) -> &dyn agents_api::AgentsApi {
        self.agents_api.as_ref()
    }
    fn apps_api(&self) -> &dyn apps_api::AppsApi {
        self.apps_api.as_ref()
    }
    fn computes_api(&self) -> &dyn computes_api::ComputesApi {
        self.computes_api.as_ref()
    }
    fn connections_api(&self) -> &dyn connections_api::ConnectionsApi {
        self.connections_api.as_ref()
    }
    fn desks_api(&self) -> &dyn desks_api::DesksApi {
        self.desks_api.as_ref()
    }
    fn instances_api(&self) -> &dyn instances_api::InstancesApi {
        self.instances_api.as_ref()
    }
    fn me_api(&self) -> &dyn me_api::MeApi {
        self.me_api.as_ref()
    }
    fn messages_api(&self) -> &dyn messages_api::MessagesApi {
        self.messages_api.as_ref()
    }
    fn models_api(&self) -> &dyn models_api::ModelsApi {
        self.models_api.as_ref()
    }
    fn regions_api(&self) -> &dyn regions_api::RegionsApi {
        self.regions_api.as_ref()
    }
}


