# Instance

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | The Instance's id. | 
**name** | **String** | Its name. | 
**kind** | [**models::InstanceKind**](InstanceKind.md) | A desk or a service. | 
**status** | [**models::InstanceStatus**](InstanceStatus.md) | Whether it still exists. | 
**state** | [**models::InstanceState**](InstanceState.md) | What it is doing. | 
**agent_id** | Option<**String**> | The agent that works on it. `null` for an Instance without one. | 
**app** | [**models::InstanceApp**](InstanceApp.md) |  | 
**region** | Option<**String**> | Its region on Uremot Cloud. `null` on a machine of yours. | 
**compute_id** | Option<**String**> | The machine of yours it runs on. `null` on Uremot Cloud. | 
**size** | Option<**String**> | Its size. `null`: no limit, on a machine of yours. | 
**slug** | **String** | The name other Instances on the same machine reach it by, unique in the workspace. | 
**sleep_when_idle** | **bool** | Whether it sleeps when nothing happens. | 
**error** | Option<[**models::Problem**](Problem.md)> | What is wrong. `null` when nothing is. | 
**created_at** | **chrono::DateTime<chrono::FixedOffset>** | When it was launched. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


