# AgentsApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**list**](AgentsApi.md#list) | **GET** /v1/agents | List agents |
| [**get**](AgentsApi.md#get) | **GET** /v1/agents/{agent_id} | Read an agent |
| [**hire**](AgentsApi.md#hire) | **POST** /v1/agents | Hire an agent |
| [**retire**](AgentsApi.md#retire) | **POST** /v1/agents/{agent_id}/retire | Retire an agent |
| [**update**](AgentsApi.md#update) | **PATCH** /v1/agents/{agent_id} | Change an agent |


<a id="list"></a>
# **list**
> AgentPage list(status, cursor, limit)

List agents

Lists your agents, newest first.  Needs &#x60;agents:read&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    AgentStatus status = AgentStatus.fromValue("active"); // AgentStatus | Only agents with this status.
    String cursor = "cursor_example"; // String | Where to continue: `next_cursor` of the page before. Leave it out for the first page.
    Integer limit = 50; // Integer | How many to return, 1 to 100.
    try {
      AgentPage result = uremot.agents().list(status, cursor, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#list");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **status** | [**AgentStatus**](.md)| Only agents with this status. | [optional] [enum: active, retired] |
| **cursor** | **String**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] |
| **limit** | **Integer**| How many to return, 1 to 100. | [optional] [default to 50] |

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

<a id="get"></a>
# **get**
> Agent get(agentId)

Read an agent

Reads one agent: what it is doing, its instructions and its desk.  Needs &#x60;agents:read&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String agentId = "agentId_example"; // String | The agent's id.
    try {
      Agent result = uremot.agents().get(agentId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#get");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **agentId** | **String**| The agent&#39;s id. | |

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

<a id="hire"></a>
# **hire**
> Agent hire(hireAgent)

Hire an agent

Hires an agent and gives it a desk. The agent is ready to receive messages at once; its desk starts in the background, usually within a minute.  Only four fields are required, and &#x60;model&#x60; too when the connection has no default one. Without the others it runs on Uremot Cloud, on a UremotOS desk of the smallest size that sleeps when idle.  Send the same &#x60;idempotency_key&#x60; again if you did not get an answer: you get the agent you already hired, never a second one. If you retired it since, use a new key.  Needs &#x60;agents:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    HireAgent hireAgent = new HireAgent(); // HireAgent | 
    try {
      Agent result = uremot.agents().hire(hireAgent);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#hire");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **hireAgent** | [**HireAgent**](HireAgent.md)|  | |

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

<a id="retire"></a>
# **retire**
> Agent retire(agentId, retireAgent)

Retire an agent

Ends an agent for good and archives its desk with the files on it. This cannot be undone. Agents it hired itself stay, unless you say otherwise.  Retiring an agent that is already retired succeeds. You can still read it for 90 days.  Needs &#x60;agents:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String agentId = "agentId_example"; // String | The agent's id.
    RetireAgent retireAgent = new RetireAgent(); // RetireAgent | 
    try {
      Agent result = uremot.agents().retire(agentId, retireAgent);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#retire");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **agentId** | **String**| The agent&#39;s id. | |
| **retireAgent** | [**RetireAgent**](RetireAgent.md)|  | [optional] |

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

<a id="update"></a>
# **update**
> Agent update(agentId, updateAgent)

Change an agent

Changes an agent. Only the fields you send change. They take effect the next time its desk starts; the name changes at once.  Needs &#x60;agents:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String agentId = "agentId_example"; // String | The agent's id.
    UpdateAgent updateAgent = new UpdateAgent(); // UpdateAgent | 
    try {
      Agent result = uremot.agents().update(agentId, updateAgent);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AgentsApi#update");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **agentId** | **String**| The agent&#39;s id. | |
| **updateAgent** | [**UpdateAgent**](UpdateAgent.md)|  | |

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

