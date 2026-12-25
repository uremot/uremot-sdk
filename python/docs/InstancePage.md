# InstancePage

One page of Instances.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[Instance]**](Instance.md) | The Instances on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.instance_page import InstancePage

# TODO update the JSON string below
json = "{}"
# create an instance of InstancePage from a JSON string
instance_page_instance = InstancePage.from_json(json)
# print the JSON string representation of the object
print(InstancePage.to_json())

# convert the object into a dict
instance_page_dict = instance_page_instance.to_dict()
# create an instance of InstancePage from a dict
instance_page_from_dict = InstancePage.from_dict(instance_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


