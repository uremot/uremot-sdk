# \InstancesAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**InstancesArchive**](InstancesAPI.md#InstancesArchive) | **Post** /v1/instances/{instance_id}/archive | Archive an Instance
[**InstancesGet**](InstancesAPI.md#InstancesGet) | **Get** /v1/instances/{instance_id} | Read an Instance
[**InstancesLaunch**](InstancesAPI.md#InstancesLaunch) | **Post** /v1/instances | Launch an Instance
[**InstancesList**](InstancesAPI.md#InstancesList) | **Get** /v1/instances | List Instances
[**InstancesStart**](InstancesAPI.md#InstancesStart) | **Post** /v1/instances/{instance_id}/start | Start an Instance
[**InstancesStop**](InstancesAPI.md#InstancesStop) | **Post** /v1/instances/{instance_id}/stop | Stop an Instance



## InstancesArchive

> Instance InstancesArchive(ctx, instanceId).Execute()

Archive an Instance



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
	instanceId := "instanceId_example" // string | The Instance's id.

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.InstancesAPI.InstancesArchive(context.Background(), instanceId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `InstancesAPI.InstancesArchive``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `InstancesArchive`: Instance
	fmt.Fprintf(os.Stdout, "Response from `InstancesAPI.InstancesArchive`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**instanceId** | **string** | The Instance&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiInstancesArchiveRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## InstancesGet

> Instance InstancesGet(ctx, instanceId).Execute()

Read an Instance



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
	instanceId := "instanceId_example" // string | The Instance's id.

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.InstancesAPI.InstancesGet(context.Background(), instanceId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `InstancesAPI.InstancesGet``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `InstancesGet`: Instance
	fmt.Fprintf(os.Stdout, "Response from `InstancesAPI.InstancesGet`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**instanceId** | **string** | The Instance&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiInstancesGetRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## InstancesLaunch

> Instance InstancesLaunch(ctx).LaunchInstance(launchInstance).Execute()

Launch an Instance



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
	launchInstance := *uremot.NewLaunchInstance("Name_example", "AppId_example", "IdempotencyKey_example") // LaunchInstance | 

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.InstancesAPI.InstancesLaunch(context.Background()).LaunchInstance(launchInstance).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `InstancesAPI.InstancesLaunch``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `InstancesLaunch`: Instance
	fmt.Fprintf(os.Stdout, "Response from `InstancesAPI.InstancesLaunch`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiInstancesLaunchRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **launchInstance** | [**LaunchInstance**](LaunchInstance.md) |  | 

### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## InstancesList

> InstancePage InstancesList(ctx).Kind(kind).Status(status).Cursor(cursor).Limit(limit).Execute()

List Instances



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
	kind := uremot.InstanceKind("desk") // InstanceKind | Only desks, or only services. (optional)
	status := uremot.InstanceStatus("active") // InstanceStatus | Only Instances with this status. (optional)
	cursor := "cursor_example" // string | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional)
	limit := int32(56) // int32 | How many to return, 1 to 100. (optional) (default to 50)

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.InstancesAPI.InstancesList(context.Background()).Kind(kind).Status(status).Cursor(cursor).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `InstancesAPI.InstancesList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `InstancesList`: InstancePage
	fmt.Fprintf(os.Stdout, "Response from `InstancesAPI.InstancesList`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiInstancesListRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **kind** | [**InstanceKind**](InstanceKind.md) | Only desks, or only services. | 
 **status** | [**InstanceStatus**](InstanceStatus.md) | Only Instances with this status. | 
 **cursor** | **string** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | 
 **limit** | **int32** | How many to return, 1 to 100. | [default to 50]

### Return type

[**InstancePage**](InstancePage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## InstancesStart

> Instance InstancesStart(ctx, instanceId).Execute()

Start an Instance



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
	instanceId := "instanceId_example" // string | The Instance's id.

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.InstancesAPI.InstancesStart(context.Background(), instanceId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `InstancesAPI.InstancesStart``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `InstancesStart`: Instance
	fmt.Fprintf(os.Stdout, "Response from `InstancesAPI.InstancesStart`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**instanceId** | **string** | The Instance&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiInstancesStartRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## InstancesStop

> Instance InstancesStop(ctx, instanceId).Execute()

Stop an Instance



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
	instanceId := "instanceId_example" // string | The Instance's id.

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.InstancesAPI.InstancesStop(context.Background(), instanceId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `InstancesAPI.InstancesStop``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `InstancesStop`: Instance
	fmt.Fprintf(os.Stdout, "Response from `InstancesAPI.InstancesStop`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**instanceId** | **string** | The Instance&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiInstancesStopRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**Instance**](Instance.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

