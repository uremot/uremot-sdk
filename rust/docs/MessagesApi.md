# \MessagesApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get**](MessagesApi.md#get) | **GET** /v1/messages/{message_id} | Read a message and its answer
[**list**](MessagesApi.md#list) | **GET** /v1/messages | List messages
[**send**](MessagesApi.md#send) | **POST** /v1/messages | Send a message



## get

> models::Message get(message_id)
Read a message and its answer

Reads one message and its answer.  Agents often need minutes, so read it again every 5 to 10 seconds while `answer.state` is `open` or `working`.  An agent may never answer, so set a limit of your own. When it passes, look at the `state` of the agent, or send a new message.  Needs `messages:read`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**message_id** | **String** | The message's id. | [required] |

### Return type

[**models::Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## list

> models::MessagePage list(agent_id, cursor, limit)
List messages

Lists the messages between you and one agent, newest first. That includes what the agent wrote on the way to an answer.  Needs `messages:read`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**agent_id** | **String** | The agent whose messages to list. | [required] |
**cursor** | Option<**String**> | Where to continue: `next_cursor` of the page before. Leave it out for the first page. |  |
**limit** | Option<**i32**> | How many to return, 1 to 100. |  |[default to 50]

### Return type

[**models::MessagePage**](MessagePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## send

> models::Message send(send_message)
Send a message

Sends an agent a message and returns at once. The agent wakes if its desk sleeps, works on it, and answers. Read the answer with `messages.get`. If someone stopped its desk, this is refused with `agent_stopped`: call `instances.start` first.  Give `result_schema` to get an answer your code can use: the agent must then answer with JSON of that shape.  Send the same `idempotency_key` again if you did not get a response: you get the message you already sent, never a second one.  Needs `messages:write`.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**send_message** | [**SendMessage**](SendMessage.md) |  | [required] |

### Return type

[**models::Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

