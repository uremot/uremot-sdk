# ComputesApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**list**](ComputesApi.md#list) | **GET** /v1/computes | List your machines |


<a id="list"></a>
# **list**
> ComputePage list(cursor, limit)

List your machines

Lists the machines of your own that you may run on: those shared with the workspace.  Any key may call this.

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
      ComputePage result = uremot.computes().list(cursor, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ComputesApi#list");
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

[**ComputePage**](ComputePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of machines. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

