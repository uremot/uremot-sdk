

# Instance

An App that runs: a desk or a service.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | The Instance&#39;s id. |  |
|**name** | **String** | Its name. |  |
|**kind** | **InstanceKind** | A desk or a service. |  |
|**status** | **InstanceStatus** | Whether it still exists. |  |
|**state** | **InstanceState** | What it is doing. |  |
|**agentId** | **String** | The agent that works on it. &#x60;null&#x60; for an Instance without one. |  |
|**app** | [**InstanceApp**](InstanceApp.md) |  |  |
|**region** | **String** | Its region on Uremot Cloud. &#x60;null&#x60; on a machine of yours. |  |
|**computeId** | **String** | The machine of yours it runs on. &#x60;null&#x60; on Uremot Cloud. |  |
|**size** | **String** | Its size. &#x60;null&#x60;: no limit, on a machine of yours. |  |
|**slug** | **String** | The name other Instances on the same machine reach it by, unique in the workspace. |  |
|**sleepWhenIdle** | **Boolean** | Whether it sleeps when nothing happens. |  |
|**error** | [**Problem**](Problem.md) | What is wrong. &#x60;null&#x60; when nothing is. |  |
|**createdAt** | **OffsetDateTime** | When it was launched. |  |



