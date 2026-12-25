# uremot.ConnectionsApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**list**](ConnectionsApi.md#list) | **GET** /v1/connections | List connections


# **list**
> ConnectionPage list(cursor=cursor, limit=limit)

List connections

Lists the connections and variables your agents reach, by name. A value is never shown.

Any key may call this.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.connection_page import ConnectionPage

uremot = Uremot()  # reads UREMOT_API_KEY
response = uremot.connections.list()
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **cursor** | **str**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] 
 **limit** | **int**| How many to return, 1 to 100. | [optional] [default to 50]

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
**200** | One page of connections. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

