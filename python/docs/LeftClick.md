# LeftClick

Clicks the left button. Give `x` and `y` together. Without them it clicks where the pointer is.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**x** | **int** | Pixels from the left of the screenshot. | [optional] 
**y** | **int** | Pixels from the top of the screenshot. | [optional] 
**modifiers** | **str** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 

## Example

```python
from uremot.models.left_click import LeftClick

# TODO update the JSON string below
json = "{}"
# create an instance of LeftClick from a JSON string
left_click_instance = LeftClick.from_json(json)
# print the JSON string representation of the object
print(LeftClick.to_json())

# convert the object into a dict
left_click_dict = left_click_instance.to_dict()
# create an instance of LeftClick from a dict
left_click_from_dict = LeftClick.from_dict(left_click_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


