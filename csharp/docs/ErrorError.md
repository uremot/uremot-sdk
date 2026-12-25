# Uremot.Model.ErrorError
What went wrong.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Code** | **string** | A fixed word for the cause, such as &#x60;missing_scope&#x60;. Decide on this in your code. New ones can appear. | 
**Message** | **string** | What happened and what to do next, for people. It can change. | 
**Retryable** | **bool** | Whether the same call can succeed later. The SDKs retry these for you. | 
**TraceId** | **string** | Give this to support. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

