# Instance

An App that runs: a desk or a service.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The Instance&#39;s id. | 
**name** | **str** | Its name. | 
**kind** | [**InstanceKind**](InstanceKind.md) | A desk or a service. | 
**status** | [**InstanceStatus**](InstanceStatus.md) | Whether it still exists. | 
**state** | [**InstanceState**](InstanceState.md) | What it is doing. | 
**agent_id** | **str** | The agent that works on it. &#x60;null&#x60; for an Instance without one. | 
**app** | [**InstanceApp**](InstanceApp.md) |  | 
**region** | **str** | Its region on Uremot Cloud. &#x60;null&#x60; on a machine of yours. | 
**compute_id** | **str** | The machine of yours it runs on. &#x60;null&#x60; on Uremot Cloud. | 
**size** | **str** | Its size. &#x60;null&#x60;: no limit, on a machine of yours. | 
**slug** | **str** | The name other Instances on the same machine reach it by, unique in the workspace. | 
**sleep_when_idle** | **bool** | Whether it sleeps when nothing happens. | 
**error** | [**Problem**](Problem.md) | What is wrong. &#x60;null&#x60; when nothing is. | 
**created_at** | **datetime** | When it was launched. | 

## Example

```python
from uremot.models.instance import Instance

# TODO update the JSON string below
json = "{}"
# create an instance of Instance from a JSON string
instance_instance = Instance.from_json(json)
# print the JSON string representation of the object
print(Instance.to_json())

# convert the object into a dict
instance_dict = instance_instance.to_dict()
# create an instance of Instance from a dict
instance_from_dict = Instance.from_dict(instance_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


