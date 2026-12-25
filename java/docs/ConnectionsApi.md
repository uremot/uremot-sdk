# ConnectionsApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**list**](ConnectionsApi.md#list) | **GET** /v1/connections | List connections |


<a id="list"></a>
# **list**
> ConnectionPage list(cursor, limit)

List connections

Lists the connections and variables your agents reach, by name. A value is never shown.  Any key may call this.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String cursor = "cursor_example"; // String | Where to continue: `next_cursor` of the page before. Leave it out for the first page.
    Integer limit = 50; // Integer | How many to return, 1 to 100.
    try {
      ConnectionPage result = uremot.connections().list(cursor, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ConnectionsApi#list");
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
| **cursor** | **String**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] |
| **limit** | **Integer**| How many to return, 1 to 100. | [optional] [default to 50] |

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

