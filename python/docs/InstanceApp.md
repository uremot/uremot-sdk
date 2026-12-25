# InstanceApp

The App it runs.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The App&#39;s id. | 
**name** | **str** | The App&#39;s name. | 
**version** | **str** | The version it runs. | 

## Example

```python
from uremot.models.instance_app import InstanceApp

# TODO update the JSON string below
json = "{}"
# create an instance of InstanceApp from a JSON string
instance_app_instance = InstanceApp.from_json(json)
# print the JSON string representation of the object
print(InstanceApp.to_json())

# convert the object into a dict
instance_app_dict = instance_app_instance.to_dict()
# create an instance of InstanceApp from a dict
instance_app_from_dict = InstanceApp.from_dict(instance_app_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


