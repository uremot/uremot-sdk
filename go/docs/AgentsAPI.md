# \AgentsAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**AgentsGet**](AgentsAPI.md#AgentsGet) | **Get** /v1/agents/{agent_id} | Read an agent
[**AgentsHire**](AgentsAPI.md#AgentsHire) | **Post** /v1/agents | Hire an agent
[**AgentsList**](AgentsAPI.md#AgentsList) | **Get** /v1/agents | List agents
[**AgentsRetire**](AgentsAPI.md#AgentsRetire) | **Post** /v1/agents/{agent_id}/retire | Retire an agent
[**AgentsUpdate**](AgentsAPI.md#AgentsUpdate) | **Patch** /v1/agents/{agent_id} | Change an agent



## AgentsGet

> Agent AgentsGet(ctx, agentId).Execute()

Read an agent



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
	agentId := "agentId_example" // string | The agent's id.

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.AgentsAPI.AgentsGet(context.Background(), agentId).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.AgentsGet``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `AgentsGet`: Agent
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.AgentsGet`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**agentId** | **string** | The agent&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiAgentsGetRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------


### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## AgentsHire

> Agent AgentsHire(ctx).HireAgent(hireAgent).Execute()

Hire an agent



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
	hireAgent := *uremot.NewHireAgent("Name_example", "Instructions_example", "Connection_example", "IdempotencyKey_example") // HireAgent | 

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.AgentsAPI.AgentsHire(context.Background()).HireAgent(hireAgent).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.AgentsHire``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `AgentsHire`: Agent
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.AgentsHire`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiAgentsHireRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **hireAgent** | [**HireAgent**](HireAgent.md) |  | 

### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## AgentsList

> AgentPage AgentsList(ctx).Status(status).Cursor(cursor).Limit(limit).Execute()

List agents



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
	status := uremot.AgentStatus("active") // AgentStatus | Only agents with this status. (optional)
	cursor := "cursor_example" // string | Where to continue: `next_cursor` of the page before. Leave it out for the first page. (optional)
	limit := int32(56) // int32 | How many to return, 1 to 100. (optional) (default to 50)

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.AgentsAPI.AgentsList(context.Background()).Status(status).Cursor(cursor).Limit(limit).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.AgentsList``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `AgentsList`: AgentPage
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.AgentsList`: %v\n", resp)
}
```

### Path Parameters



### Other Parameters

Other parameters are passed through a pointer to a apiAgentsListRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **status** | [**AgentStatus**](AgentStatus.md) | Only agents with this status. | 
 **cursor** | **string** | Where to continue: &#x60;next_cursor&#x60; of the page before. Leave it out for the first page. | 
 **limit** | **int32** | How many to return, 1 to 100. | [default to 50]

### Return type

[**AgentPage**](AgentPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## AgentsRetire

> Agent AgentsRetire(ctx, agentId).RetireAgent(retireAgent).Execute()

Retire an agent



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
	agentId := "agentId_example" // string | The agent's id.
	retireAgent := *uremot.NewRetireAgent() // RetireAgent |  (optional)

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.AgentsAPI.AgentsRetire(context.Background(), agentId).RetireAgent(retireAgent).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.AgentsRetire``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `AgentsRetire`: Agent
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.AgentsRetire`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**agentId** | **string** | The agent&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiAgentsRetireRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **retireAgent** | [**RetireAgent**](RetireAgent.md) |  | 

### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## AgentsUpdate

> Agent AgentsUpdate(ctx, agentId).UpdateAgent(updateAgent).Execute()

Change an agent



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
	agentId := "agentId_example" // string | The agent's id.
	updateAgent := *uremot.NewUpdateAgent() // UpdateAgent | 

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.AgentsAPI.AgentsUpdate(context.Background(), agentId).UpdateAgent(updateAgent).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `AgentsAPI.AgentsUpdate``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `AgentsUpdate`: Agent
	fmt.Fprintf(os.Stdout, "Response from `AgentsAPI.AgentsUpdate`: %v\n", resp)
}
```

### Path Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
**ctx** | **context.Context** | context for authentication, logging, cancellation, deadlines, tracing, etc.
**agentId** | **string** | The agent&#39;s id. | 

### Other Parameters

Other parameters are passed through a pointer to a apiAgentsUpdateRequest struct via the builder pattern


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------

 **updateAgent** | [**UpdateAgent**](UpdateAgent.md) |  | 

### Return type

[**Agent**](Agent.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

