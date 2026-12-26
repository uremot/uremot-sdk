# \DesksAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**DesksAct**](DesksAPI.md#DesksAct) | **Post** /v1/desks/{instance_id}/act | Use the mouse and keyboard
[**DesksReadClipboard**](DesksAPI.md#DesksReadClipboard) | **Post** /v1/desks/{instance_id}/read-clipboard | Read the clipboard
[**DesksScreenshot**](DesksAPI.md#DesksScreenshot) | **Post** /v1/desks/{instance_id}/screenshot | Take a screenshot



## DesksAct

> ActResults DesksAct(ctx, instanceId).Act(act).Execute()

Use the mouse and keyboard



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
	instanceId := "instanceId_example" // string | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
	act := *uremot.NewAct(*uremot.NewActScreen(int32(123), int32(123)), []uremot.Action{uremot.Action{DoubleClick: uremot.NewDoubleClick("Kind_example")}}) // Act | 

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.DesksAPI.DesksAct(context.Background(), instanceId).Act(act).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DesksAPI.DesksAct``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DesksAct`: ActResults
	fmt.Fprintf(os.Stdout, "Response from `DesksAPI.DesksAct`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**instanceId** | **string** | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | 

### Other Parameters

Other parameters are passed through a pointer to a apiDesksActRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **act** | [**Act**](Act.md) |  | 

### Return type

[**ActResults**](ActResults.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## DesksReadClipboard

> Clipboard DesksReadClipboard(ctx, instanceId).Execute()

Read the clipboard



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
	instanceId := "instanceId_example" // string | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.DesksAPI.DesksReadClipboard(context.Background(), instanceId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DesksAPI.DesksReadClipboard``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DesksReadClipboard`: Clipboard
	fmt.Fprintf(os.Stdout, "Response from `DesksAPI.DesksReadClipboard`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**instanceId** | **string** | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | 

### Other Parameters

Other parameters are passed through a pointer to a apiDesksReadClipboardRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**Clipboard**](Clipboard.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## DesksScreenshot

> Screenshot DesksScreenshot(ctx, instanceId).TakeScreenshot(takeScreenshot).Execute()

Take a screenshot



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
	instanceId := "instanceId_example" // string | The id of an Instance whose `kind` is `desk`. For an agent's desk, use the agent's `instance_id`.
	takeScreenshot := *uremot.NewTakeScreenshot() // TakeScreenshot |  (optional)

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.DesksAPI.DesksScreenshot(context.Background(), instanceId).TakeScreenshot(takeScreenshot).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `DesksAPI.DesksScreenshot``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `DesksScreenshot`: Screenshot
	fmt.Fprintf(os.Stdout, "Response from `DesksAPI.DesksScreenshot`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**instanceId** | **string** | The id of an Instance whose &#x60;kind&#x60; is &#x60;desk&#x60;. For an agent&#39;s desk, use the agent&#39;s &#x60;instance_id&#x60;. | 

### Other Parameters

Other parameters are passed through a pointer to a apiDesksScreenshotRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **takeScreenshot** | [**TakeScreenshot**](TakeScreenshot.md) |  | 

### Return type

[**Screenshot**](Screenshot.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

