# uremot.MeApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get**](MeApi.md#get) | **GET** /v1/me | Check a key


# **get**
> Me get()

Check a key

Says which key this is and what it may do. Call it first to check a key.

Any key may call this.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.me import Me

uremot = Uremot()  # reads UREMOT_API_KEY
response = uremot.me.get()
print(response)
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
**200** | The key, its owner and its access. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

