# uremot.AgentsApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get**](AgentsApi.md#get) | **GET** /v1/agents/{agent_id} | Read an agent
[**hire**](AgentsApi.md#hire) | **POST** /v1/agents | Hire an agent
[**list**](AgentsApi.md#list) | **GET** /v1/agents | List agents
[**retire**](AgentsApi.md#retire) | **POST** /v1/agents/{agent_id}/retire | Retire an agent
[**update**](AgentsApi.md#update) | **PATCH** /v1/agents/{agent_id} | Change an agent


# **get**
> Agent get(agent_id)

Read an agent

Reads one agent: what it is doing, its instructions and its desk.

Needs `agents:read`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.agent import Agent

uremot = Uremot()  # reads UREMOT_API_KEY
agent_id = 'agent_id_example'  # str: The agent's id.
response = uremot.agents.get(agent_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agent_id** | **str**| The agent&#39;s id. | 

### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The agent. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **hire**
> Agent hire(hire_agent)

Hire an agent

Hires an agent and gives it a desk. The agent is ready to receive messages at once; its desk starts in the background, usually within a minute.

Only four fields are required, and `model` too when the connection has no default one. Without the others it runs on Uremot Cloud, on a UremotOS desk of the smallest size that sleeps when idle.

Send the same `idempotency_key` again if you did not get an answer: you get the agent you already hired, never a second one. If you retired it since, use a new key.

Needs `agents:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.agent import Agent
from uremot.models.hire_agent import HireAgent

uremot = Uremot()  # reads UREMOT_API_KEY
hire_agent = HireAgent.from_dict({"connection":"anthropic-prod","idempotency_key":"support-agent","instructions":"You sort support tickets for Acme.","name":"Ada"})  # HireAgent
response = uremot.agents.hire(hire_agent)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **hire_agent** | [**HireAgent**](HireAgent.md)|  | 

### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | The agent. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list**
> AgentPage list(status=status, cursor=cursor, limit=limit)

List agents

Lists your agents, newest first.

Needs `agents:read`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.agent_page import AgentPage
from uremot.models.agent_status import AgentStatus

uremot = Uremot()  # reads UREMOT_API_KEY
response = uremot.agents.list()
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**AgentStatus**](.md)| Only agents with this status. | [optional] 
 **cursor** | **str**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] 
 **limit** | **int**| How many to return, 1 to 100. | [optional] [default to 50]

### Return type

[**AgentPage**](AgentPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | One page of agents. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **retire**
> Agent retire(agent_id, retire_agent)

Retire an agent

Ends an agent for good and archives its desk with the files on it. This cannot be undone. Agents it hired itself stay, unless you say otherwise.

Retiring an agent that is already retired succeeds. You can still read it for 90 days.

Needs `agents:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.agent import Agent
from uremot.models.retire_agent import RetireAgent

uremot = Uremot()  # reads UREMOT_API_KEY
agent_id = 'agent_id_example'  # str: The agent's id.
retire_agent = RetireAgent.from_dict({"subagents":"keep"})  # RetireAgent
response = uremot.agents.retire(agent_id, retire_agent)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agent_id** | **str**| The agent&#39;s id. | 
 **retire_agent** | [**RetireAgent**](RetireAgent.md)|  | 

### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The retired agent. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update**
> Agent update(agent_id, update_agent)

Change an agent

Changes an agent. Only the fields you send change. They take effect the next time its desk starts; the name changes at once.

Needs `agents:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.agent import Agent
from uremot.models.update_agent import UpdateAgent

uremot = Uremot()  # reads UREMOT_API_KEY
agent_id = 'agent_id_example'  # str: The agent's id.
update_agent = UpdateAgent.from_dict({"model":"sonnet"})  # UpdateAgent
response = uremot.agents.update(agent_id, update_agent)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agent_id** | **str**| The agent&#39;s id. | 
 **update_agent** | [**UpdateAgent**](UpdateAgent.md)|  | 

### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The agent after the change. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

