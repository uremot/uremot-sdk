# Uremot.Api.AgentsApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**Get**](AgentsApi.md#get) | **GET** /v1/agents/{agent_id} | Read an agent |
| [**Hire**](AgentsApi.md#hire) | **POST** /v1/agents | Hire an agent |
| [**List**](AgentsApi.md#list) | **GET** /v1/agents | List agents |
| [**Retire**](AgentsApi.md#retire) | **POST** /v1/agents/{agent_id}/retire | Retire an agent |
| [**Update**](AgentsApi.md#update) | **PATCH** /v1/agents/{agent_id} | Change an agent |

<a id="get"></a>
# **Get**
> Agent Get (string agentId)

Read an agent

Reads one agent: what it is doing, its instructions and its desk.  Needs `agents:read`.

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using System.Net.Http;
using Uremot;
using Uremot.Client;
using Uremot.Model;

namespace Example
{
    public class GetExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var agentId = "agentId_example";  // string | The agent's id.

            try
            {
                // Read an agent
                Agent result = uremot.Agents.Get(agentId);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling AgentsApi.Get: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the GetWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Read an agent
    ApiResponse<Agent> response = uremot.Agents.GetWithHttpInfo(agentId);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling AgentsApi.GetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **agentId** | **string** | The agent&#39;s id. |  |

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
| **200** | The agent. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="hire"></a>
# **Hire**
> Agent Hire (HireAgent hireAgent)

Hire an agent

Hires an agent and gives it a desk. The agent is ready to receive messages at once; its desk starts in the background, usually within a minute.  Only four fields are required, and `model` too when the connection has no default one. Without the others it runs on Uremot Cloud, on a UremotOS desk of the smallest size that sleeps when idle.  Send the same `idempotency_key` again if you did not get an answer: you get the agent you already hired, never a second one. If you retired it since, use a new key.  Needs `agents:write`.

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using System.Net.Http;
using Uremot;
using Uremot.Client;
using Uremot.Model;

namespace Example
{
    public class HireExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var hireAgent = new HireAgent(); // HireAgent | 

            try
            {
                // Hire an agent
                Agent result = uremot.Agents.Hire(hireAgent);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling AgentsApi.Hire: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the HireWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Hire an agent
    ApiResponse<Agent> response = uremot.Agents.HireWithHttpInfo(hireAgent);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling AgentsApi.HireWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **hireAgent** | [**HireAgent**](HireAgent.md) |  |  |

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
| **201** | The agent. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="list"></a>
# **List**
> AgentPage List (AgentStatus? status = null, string? cursor = null, int? limit = null)

List agents

Lists your agents, newest first.  Needs `agents:read`.

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using System.Net.Http;
using Uremot;
using Uremot.Client;
using Uremot.Model;

namespace Example
{
    public class ListExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var status = new AgentStatus?(); // AgentStatus? | Only agents with this status. (optional) 
            var cursor = "cursor_example";  // string? | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional) 
            var limit = 50;  // int? | How many to return, 1 to 100. (optional)  (default to 50)

            try
            {
                // List agents
                AgentPage result = uremot.Agents.List(status, cursor, limit);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling AgentsApi.List: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ListWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // List agents
    ApiResponse<AgentPage> response = uremot.Agents.ListWithHttpInfo(status, cursor, limit);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling AgentsApi.ListWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **status** | [**AgentStatus?**](AgentStatus?.md) | Only agents with this status. | [optional]  |
| **cursor** | **string?** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional]  |
| **limit** | **int?** | How many to return, 1 to 100. | [optional] [default to 50] |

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
| **200** | One page of agents. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="retire"></a>
# **Retire**
> Agent Retire (string agentId, RetireAgent? retireAgent = null)

Retire an agent

Ends an agent for good and archives its desk with the files on it. This cannot be undone. Agents it hired itself stay, unless you say otherwise.  Retiring an agent that is already retired succeeds. You can still read it for 90 days.  Needs `agents:write`.

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using System.Net.Http;
using Uremot;
using Uremot.Client;
using Uremot.Model;

namespace Example
{
    public class RetireExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var agentId = "agentId_example";  // string | The agent's id.
            var retireAgent = new RetireAgent?(); // RetireAgent? |  (optional) 

            try
            {
                // Retire an agent
                Agent result = uremot.Agents.Retire(agentId, retireAgent);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling AgentsApi.Retire: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the RetireWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Retire an agent
    ApiResponse<Agent> response = uremot.Agents.RetireWithHttpInfo(agentId, retireAgent);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling AgentsApi.RetireWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **agentId** | **string** | The agent&#39;s id. |  |
| **retireAgent** | [**RetireAgent?**](RetireAgent?.md) |  | [optional]  |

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
| **200** | The retired agent. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="update"></a>
# **Update**
> Agent Update (string agentId, UpdateAgent updateAgent)

Change an agent

Changes an agent. Only the fields you send change. They take effect the next time its desk starts; the name changes at once.  Needs `agents:write`.

### Example
```csharp
using System.Collections.Generic;
using System.Diagnostics;
using System.Net.Http;
using Uremot;
using Uremot.Client;
using Uremot.Model;

namespace Example
{
    public class UpdateExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var agentId = "agentId_example";  // string | The agent's id.
            var updateAgent = new UpdateAgent(); // UpdateAgent | 

            try
            {
                // Change an agent
                Agent result = uremot.Agents.Update(agentId, updateAgent);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling AgentsApi.Update: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the UpdateWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Change an agent
    ApiResponse<Agent> response = uremot.Agents.UpdateWithHttpInfo(agentId, updateAgent);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling AgentsApi.UpdateWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **agentId** | **string** | The agent&#39;s id. |  |
| **updateAgent** | [**UpdateAgent**](UpdateAgent.md) |  |  |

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
| **200** | The agent after the change. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

