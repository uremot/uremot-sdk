# Uremot.Api.DesksApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**Act**](DesksApi.md#act) | **POST** /v1/desks/{instance_id}/act | Use the mouse and keyboard |
| [**ReadClipboard**](DesksApi.md#readclipboard) | **POST** /v1/desks/{instance_id}/read-clipboard | Read the clipboard |
| [**Screenshot**](DesksApi.md#screenshot) | **POST** /v1/desks/{instance_id}/screenshot | Take a screenshot |

<a id="act"></a>
# **Act**
> ActResults Act (string instanceId, Act act)

Use the mouse and keyboard

Uses the mouse, keyboard and clipboard of a desk: up to 16 actions, in order.  Coordinates are pixels in a screenshot you took. Send its size as `screen`. If an action fails, the ones after it are not done, and `results` says how far it got. If the desk does not reply in time, you get `outcome_unknown`: take a screenshot before you try again, since the actions may have been done. If the shape of the screen changed, you get `screen_changed`: take a new screenshot.  Needs `desks:write`.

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
    public class ActExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var instanceId = "instanceId_example";  // string | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
            var act = new Act(); // Act | 

            try
            {
                // Use the mouse and keyboard
                ActResults result = uremot.Desks.Act(instanceId, act);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DesksApi.Act: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ActWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Use the mouse and keyboard
    ApiResponse<ActResults> response = uremot.Desks.ActWithHttpInfo(instanceId, act);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DesksApi.ActWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **instanceId** | **string** | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. |  |
| **act** | [**Act**](Act.md) |  |  |

### Return type

[**ActResults**](ActResults.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What became of each action. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="readclipboard"></a>
# **ReadClipboard**
> Clipboard ReadClipboard (string instanceId)

Read the clipboard

Reads the text on the clipboard of a desk. It can hold anything copied there, passwords included, so it needs write access.  Needs `desks:write`.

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
    public class ReadClipboardExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var instanceId = "instanceId_example";  // string | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.

            try
            {
                // Read the clipboard
                Clipboard result = uremot.Desks.ReadClipboard(instanceId);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DesksApi.ReadClipboard: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ReadClipboardWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Read the clipboard
    ApiResponse<Clipboard> response = uremot.Desks.ReadClipboardWithHttpInfo(instanceId);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DesksApi.ReadClipboardWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **instanceId** | **string** | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. |  |

### Return type

[**Clipboard**](Clipboard.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The text. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

<a id="screenshot"></a>
# **Screenshot**
> Screenshot Screenshot (string instanceId, TakeScreenshot? takeScreenshot = null)

Take a screenshot

Takes a picture of a desk as it is now. The desk must be running.  A large screen can be too much for `png`. You then get `frame_too_large`: ask for `jpeg`.  Needs `desks:read`.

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
    public class ScreenshotExample
    {
        public static void Main()
        {
            var uremot = new UremotClient(); // reads UREMOT_API_KEY
            var instanceId = "instanceId_example";  // string | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
            var takeScreenshot = new TakeScreenshot?(); // TakeScreenshot? |  (optional) 

            try
            {
                // Take a screenshot
                Screenshot result = uremot.Desks.Screenshot(instanceId, takeScreenshot);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling DesksApi.Screenshot: " + e.Message);
                Debug.Print("Status Code: " + e.ErrorCode);
                Debug.Print(e.StackTrace);
            }
        }
    }
}
```

#### Using the ScreenshotWithHttpInfo variant
This returns an ApiResponse object which contains the response data, status code and headers.

```csharp
try
{
    // Take a screenshot
    ApiResponse<Screenshot> response = uremot.Desks.ScreenshotWithHttpInfo(instanceId, takeScreenshot);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling DesksApi.ScreenshotWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **instanceId** | **string** | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. |  |
| **takeScreenshot** | [**TakeScreenshot?**](TakeScreenshot?.md) |  | [optional]  |

### Return type

[**Screenshot**](Screenshot.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The picture. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

