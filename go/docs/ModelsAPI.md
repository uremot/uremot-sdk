# \ModelsAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ModelsList**](ModelsAPI.md#ModelsList) | **Get** /v1/models | List models



## ModelsList

> ModelPage ModelsList(ctx).Connection(connection).Harness(harness).Cursor(cursor).Limit(limit).Execute()

List models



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
	connection := "connection_example" // string | The name of a model's connection, from `connections.list`.
	harness := "harness_example" // string | Only for a connection that runs on two harnesses: an Anthropic or an OpenAI API key runs on `opencode` too. Default: the harness a hire with it runs. (optional)
	cursor := "cursor_example" // string | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional)
	limit := int32(56) // int32 | How many to return, 1 to 100. (optional) (default to 50)

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.ModelsAPI.ModelsList(context.Background()).Connection(connection).Harness(harness).Cursor(cursor).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ModelsAPI.ModelsList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ModelsList`: ModelPage
	fmt.Fprintf(os.Stdout, "Response from `ModelsAPI.ModelsList`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiModelsListRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **connection** | **string** | The name of a model&#39;s connection, from &#x60;connections.list&#x60;. | 
 **harness** | **string** | Only for a connection that runs on two harnesses: an Anthropic or an OpenAI API key runs on &#x60;opencode&#x60; too. Default: the harness a hire with it runs. | 
 **cursor** | **string** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | 
 **limit** | **int32** | How many to return, 1 to 100. | [default to 50]

### Return type

[**ModelPage**](ModelPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

