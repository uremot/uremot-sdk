# uremot.MessagesApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**get**](MessagesApi.md#get) | **GET** /v1/messages/{message_id} | Read a message and its answer
[**list**](MessagesApi.md#list) | **GET** /v1/messages | List messages
[**send**](MessagesApi.md#send) | **POST** /v1/messages | Send a message


# **get**
> Message get(message_id)

Read a message and its answer

Reads one message and its answer.

Agents often need minutes, so read it again every 5 to 10 seconds while `answer.state` is `open` or `working`.

An agent may never answer, so set a limit of your own. When it passes, look at the `state` of the agent, or send a new message.

Needs `messages:read`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.message import Message

uremot = Uremot()  # reads UREMOT_API_KEY
message_id = 'message_id_example'  # str: The message's id.
response = uremot.messages.get(message_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **message_id** | **str**| The message&#39;s id. | 

### Return type

[**Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The message and its answer. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **list**
> MessagePage list(agent_id, cursor=cursor, limit=limit)

List messages

Lists the messages between you and one agent, newest first. That includes what the agent wrote on the way to an answer.

Needs `messages:read`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.message_page import MessagePage

uremot = Uremot()  # reads UREMOT_API_KEY
agent_id = 'agent_id_example'  # str: The agent whose messages to list.
response = uremot.messages.list(agent_id)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agent_id** | **str**| The agent whose messages to list. | 
 **cursor** | **str**| Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | [optional] 
 **limit** | **int**| How many to return, 1 to 100. | [optional] [default to 50]

### Return type

[**MessagePage**](MessagePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | One page of messages. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **send**
> Message send(send_message)

Send a message

Sends an agent a message and returns at once. The agent wakes if its desk sleeps, works on it, and answers. Read the answer with `messages.get`. If someone stopped its desk, this is refused with `agent_stopped`: call `instances.start` first.

Give `result_schema` to get an answer your code can use: the agent must then answer with JSON of that shape.

Send the same `idempotency_key` again if you did not get a response: you get the message you already sent, never a second one.

Needs `messages:write`.

### Example

* Bearer Authentication (api_key):
```python
from uremot.client import Uremot
from uremot.models.message import Message
from uremot.models.send_message import SendMessage

uremot = Uremot()  # reads UREMOT_API_KEY
send_message = SendMessage.from_dict({"agent_id":"7b0c1d2e-4f5a-4b6c-8d7e-9f0a1b2c3d4e","idempotency_key":"ticket-4812","result_schema":{"properties":{"category":{"enum":["bug","billing","question"]},"reply":{"type":"string"}},"required":["category","reply"],"type":"object"},"text":"Sort ticket 4812: the export button does nothing."})  # SendMessage
response = uremot.messages.send(send_message)
print(response)
```


### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **send_message** | [**SendMessage**](SendMessage.md)|  | 

### Return type

[**Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | The message, with an open answer. |  -  |
**400** | Something in the call is wrong. The message names the field. |  -  |
**401** | The key is missing, wrong or revoked. |  -  |
**403** | The key may not do this. |  -  |
**404** | There is nothing with this id or name that the key can see. |  -  |
**409** | It does not fit the state things are in. |  -  |
**429** | Too many calls in one minute. |  * Retry-After - Seconds to wait before trying again. <br>  |
**503** | Uremot cannot answer right now. |  * Retry-After - Seconds to wait before trying again. <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

