# RegionPage

One page of regions.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[Region]**](Region.md) | The regions on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.region_page import RegionPage

# TODO update the JSON string below
json = "{}"
# create an instance of RegionPage from a JSON string
region_page_instance = RegionPage.from_json(json)
# print the JSON string representation of the object
print(RegionPage.to_json())

# convert the object into a dict
region_page_dict = region_page_instance.to_dict()
# create an instance of RegionPage from a dict
region_page_from_dict = RegionPage.from_dict(region_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


