# Uremot.Model.Agent
An AI that works on its own desk.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The agent&#39;s id. | 
**Name** | **string** | Its name, unique in your organization. | 
**Status** | **AgentStatus** | Whether it still exists. | 
**State** | **AgentState** | What it is doing. | 
**Instructions** | **string** | Its role, in your words. | 
**Connection** | **string** | The connection it signs in to its model with. | 
**Harness** | **string** | The program that runs it, such as &#x60;claude-code&#x60;, &#x60;codex&#x60; or &#x60;opencode&#x60;. | 
**Model** | **string** | Its model, as its provider names it. &#x60;null&#x60;: the harness picks one. | 
**Effort** | **string** | How hard its model thinks, such as &#x60;high&#x60;. &#x60;null&#x60;: the default of the model. | 
**InstanceId** | **string** | Its desk. Use it with &#x60;instances&#x60; and &#x60;desks&#x60;. | 
**HiredBy** | [**Party**](Party.md) | Who hired it: you, or one of your agents. | 
**CreatedAt** | **DateTime** | When it was hired. | 
**RetiredAt** | **DateTime?** | When it was retired. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

