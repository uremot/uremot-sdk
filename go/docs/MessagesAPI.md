# \MessagesAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**MessagesGet**](MessagesAPI.md#MessagesGet) | **Get** /v1/messages/{message_id} | Read a message and its answer
[**MessagesList**](MessagesAPI.md#MessagesList) | **Get** /v1/messages | List messages
[**MessagesSend**](MessagesAPI.md#MessagesSend) | **Post** /v1/messages | Send a message



## MessagesGet

> Message MessagesGet(ctx, messageId).Execute()

Read a message and its answer



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	uremot "github.com/uremot/uremot-sdk/go"
)

func main() {
	messageId := "messageId_example" // string | The message's id.

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.MessagesAPI.MessagesGet(context.Background(), messageId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `MessagesAPI.MessagesGet``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `MessagesGet`: Message
	fmt.Fprintf(os.Stdout, "Response from `MessagesAPI.MessagesGet`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**messageId** | **string** | The message&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiMessagesGetRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## MessagesList

> MessagePage MessagesList(ctx).AgentId(agentId).Cursor(cursor).Limit(limit).Execute()

List messages



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	uremot "github.com/uremot/uremot-sdk/go"
)

func main() {
	agentId := "agentId_example" // string | The agent whose messages to list.
	cursor := "cursor_example" // string | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional)
	limit := int32(56) // int32 | How many to return, 1 to 100. (optional) (default to 50)

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.MessagesAPI.MessagesList(context.Background()).AgentId(agentId).Cursor(cursor).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `MessagesAPI.MessagesList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `MessagesList`: MessagePage
	fmt.Fprintf(os.Stdout, "Response from `MessagesAPI.MessagesList`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiMessagesListRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **agentId** | **string** | The agent whose messages to list. | 
 **cursor** | **string** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | 
 **limit** | **int32** | How many to return, 1 to 100. | [default to 50]

### Return type

[**MessagePage**](MessagePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## MessagesSend

> Message MessagesSend(ctx).SendMessage(sendMessage).Execute()

Send a message



### Example

```go
package main

import (
	"context"
	"fmt"
	"os"
	uremot "github.com/uremot/uremot-sdk/go"
)

func main() {
	sendMessage := *uremot.NewSendMessage("AgentId_example", "Text_example", "IdempotencyKey_example") // SendMessage | 

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.MessagesAPI.MessagesSend(context.Background()).SendMessage(sendMessage).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `MessagesAPI.MessagesSend``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `MessagesSend`: Message
	fmt.Fprintf(os.Stdout, "Response from `MessagesAPI.MessagesSend`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiMessagesSendRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **sendMessage** | [**SendMessage**](SendMessage.md) |  | 

### Return type

[**Message**](Message.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

