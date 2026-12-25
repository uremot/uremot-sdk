

# ErrorError

What went wrong.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**code** | **String** | A fixed word for the cause, such as &#x60;missing_scope&#x60;. Decide on this in your code. New ones can appear. |  |
|**message** | **String** | What happened and what to do next, for people. It can change. |  |
|**retryable** | **Boolean** | Whether the same call can succeed later. The SDKs retry these for you. |  |
|**traceId** | **String** | Give this to support. |  |



