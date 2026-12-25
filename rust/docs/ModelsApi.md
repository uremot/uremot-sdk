# \ModelsApi

All URIs are relative to *https://api.uremot.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**list**](ModelsApi.md#list) | **GET** /v1/models | List models



## list

> models::ModelPage list(connection, harness, cursor, limit)
List models

Lists the models an agent can run with a connection, and the values of `effort` each one takes. The connection decides the harness, as in a hire, so the first model always fits a hire with it.  The list helps you choose and doesn't limit a hire: a new model can be out before the list has it. In a real product, hire with an exact model id, so cost and quality don't change when a default or a moving name does. The models of `opencode` come from models.dev and may be up to 15 minutes old.  Any key may call this.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**connection** | **String** | The name of a model's connection, from `connections.list`. | [required] |
**harness** | Option<**String**> | Only for a connection that runs on two harnesses: an Anthropic or an OpenAI API key runs on `opencode` too. Default: the harness a hire with it runs. |  |
**cursor** | Option<**String**> | Where to continue: `next_cursor` of the page before. Leave it out for the first page. |  |
**limit** | Option<**i32**> | How many to return, 1 to 100. |  |[default to 50]

### Return type

[**models::ModelPage**](ModelPage.md)

### Authorization

[api_key](../README.md#api_key)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

