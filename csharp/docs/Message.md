# Uremot.Model.Message
A message between you and an agent. People in the workspace who look after the agent see it in Agents Chat.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The message&#39;s id. | 
**AgentId** | **string** | The agent it was sent to, or that sent it. | 
**Sender** | [**Party**](Party.md) | Who wrote it. | 
**Text** | **string** | The text, as Markdown. | 
**ReplyTo** | **string** | The message this one replies to: always the first one of its thread. | 
**CreatedAt** | **DateTime** | When it was sent. | 
**Answer** | [**Answer**](Answer.md) | The answer of the agent. &#x60;null&#x60; on a message the agent wrote itself. | 
**Error** | [**Problem**](Problem.md) | Why the agent has not started on it, for example because Uremot Cloud has no room. &#x60;null&#x60; when nothing is wrong. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

