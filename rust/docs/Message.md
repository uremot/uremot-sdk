# Message

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | The message's id. | 
**agent_id** | **String** | The agent it was sent to, or that sent it. | 
**sender** | [**models::Party**](Party.md) | Who wrote it. | 
**text** | **String** | The text, as Markdown. | 
**reply_to** | Option<**String**> | The message this one replies to: always the first one of its thread. | 
**created_at** | **chrono::DateTime<chrono::FixedOffset>** | When it was sent. | 
**answer** | Option<[**models::Answer**](Answer.md)> | The answer of the agent. `null` on a message the agent wrote itself. | 
**error** | Option<[**models::Problem**](Problem.md)> | Why the agent has not started on it, for example because Uremot Cloud has no room. `null` when nothing is wrong. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


