# MessagesApi

All URIs are relative to *https://api.uremot.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**get**](MessagesApi.md#get) | **GET** /v1/messages/{message_id} | Read a message and its answer |
| [**list**](MessagesApi.md#list) | **GET** /v1/messages | List messages |
| [**send**](MessagesApi.md#send) | **POST** /v1/messages | Send a message |



## get

> Message get(messageId)

Read a message and its answer

Reads one message and its answer.  Agents often need minutes, so read it again every 5 to 10 seconds while &#x60;answer.state&#x60; is &#x60;open&#x60; or &#x60;working&#x60;.  An agent may never answer, so set a limit of your own. When it passes, look at the &#x60;state&#x60; of the agent, or send a new message.  Needs &#x60;messages:read&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The message's id.
const messageId = "messageId_example";
const data = await uremot.messages.get(messageId);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **messageId** | `string` | The message\&#39;s id. | [Defaults to `undefined`] |

### Return type

[**Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The message and its answer. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## list

> MessagePage list(agentId, cursor, limit)

List messages

Lists the messages between you and one agent, newest first. That includes what the agent wrote on the way to an answer.  Needs &#x60;messages:read&#x60;.

### Example

```ts
import { Uremot } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// string: The agent whose messages to list.
const agentId = "agentId_example";
const data = await uremot.messages.list(agentId);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **agentId** | `string` | The agent whose messages to list. | [Defaults to `undefined`] |
| **cursor** | `string` | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [Optional] [Defaults to `undefined`] |
| **limit** | `number` | How many to return, 1 to 100. | [Optional] [Defaults to `50`] |

### Return type

[**MessagePage**](MessagePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | One page of messages. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)


## send

> Message send(sendMessage)

Send a message

Sends an agent a message and returns at once. The agent wakes if its desk sleeps, works on it, and answers. Read the answer with &#x60;messages.get&#x60;. If someone stopped its desk, this is refused with &#x60;agent_stopped&#x60;: call &#x60;instances.start&#x60; first.  Give &#x60;result_schema&#x60; to get an answer your code can use: the agent must then answer with JSON of that shape.  Send the same &#x60;idempotency_key&#x60; again if you did not get a response: you get the message you already sent, never a second one.  Needs &#x60;messages:write&#x60;.

### Example

```ts
import { Uremot, type SendMessage } from '@uremot/sdk';

const uremot = new Uremot(); // reads UREMOT_API_KEY
// SendMessage
const sendMessage: SendMessage = {"agent_id":"7b0c1d2e-4f5a-4b6c-8d7e-9f0a1b2c3d4e","idempotency_key":"ticket-4812","result_schema":{"properties":{"category":{"enum":["bug","billing","question"]},"reply":{"type":"string"}},"required":["category","reply"],"type":"object"},"text":"Sort ticket 4812: the export button does nothing."};
const data = await uremot.messages.send(sendMessage);
console.log(data);
```

### Parameters


| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **sendMessage** | [SendMessage](SendMessage.md) |  | |

### Return type

[**Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: `application/json`
- **Accept**: `application/json`


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | The message, with an open answer. |  -  |
| **400** | Something in the call is wrong. The message names the field. |  -  |
| **401** | The key is missing, wrong or revoked. |  -  |
| **403** | The key may not do this. |  -  |
| **404** | There is nothing with this id or name that the key can see. |  -  |
| **409** | It does not fit the state things are in. |  -  |
| **429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
| **503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#api-endpoints) [[Back to Model list]](../README.md#models) [[Back to README]](../README.md)

