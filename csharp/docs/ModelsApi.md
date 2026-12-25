# Uremot.Api.ModelsApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**List**](ModelsApi.md#list) | **GET** /v1/models | List models |

<a id="list"></a>
# **List**
> ModelPage List (string connection, string? harness = null, string? cursor = null, int? limit = null)

List models

Lists the models an agent can run with a connection, and the values of `effort` each one takes. The connection decides the harness, as in a hire, so the first model always fits a hire with it.  The list helps you choose and doesn't limit a hire: a new model can be out before the list has it. In a real product, hire with an exact model id, so cost and quality don't change when a default or a moving name does. The models of `opencode` come from models.dev and may be up to 15 minutes old.  Any key may call this.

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
            var connection = "connection_example";  // string | The name of a model's connection, from `connections.list`.
            var harness = "harness_example";  // string? | Only for a connection that runs on two harnesses: an Anthropic or an OpenAI API key runs on `opencode` too. Default: the harness a hire with it runs. (optional) 
            var cursor = "cursor_example";  // string? | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional) 
            var limit = 50;  // int? | How many to return, 1 to 100. (optional)  (default to 50)

            try
            {
                // List models
                ModelPage result = uremot.Models.List(connection, harness, cursor, limit);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling ModelsApi.List: " + e.Message);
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
    // List models
    ApiResponse<ModelPage> response = uremot.Models.ListWithHttpInfo(connection, harness, cursor, limit);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling ModelsApi.ListWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **connection** | **string** | The name of a model&#39;s connection, from &#x60;connections.list&#x60;. |  |
| **harness** | **string?** | Only for a connection that runs on two harnesses: an Anthropic or an OpenAI API key runs on &#x60;opencode&#x60; too. Default: the harness a hire with it runs. | [optional]  |
| **cursor** | **string?** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional]  |
| **limit** | **int?** | How many to return, 1 to 100. | [optional] [default to 50] |

### Return type

[**ModelPage**](ModelPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of models. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

