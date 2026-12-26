# DesksApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**act**](DesksApi.md#act) | **POST** /v1/desks/{instance_id}/act | Use the mouse and keyboard |
| [**readClipboard**](DesksApi.md#readClipboard) | **POST** /v1/desks/{instance_id}/read-clipboard | Read the clipboard |
| [**screenshot**](DesksApi.md#screenshot) | **POST** /v1/desks/{instance_id}/screenshot | Take a screenshot |


<a id="act"></a>
# **act**
> ActResults act(instanceId, act)

Use the mouse and keyboard

Uses the mouse, keyboard and clipboard of a desk: up to 16 actions, in order.  Coordinates are pixels in a screenshot you took. Send its size as &#x60;screen&#x60;. If an action fails, the ones after it are not done, and &#x60;results&#x60; says how far it got. If the desk does not reply in time, you get &#x60;outcome_unknown&#x60;: take a screenshot before you try again, since the actions may have been done. If the shape of the screen changed, you get &#x60;screen_changed&#x60;: take a new screenshot.  Needs &#x60;desks:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String instanceId = "instanceId_example"; // String | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
    Act act = new Act(); // Act | 
    try {
      ActResults result = uremot.desks().act(instanceId, act);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DesksApi#act");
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
| **instanceId** | **String**| The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | |
| **act** | [**Act**](Act.md)|  | |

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

<a id="readClipboard"></a>
# **readClipboard**
> Clipboard readClipboard(instanceId)

Read the clipboard

Reads the text on the clipboard of a desk. It can hold anything copied there, passwords included, so it needs write access.  Needs &#x60;desks:write&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String instanceId = "instanceId_example"; // String | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
    try {
      Clipboard result = uremot.desks().readClipboard(instanceId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DesksApi#readClipboard");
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
| **instanceId** | **String**| The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | |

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

<a id="screenshot"></a>
# **screenshot**
> Screenshot screenshot(instanceId, takeScreenshot)

Take a screenshot

Takes a picture of a desk as it is now. The desk must be running.  A large screen can be too much for &#x60;png&#x60;. You then get &#x60;frame_too_large&#x60;: ask for &#x60;jpeg&#x60;.  Needs &#x60;desks:read&#x60;.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    String instanceId = "instanceId_example"; // String | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
    TakeScreenshot takeScreenshot = new TakeScreenshot(); // TakeScreenshot | 
    try {
      Screenshot result = uremot.desks().screenshot(instanceId, takeScreenshot);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DesksApi#screenshot");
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
| **instanceId** | **String**| The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | |
| **takeScreenshot** | [**TakeScreenshot**](TakeScreenshot.md)|  | [optional] |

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

