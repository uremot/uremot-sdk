# \MeAPI

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**MeGet**](MeAPI.md#MeGet) | **Get** /v1/me | Check a key



## MeGet

> Me MeGet(ctx).Execute()

Check a key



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

	apiClient := uremot.New(os.Getenv("UREMOT_API_KEY"))
	resp, r, err := apiClient.MeAPI.MeGet(context.Background()).Execute()
	if err != nil {
		fmt.Fprintf(os.Stderr, "Error when calling `MeAPI.MeGet``: %v\n", err)
		fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", r)
	}
	// response from `MeGet`: Me
	fmt.Fprintf(os.Stdout, "Response from `MeAPI.MeGet`: %v\n", resp)
}
```

### Path Parameters

This endpoint does not need any parameter.

### Other Parameters

Other parameters are passed through a pointer to a apiMeGetRequest struct via the builder pattern


### Return type

[**Me**](Me.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

