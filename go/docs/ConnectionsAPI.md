# \ConnectionsAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**ConnectionsList**](ConnectionsAPI.md#ConnectionsList) | **Get** /v1/connections | List connections



## ConnectionsList

> ConnectionPage ConnectionsList(ctx).Cursor(cursor).Limit(limit).Execute()

List connections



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
	cursor := "cursor_example" // string | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional)
	limit := int32(56) // int32 | How many to return, 1 to 100. (optional) (default to 50)

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.ConnectionsAPI.ConnectionsList(context.Background()).Cursor(cursor).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `ConnectionsAPI.ConnectionsList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `ConnectionsList`: ConnectionPage
	fmt.Fprintf(os.Stdout, "Response from `ConnectionsAPI.ConnectionsList`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiConnectionsListRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **cursor** | **string** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | 
 **limit** | **int32** | How many to return, 1 to 100. | [default to 50]

### Return type

[**ConnectionPage**](ConnectionPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

