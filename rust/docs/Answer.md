# Answer

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**state** | [**models::AnswerState**](AnswerState.md) | How far the answer is. | 
**result** | Option<**serde_json::Value**> | The JSON the agent answered with, up to 32 KB. It has the shape of your `result_schema` if you gave one. Left out when there is none, and in `messages.list`: read it with `messages.get`. | [optional]
**note** | Option<**String**> | A short note from the agent. | 
**r#ref** | Option<**String**> | A link to the work, such as a pull request. | 
**reason** | Option<**String**> | A fixed word for why no answer will come, such as `agent_retired`. New ones can appear. | 
**updated_at** | Option<**chrono::DateTime<chrono::FixedOffset>**> | When the answer last changed. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


