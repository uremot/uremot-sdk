# HireAgent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | What to call it. It must be free in your organization. | 
**instructions** | **String** | Its role: what it does, how, and for whom. Up to 64 KB. | 
**connection** | **String** | The name of the saved connection its model signs in with, from `connections.list`. | 
**idempotency_key** | **String** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again within a day never does the action twice, and with other content it is refused. | 
**harness** | Option<**String**> | The program that runs it: `claude-code`, `codex` or `opencode`. Default: the one that fits the connection. | [optional]
**model** | Option<**String**> | The model, as its provider names it. Default: the one the harness picks itself. A connection that runs on `opencode` needs it, unless it is one of Z.AI. | [optional]
**effort** | Option<**String**> | How hard the model thinks before it acts, such as `low`, `medium`, `high` or `xhigh`. Each model has its own list. Default: the default of the model. | [optional]
**desk** | Option<[**models::DeskOptions**](DeskOptions.md)> | Where its desk runs and what is on it. Default: UremotOS on Uremot Cloud, the smallest size. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


