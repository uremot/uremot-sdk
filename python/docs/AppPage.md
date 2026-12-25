# AppPage

One page of Apps.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[App]**](App.md) | The Apps on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.app_page import AppPage

# TODO update the JSON string below
json = "{}"
# create an instance of AppPage from a JSON string
app_page_instance = AppPage.from_json(json)
# print the JSON string representation of the object
print(AppPage.to_json())

# convert the object into a dict
app_page_dict = app_page_instance.to_dict()
# create an instance of AppPage from a dict
app_page_from_dict = AppPage.from_dict(app_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


