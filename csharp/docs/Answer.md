# Uremot.Model.Answer
What the agent answered. This is the agent's own word: check what matters before you act on it.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**State** | **AnswerState** | How far the answer is. | 
**Result** | **Object** | The JSON the agent answered with, up to 32 KB. It has the shape of your &#x60;result_schema&#x60; if you gave one. Left out when there is none, and in &#x60;messages.list&#x60;: read it with &#x60;messages.get&#x60;. | [optional] 
**Note** | **string** | A short note from the agent. | 
**Ref** | **string** | A link to the work, such as a pull request. | 
**Reason** | **string** | A fixed word for why no answer will come, such as &#x60;agent_retired&#x60;. New ones can appear. | 
**UpdatedAt** | **DateTime?** | When the answer last changed. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

