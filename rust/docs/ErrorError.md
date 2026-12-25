# ErrorError

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**code** | **String** | A fixed word for the cause, such as `missing_scope`. Decide on this in your code. New ones can appear. | 
**message** | **String** | What happened and what to do next, for people. It can change. | 
**retryable** | **bool** | Whether the same call can succeed later. The SDKs retry these for you. | 
**trace_id** | **String** | Give this to support. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


