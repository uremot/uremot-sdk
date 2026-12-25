# ModelsApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**list**](ModelsApi.md#list) | **GET** /v1/models | List models |


<a id="list"></a>
# **list**
> ModelPage list(connection, harness, cursor, limit)

List models

Lists the models an agent can run with a connection, and the values of &#x60;effort&#x60; each one takes. The connection decides the harness, as in a hire, so the first model always fits a hire with it.  The list helps you choose and doesn&#39;t limit a hire: a new model can be out before the list has it. In a real product, hire with an exact model id, so cost and quality don&#39;t change when a default or a moving name does. The models of &#x60;opencode&#x60; come from models.dev and may be up to 15 minutes old.  Any key may call this.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String connection = "connection_example"; // String | The name of a model's connection, from `connections.list`.
    String harness = "harness_example"; // String | Only for a connection that runs on two harnesses: an Anthropic or an OpenAI API key runs on `opencode` too. Default: the harness a hire with it runs.
    String cursor = "cursor_example"; // String | Where to continue: `next_cursor` of the page before. Leave it out for the first page.
    Integer limit = 50; // Integer | How many to return, 1 to 100.
    try {
      ModelPage result = uremot.models().list(connection, harness, cursor, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ModelsApi#list");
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
| **connection** | **String**| The name of a model&#39;s connection, from &#x60;connections.list&#x60;. | |
| **harness** | **String**| Only for a connection that runs on two harnesses: an Anthropic or an OpenAI API key runs on &#x60;opencode&#x60; too. Default: the harness a hire with it runs. | [optional] |
| **cursor** | **String**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] |
| **limit** | **Integer**| How many to return, 1 to 100. | [optional] [default to 50] |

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

