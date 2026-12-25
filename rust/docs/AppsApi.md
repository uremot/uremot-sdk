# \AppsApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**list**](AppsApi.md#list) | **GET** /v1/apps | List Apps



## list

> models::AppPage list(cursor, limit)
List Apps

Lists the Apps you can use for a desk or a service: those of the Marketplace and those of your organization.  Any key may call this.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**cursor** | Option<**String**> | Where to continue: `next_cursor` of the page before. Leave it out for the first page. |  |
**limit** | Option<**i32**> | How many to return, 1 to 100. |  |[default to 50]

### Return type

[**models::AppPage**](AppPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

