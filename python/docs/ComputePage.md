# ComputePage

One page of machines.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[Compute]**](Compute.md) | The machines on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.compute_page import ComputePage

# TODO update the JSON string below
json = "{}"
# create an instance of ComputePage from a JSON string
compute_page_instance = ComputePage.from_json(json)
# print the JSON string representation of the object
print(ComputePage.to_json())

# convert the object into a dict
compute_page_dict = compute_page_instance.to_dict()
# create an instance of ComputePage from a dict
compute_page_from_dict = ComputePage.from_dict(compute_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


