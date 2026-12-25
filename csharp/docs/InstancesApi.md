# Uremot.Api.InstancesApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**Archive**](InstancesApi.md#archive) | **POST** /v1/instances/{instance_id}/archive | Archive an Instance |
| [**Get**](InstancesApi.md#get) | **GET** /v1/instances/{instance_id} | Read an Instance |
| [**Launch**](InstancesApi.md#launch) | **POST** /v1/instances | Launch an Instance |
| [**List**](InstancesApi.md#list) | **GET** /v1/instances | List Instances |
| [**Start**](InstancesApi.md#start) | **POST** /v1/instances/{instance_id}/start | Start an Instance |
| [**Stop**](InstancesApi.md#stop) | **POST** /v1/instances/{instance_id}/stop | Stop an Instance |

<a id="archive"></a>
# **Archive**
> Instance Archive (string instanceId)

Archive an Instance

Ends an Instance for good, with its files. This cannot be undone. Archiving an agent's desk also retires the agent, so that needs `agents:write` as well.  Archiving it again succeeds and changes nothing. You can still read it for 90 days.  Needs `instances:write`.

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
    public class ArchiveExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var instanceId = "instanceId_example";  // string | The Instance's id.

            try
            {
                // Archive an Instance
                Instance result = uremot.Instances.Archive(instanceId);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling InstancesApi.Archive: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ArchiveWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Archive an Instance
    ApiResponse<Instance> response = uremot.Instances.ArchiveWithHttpInfo(instanceId);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling InstancesApi.ArchiveWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **instanceId** | **string** | The Instance&#39;s id. |  |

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="get"></a>
# **Get**
> Instance Get (string instanceId)

Read an Instance

Reads one Instance: whether it runs, where, and what is wrong if it does not.  Needs `instances:read`.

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
            var instanceId = "instanceId_example";  // string | The Instance's id.

            try
            {
                // Read an Instance
                Instance result = uremot.Instances.Get(instanceId);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling InstancesApi.Get: " + e.Message);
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
    // Read an Instance
    ApiResponse<Instance> response = uremot.Instances.GetWithHttpInfo(instanceId);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling InstancesApi.GetWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **instanceId** | **string** | The Instance&#39;s id. |  |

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="launch"></a>
# **Launch**
> Instance Launch (LaunchInstance launchInstance)

Launch an Instance

Launches an App as an Instance without an agent: a database, a service or an empty desk. To get an agent with a desk, use `agents.hire`.  Without `compute_id` it runs on Uremot Cloud, which runs desks only. A service needs `compute_id`, one of your shared machines.  Send the same `idempotency_key` again if you did not get a response: you get the Instance you already launched, never a second one.  Needs `instances:write`.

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
    public class LaunchExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var launchInstance = new LaunchInstance(); // LaunchInstance | 

            try
            {
                // Launch an Instance
                Instance result = uremot.Instances.Launch(launchInstance);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling InstancesApi.Launch: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the LaunchWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Launch an Instance
    ApiResponse<Instance> response = uremot.Instances.LaunchWithHttpInfo(launchInstance);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling InstancesApi.LaunchWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **launchInstance** | [**LaunchInstance**](LaunchInstance.md) |  |  |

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="list"></a>
# **List**
> InstancePage List (InstanceKind? kind = null, InstanceStatus? status = null, string? cursor = null, int? limit = null)

List Instances

Lists your Instances, newest first, your agents' desks included. A computer someone shares with you is not an Instance here.  Needs `instances:read`.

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
            var kind = new InstanceKind?(); // InstanceKind? | Only desks, or only services. (optional) 
            var status = new InstanceStatus?(); // InstanceStatus? | Only Instances with this status. (optional) 
            var cursor = "cursor_example";  // string? | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional) 
            var limit = 50;  // int? | How many to return, 1 to 100. (optional)  (default to 50)

            try
            {
                // List Instances
                InstancePage result = uremot.Instances.List(kind, status, cursor, limit);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling InstancesApi.List: " + e.Message);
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
    // List Instances
    ApiResponse<InstancePage> response = uremot.Instances.ListWithHttpInfo(kind, status, cursor, limit);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling InstancesApi.ListWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **kind** | [**InstanceKind?**](InstanceKind?.md) | Only desks, or only services. | [optional]  |
| **status** | [**InstanceStatus?**](InstanceStatus?.md) | Only Instances with this status. | [optional]  |
| **cursor** | **string?** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional]  |
| **limit** | **int?** | How many to return, 1 to 100. | [optional] [default to 50] |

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="start"></a>
# **Start**
> Instance Start (string instanceId)

Start an Instance

Starts a stopped or sleeping Instance and returns at once. Read `state` to see when it runs. You rarely need this for an agent: a message wakes a sleeping desk by itself.  Needs `instances:write`.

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
    public class StartExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var instanceId = "instanceId_example";  // string | The Instance's id.

            try
            {
                // Start an Instance
                Instance result = uremot.Instances.Start(instanceId);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling InstancesApi.Start: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the StartWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Start an Instance
    ApiResponse<Instance> response = uremot.Instances.StartWithHttpInfo(instanceId);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling InstancesApi.StartWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **instanceId** | **string** | The Instance&#39;s id. |  |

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="stop"></a>
# **Stop**
> Instance Stop (string instanceId)

Stop an Instance

Stops an Instance and keeps its files. What runs in it ends. A stopped desk stays stopped until something starts it.  Needs `instances:write`.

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
    public class StopExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var instanceId = "instanceId_example";  // string | The Instance's id.

            try
            {
                // Stop an Instance
                Instance result = uremot.Instances.Stop(instanceId);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling InstancesApi.Stop: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the StopWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Stop an Instance
    ApiResponse<Instance> response = uremot.Instances.StopWithHttpInfo(instanceId);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling InstancesApi.StopWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **instanceId** | **string** | The Instance&#39;s id. |  |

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

