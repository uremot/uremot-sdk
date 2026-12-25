# Uremot.Model.Instance
An App that runs: a desk or a service.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The Instance&#39;s id. | 
**Name** | **string** | Its name. | 
**Kind** | **InstanceKind** | A desk or a service. | 
**Status** | **InstanceStatus** | Whether it still exists. | 
**State** | **InstanceState** | What it is doing. | 
**AgentId** | **string** | The agent that works on it. &#x60;null&#x60; for an Instance without one. | 
**App** | [**InstanceApp**](InstanceApp.md) |  | 
**Region** | **string** | Its region on Uremot Cloud. &#x60;null&#x60; on a machine of yours. | 
**ComputeId** | **string** | The machine of yours it runs on. &#x60;null&#x60; on Uremot Cloud. | 
**Size** | **string** | Its size. &#x60;null&#x60;: no limit, on a machine of yours. | 
**Slug** | **string** | The name other Instances on the same machine reach it by, unique in the workspace. | 
**SleepWhenIdle** | **bool** | Whether it sleeps when nothing happens. | 
**Error** | [**Problem**](Problem.md) | What is wrong. &#x60;null&#x60; when nothing is. | 
**CreatedAt** | **DateTime** | When it was launched. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

