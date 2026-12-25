# Compute

A machine of your own.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The machine&#39;s id. | 
**name** | **str** | Its name. | 
**online** | **bool** | Whether it is reachable now. Work for an offline machine waits for it. | 
**sizes** | **List[str]** | The sizes that fit on it, smallest first. | 

## Example

```python
from uremot.models.compute import Compute

# TODO update the JSON string below
json = "{}"
# create an instance of Compute from a JSON string
compute_instance = Compute.from_json(json)
# print the JSON string representation of the object
print(Compute.to_json())

# convert the object into a dict
compute_dict = compute_instance.to_dict()
# create an instance of Compute from a dict
compute_from_dict = Compute.from_dict(compute_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


