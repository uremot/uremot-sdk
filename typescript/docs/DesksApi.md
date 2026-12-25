# DesksApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**act**](DesksApi.md#act) | **POST** /v1/desks/{instance_id}/act | Use the mouse and keyboard |
| [**readClipboard**](DesksApi.md#readclipboard) | **POST** /v1/desks/{instance_id}/read-clipboard | Read the clipboard |
| [**screenshot**](DesksApi.md#screenshot) | **POST** /v1/desks/{instance_id}/screenshot | Take a screenshot |



## act

> ActResults act(instanceId, act)

Use the mouse and keyboard

Uses the mouse, keyboard and clipboard of a desk: up to 16 actions, in order.  Coordinates are pixels in a screenshot you took. Send its size as &#x60;screen&#x60;. If an action fails, the ones after it are not done, and &#x60;results&#x60; says how far it got. If the desk does not reply in time, you get &#x60;outcome_unknown&#x60;: take a screenshot before you try again, since the actions may have been done. If the shape of the screen changed, you get &#x60;screen_changed&#x60;: take a new screenshot.  Needs &#x60;desks:write&#x60;.

### Example

```ts
import { Uremot, type Act } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
const instanceId = "instanceId_example";
// Act
const act: Act = {"actions":[{"kind":"left_click","x":412,"y":230},{"kind":"type_text","text":"INV-2041"}],"screen":{"height":800,"width":1280}};
const data = await uremot.desks.act(instanceId, act);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **instanceId** | `string` | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent\&#39;s desk, use the agent\&#39;s &#x60;instance_id&#x60;. | [Defaults to `undefined`] |
| **act** | [Act](Act.md) |  | |

### Return type

[**ActResults**](ActResults.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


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

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## readClipboard

> Clipboard readClipboard(instanceId)

Read the clipboard

Reads the text on the clipboard of a desk. It can hold anything copied there, passwords included, so it needs write access.  Needs &#x60;desks:write&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
const instanceId = "instanceId_example";
const data = await uremot.desks.readClipboard(instanceId);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **instanceId** | `string` | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent\&#39;s desk, use the agent\&#39;s &#x60;instance_id&#x60;. | [Defaults to `undefined`] |

### Return type

[**Clipboard**](Clipboard.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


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

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## screenshot

> Screenshot screenshot(instanceId, takeScreenshot)

Take a screenshot

Takes a picture of a desk as it is now. The desk must be running.  A large screen can be too much for &#x60;png&#x60;. You then get &#x60;frame_too_large&#x60;: ask for &#x60;jpeg&#x60;.  Needs &#x60;desks:read&#x60;.

### Example

```ts
import { Uremot, type TakeScreenshot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
const instanceId = "instanceId_example";
// TakeScreenshot
const takeScreenshot: TakeScreenshot = {"format":"jpeg"};
const data = await uremot.desks.screenshot(instanceId, takeScreenshot);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **instanceId** | `string` | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent\&#39;s desk, use the agent\&#39;s &#x60;instance_id&#x60;. | [Defaults to `undefined`] |
| **takeScreenshot** | [TakeScreenshot](TakeScreenshot.md) |  | |

### Return type

[**Screenshot**](Screenshot.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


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

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

