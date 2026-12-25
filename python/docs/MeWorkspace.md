# MeWorkspace

The workspace the key works in. A key works in one.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The workspace&#39;s id. | 
**name** | **str** | The workspace&#39;s name. | 

## Example

```python
from uremot.models.me_workspace import MeWorkspace

# TODO update the JSON string below
json = "{}"
# create an instance of MeWorkspace from a JSON string
me_workspace_instance = MeWorkspace.from_json(json)
# print the JSON string representation of the object
print(MeWorkspace.to_json())

# convert the object into a dict
me_workspace_dict = me_workspace_instance.to_dict()
# create an instance of MeWorkspace from a dict
me_workspace_from_dict = MeWorkspace.from_dict(me_workspace_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


