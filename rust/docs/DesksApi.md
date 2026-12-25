# \DesksApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**act**](DesksApi.md#act) | **POST** /v1/desks/{instance_id}/act | Use the mouse and keyboard
[**read_clipboard**](DesksApi.md#read_clipboard) | **POST** /v1/desks/{instance_id}/read-clipboard | Read the clipboard
[**screenshot**](DesksApi.md#screenshot) | **POST** /v1/desks/{instance_id}/screenshot | Take a screenshot



## act

> models::ActResults act(instance_id, act)
Use the mouse and keyboard

Uses the mouse, keyboard and clipboard of a desk: up to 16 actions, in order.  Coordinates are pixels in a screenshot you took. Send its size as `screen`. If an action fails, the ones after it are not done, and `results` says how far it got. If the desk does not reply in time, you get `outcome_unknown`: take a screenshot before you try again, since the actions may have been done. If the shape of the screen changed, you get `screen_changed`: take a new screenshot.  Needs `desks:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**instance_id** | **String** | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`. | [required] |
**act** | [**Act**](Act.md) |  | [required] |

### Return type

[**models::ActResults**](ActResults.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## read_clipboard

> models::Clipboard read_clipboard(instance_id)
Read the clipboard

Reads the text on the clipboard of a desk. It can hold anything copied there, passwords included, so it needs write access.  Needs `desks:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**instance_id** | **String** | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`. | [required] |

### Return type

[**models::Clipboard**](Clipboard.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## screenshot

> models::Screenshot screenshot(instance_id, take_screenshot)
Take a screenshot

Takes a picture of a desk as it is now. The desk must be running.  A large screen can be too much for `png`. You then get `frame_too_large`: ask for `jpeg`.  Needs `desks:read`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**instance_id** | **String** | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`. | [required] |
**take_screenshot** | [**TakeScreenshot**](TakeScreenshot.md) |  | [required] |

### Return type

[**models::Screenshot**](Screenshot.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

