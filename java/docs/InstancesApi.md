# InstancesApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**archive**](InstancesApi.md#archive) | **POST** /v1/instances/{instance_id}/archive | Archive an Instance |
| [**list**](InstancesApi.md#list) | **GET** /v1/instances | List Instances |
| [**get**](InstancesApi.md#get) | **GET** /v1/instances/{instance_id} | Read an Instance |
| [**launch**](InstancesApi.md#launch) | **POST** /v1/instances | Launch an Instance |
| [**start**](InstancesApi.md#start) | **POST** /v1/instances/{instance_id}/start | Start an Instance |
| [**stop**](InstancesApi.md#stop) | **POST** /v1/instances/{instance_id}/stop | Stop an Instance |


<a id="archive"></a>
# **archive**
> Instance archive(instanceId)

Archive an Instance

Ends an Instance for good, with its files. This cannot be undone. Archiving an agent&#39;s desk also retires the agent, so that needs &#x60;agents:write&#x60; as well.  Archiving it again succeeds and changes nothing. You can still read it for 90 days.  Needs &#x60;instances:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String instanceId = "instanceId_example"; // String | The Instance's id.
    try {
      Instance result = uremot.instances().archive(instanceId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling InstancesApi#archive");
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
| **instanceId** | **String**| The Instance&#39;s id. | |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The archived Instance. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

<a id="list"></a>
# **list**
> InstancePage list(kind, status, cursor, limit)

List Instances

Lists your Instances, newest first, your agents&#39; desks included. A computer someone shares with you is not an Instance here.  Needs &#x60;instances:read&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    InstanceKind kind = InstanceKind.fromValue("desk"); // InstanceKind | Only desks, or only services.
    InstanceStatus status = InstanceStatus.fromValue("active"); // InstanceStatus | Only Instances with this status.
    String cursor = "cursor_example"; // String | Where to continue: `next_cursor` of the page before. Leave it out for the first page.
    Integer limit = 50; // Integer | How many to return, 1 to 100.
    try {
      InstancePage result = uremot.instances().list(kind, status, cursor, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling InstancesApi#list");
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
| **kind** | [**InstanceKind**](.md)| Only desks, or only services. | [optional] [enum: desk, service] |
| **status** | [**InstanceStatus**](.md)| Only Instances with this status. | [optional] [enum: active, archived] |
| **cursor** | **String**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] |
| **limit** | **Integer**| How many to return, 1 to 100. | [optional] [default to 50] |

### Return type

[**InstancePage**](InstancePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of Instances. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

<a id="get"></a>
# **get**
> Instance get(instanceId)

Read an Instance

Reads one Instance: whether it runs, where, and what is wrong if it does not.  Needs &#x60;instances:read&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String instanceId = "instanceId_example"; // String | The Instance's id.
    try {
      Instance result = uremot.instances().get(instanceId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling InstancesApi#get");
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
| **instanceId** | **String**| The Instance&#39;s id. | |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The Instance. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

<a id="launch"></a>
# **launch**
> Instance launch(launchInstance)

Launch an Instance

Launches an App as an Instance without an agent: a database, a service or an empty desk. To get an agent with a desk, use &#x60;agents.hire&#x60;.  Without &#x60;compute_id&#x60; it runs on Uremot Cloud, which runs desks only. A service needs &#x60;compute_id&#x60;, one of your shared machines.  Send the same &#x60;idempotency_key&#x60; again if you did not get a response: you get the Instance you already launched, never a second one.  Needs &#x60;instances:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    LaunchInstance launchInstance = new LaunchInstance(); // LaunchInstance | 
    try {
      Instance result = uremot.instances().launch(launchInstance);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling InstancesApi#launch");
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
| **launchInstance** | [**LaunchInstance**](LaunchInstance.md)|  | |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | The Instance, starting in the background. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

<a id="start"></a>
# **start**
> Instance start(instanceId)

Start an Instance

Starts a stopped or sleeping Instance and returns at once. Read &#x60;state&#x60; to see when it runs. You rarely need this for an agent: a message wakes a sleeping desk by itself.  Needs &#x60;instances:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String instanceId = "instanceId_example"; // String | The Instance's id.
    try {
      Instance result = uremot.instances().start(instanceId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling InstancesApi#start");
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
| **instanceId** | **String**| The Instance&#39;s id. | |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The Instance, starting. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

<a id="stop"></a>
# **stop**
> Instance stop(instanceId)

Stop an Instance

Stops an Instance and keeps its files. What runs in it ends. A stopped desk stays stopped until something starts it.  Needs &#x60;instances:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String instanceId = "instanceId_example"; // String | The Instance's id.
    try {
      Instance result = uremot.instances().stop(instanceId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling InstancesApi#stop");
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
| **instanceId** | **String**| The Instance&#39;s id. | |

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The Instance, stopping. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

