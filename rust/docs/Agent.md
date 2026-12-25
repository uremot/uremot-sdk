# Agent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | The agent's id. | 
**name** | **String** | Its name, unique in your organization. | 
**status** | [**models::AgentStatus**](AgentStatus.md) | Whether it still exists. | 
**state** | [**models::AgentState**](AgentState.md) | What it is doing. | 
**instructions** | Option<**String**> | Its role, in your words. | 
**connection** | Option<**String**> | The connection it signs in to its model with. | 
**harness** | Option<**String**> | The program that runs it, such as `claude-code`, `codex` or `opencode`. | 
**model** | Option<**String**> | Its model, as its provider names it. `null`: the harness picks one. | 
**effort** | Option<**String**> | How hard its model thinks, such as `high`. `null`: the default of the model. | 
**instance_id** | Option<**String**> | Its desk. Use it with `instances` and `desks`. | 
**hired_by** | [**models::Party**](Party.md) | Who hired it: you, or one of your agents. | 
**created_at** | **chrono::DateTime<chrono::FixedOffset>** | When it was hired. | 
**retired_at** | Option<**chrono::DateTime<chrono::FixedOffset>**> | When it was retired. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


