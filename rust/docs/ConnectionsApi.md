# \ConnectionsApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**list**](ConnectionsApi.md#list) | **GET** /v1/connections | List connections



## list

> models::ConnectionPage list(cursor, limit)
List connections

Lists the connections and variables your agents reach, by name. A value is never shown.  Any key may call this.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**cursor** | Option<**String**> | Where to continue: `next_cursor` of the page before. Leave it out for the first page. |  |
**limit** | Option<**i32**> | How many to return, 1 to 100. |  |[default to 50]

### Return type

[**models::ConnectionPage**](ConnectionPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

