# \AgentsApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get**](AgentsApi.md#get) | **GET** /v1/agents/{agent_id} | Read an agent
[**hire**](AgentsApi.md#hire) | **POST** /v1/agents | Hire an agent
[**list**](AgentsApi.md#list) | **GET** /v1/agents | List agents
[**retire**](AgentsApi.md#retire) | **POST** /v1/agents/{agent_id}/retire | Retire an agent
[**update**](AgentsApi.md#update) | **PATCH** /v1/agents/{agent_id} | Change an agent



## get

> models::Agent get(agent_id)
Read an agent

Reads one agent: what it is doing, its instructions and its desk.  Needs `agents:read`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**agent_id** | **String** | The agent's id. | [required] |

### Return type

[**models::Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## hire

> models::Agent hire(hire_agent)
Hire an agent

Hires an agent and gives it a desk. The agent is ready to receive messages at once; its desk starts in the background, usually within a minute.  Only four fields are required, and `model` too when the connection has no default one. Without the others it runs on Uremot Cloud, on a UremotOS desk of the smallest size that sleeps when idle.  Send the same `idempotency_key` again if you did not get an answer: you get the agent you already hired, never a second one. If you retired it since, use a new key.  Needs `agents:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**hire_agent** | [**HireAgent**](HireAgent.md) |  | [required] |

### Return type

[**models::Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list

> models::AgentPage list(status, cursor, limit)
List agents

Lists your agents, newest first.  Needs `agents:read`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**status** | Option<[**AgentStatus**](AgentStatus.md)> | Only agents with this status. |  |
**cursor** | Option<**String**> | Where to continue: `next_cursor` of the page before. Leave it out for the first page. |  |
**limit** | Option<**i32**> | How many to return, 1 to 100. |  |[default to 50]

### Return type

[**models::AgentPage**](AgentPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## retire

> models::Agent retire(agent_id, retire_agent)
Retire an agent

Ends an agent for good and archives its desk with the files on it. This cannot be undone. Agents it hired itself stay, unless you say otherwise.  Retiring an agent that is already retired succeeds. You can still read it for 90 days.  Needs `agents:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**agent_id** | **String** | The agent's id. | [required] |
**retire_agent** | [**RetireAgent**](RetireAgent.md) |  | [required] |

### Return type

[**models::Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## update

> models::Agent update(agent_id, update_agent)
Change an agent

Changes an agent. Only the fields you send change. They take effect the next time its desk starts; the name changes at once.  Needs `agents:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**agent_id** | **String** | The agent's id. | [required] |
**update_agent** | [**UpdateAgent**](UpdateAgent.md) |  | [required] |

### Return type

[**models::Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

