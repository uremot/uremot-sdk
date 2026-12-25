# Uremot.Api.ConnectionsApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**List**](ConnectionsApi.md#list) | **GET** /v1/connections | List connections |

<a id="list"></a>
# **List**
> ConnectionPage List (string? cursor = null, int? limit = null)

List connections

Lists the connections and variables your agents reach, by name. A value is never shown.  Any key may call this.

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
            var cursor = "cursor_example";  // string? | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional) 
            var limit = 50;  // int? | How many to return, 1 to 100. (optional)  (default to 50)

            try
            {
                // List connections
                ConnectionPage result = uremot.Connections.List(cursor, limit);
                Debug.WriteLine(result);
            }
            catch (ApiException  e)
            {
                Debug.Print("Exception when calling ConnectionsApi.List: " + e.Message);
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
    // List connections
    ApiResponse<ConnectionPage> response = uremot.Connections.ListWithHttpInfo(cursor, limit);
    Debug.Write("Status Code: " + response.StatusCode);
    Debug.Write("Response Headers: " + response.Headers);
    Debug.Write("Response Body: " + response.Data);
}
catch (ApiException e)
{
    Debug.Print("Exception when calling ConnectionsApi.ListWithHttpInfo: " + e.Message);
    Debug.Print("Status Code: " + e.ErrorCode);
    Debug.Print(e.StackTrace);
}
```

### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **cursor** | **string?** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional]  |
| **limit** | **int?** | How many to return, 1 to 100. | [optional] [default to 50] |

### Return type

[**ConnectionPage**](ConnectionPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of connections. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

