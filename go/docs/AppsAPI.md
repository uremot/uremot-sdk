# \AppsAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**AppsList**](AppsAPI.md#AppsList) | **Get** /v1/apps | List Apps



## AppsList

> AppPage AppsList(ctx).Cursor(cursor).Limit(limit).Execute()

List Apps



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
	resp, r, err := apiClient.AppsAPI.AppsList(context.Background()).Cursor(cursor).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AppsAPI.AppsList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `AppsList`: AppPage
	fmt.Fprintf(os.Stdout, "Response from `AppsAPI.AppsList`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiAppsListRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **cursor** | **string** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | 
 **limit** | **int32** | How many to return, 1 to 100. | [default to 50]

### Return type

[**AppPage**](AppPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

