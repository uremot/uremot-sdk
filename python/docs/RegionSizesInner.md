# RegionSizesInner

A size.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** | Its name, such as &#x60;small&#x60;. | 
**vcpus** | **int** | Its processor cores. | 
**memory_gb** | **float** | Its memory in GB. | 
**disk_gb** | **int** | Its disk in GB. | 

## Example

```python
from uremot.models.region_sizes_inner import RegionSizesInner

# TODO update the JSON string below
json = "{}"
# create an instance of RegionSizesInner from a JSON string
region_sizes_inner_instance = RegionSizesInner.from_json(json)
# print the JSON string representation of the object
print(RegionSizesInner.to_json())

# convert the object into a dict
region_sizes_inner_dict = region_sizes_inner_instance.to_dict()
# create an instance of RegionSizesInner from a dict
region_sizes_inner_from_dict = RegionSizesInner.from_dict(region_sizes_inner_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


