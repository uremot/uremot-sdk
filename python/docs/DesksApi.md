# uremot.DesksApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**act**](DesksApi.md#act) | **POST** /v1/desks/{instance_id}/act | Use the mouse and keyboard
[**read_clipboard**](DesksApi.md#read_clipboard) | **POST** /v1/desks/{instance_id}/read-clipboard | Read the clipboard
[**screenshot**](DesksApi.md#screenshot) | **POST** /v1/desks/{instance_id}/screenshot | Take a screenshot


# **act**
> ActResults act(instance_id, act)

Use the mouse and keyboard

Uses the mouse, keyboard and clipboard of a desk: up to 16 actions, in order.

Coordinates are pixels in a screenshot you took. Send its size as `screen`. If an action fails, the ones after it are not done, and `results` says how far it got. If the desk does not reply in time, you get `outcome_unknown`: take a screenshot before you try again, since the actions may have been done. If the shape of the screen changed, you get `screen_changed`: take a new screenshot.

Needs `desks:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.act import Act
from uremot.models.act_results import ActResults

uremot = Uremot()  # reads UREMOT_API_KEY
instance_id = 'instance_id_example'  # str: The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
act = Act.from_dict({"actions":[{"kind":"left_click","x":412,"y":230},{"kind":"type_text","text":"INV-2041"}],"screen":{"height":800,"width":1280}})  # Act
response = uremot.desks.act(instance_id, act)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **instance_id** | **str**| The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | 
 **act** | [**Act**](Act.md)|  | 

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
**200** | What became of each action. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **read_clipboard**
> Clipboard read_clipboard(instance_id)

Read the clipboard

Reads the text on the clipboard of a desk. It can hold anything copied there, passwords included, so it needs write access.

Needs `desks:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.clipboard import Clipboard

uremot = Uremot()  # reads UREMOT_API_KEY
instance_id = 'instance_id_example'  # str: The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
response = uremot.desks.read_clipboard(instance_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **instance_id** | **str**| The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | 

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
**200** | The text. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **screenshot**
> Screenshot screenshot(instance_id, take_screenshot)

Take a screenshot

Takes a picture of a desk as it is now. The desk must be running.

A large screen can be too much for `png`. You then get `frame_too_large`: ask for `jpeg`.

Needs `desks:read`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.screenshot import Screenshot
from uremot.models.take_screenshot import TakeScreenshot

uremot = Uremot()  # reads UREMOT_API_KEY
instance_id = 'instance_id_example'  # str: The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
take_screenshot = TakeScreenshot.from_dict({"format":"jpeg"})  # TakeScreenshot
response = uremot.desks.screenshot(instance_id, take_screenshot)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **instance_id** | **str**| The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | 
 **take_screenshot** | [**TakeScreenshot**](TakeScreenshot.md)|  | 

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
**200** | The picture. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

