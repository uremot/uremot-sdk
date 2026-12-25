# MeApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**get**](MeApi.md#get) | **GET** /v1/me | Check a key |


<a id="get"></a>
# **get**
> Me get()

Check a key

Says which key this is and what it may do. Call it first to check a key.  Any key may call this.

### Example
```java
// Import classes:
import com.uremot.ApiException;
import com.uremot.Uremot;
import com.uremot.model.*;

public class Example {
  public static void main(String[] args) {
    Uremot uremot = new Uremot(); // reads UREMOT_API_KEY
    try {
      Me result = uremot.me().get();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling MeApi#get");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**Me**](Me.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The key, its owner and its access. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

