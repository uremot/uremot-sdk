# Scroll

Turns the wheel.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**x** | **int** | Pixels from the left of the screenshot. | [optional] 
**y** | **int** | Pixels from the top of the screenshot. | [optional] 
**direction** | **str** | Which way. | 
**amount** | **int** | How many steps of the wheel, 1 to 30. | 

## Example

```python
from uremot.models.scroll import Scroll

# TODO update the JSON string below
json = "{}"
# create an instance of Scroll from a JSON string
scroll_instance = Scroll.from_json(json)
# print the JSON string representation of the object
print(Scroll.to_json())

# convert the object into a dict
scroll_dict = scroll_instance.to_dict()
# create an instance of Scroll from a dict
scroll_from_dict = Scroll.from_dict(scroll_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


