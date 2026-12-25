# RightClick

Clicks the right button. Give `x` and `y` together. Without them it clicks where the pointer is.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**x** | **int** | Pixels from the left of the screenshot. | [optional] 
**y** | **int** | Pixels from the top of the screenshot. | [optional] 
**modifiers** | **str** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 

## Example

```python
from uremot.models.right_click import RightClick

# TODO update the JSON string below
json = "{}"
# create an instance of RightClick from a JSON string
right_click_instance = RightClick.from_json(json)
# print the JSON string representation of the object
print(RightClick.to_json())

# convert the object into a dict
right_click_dict = right_click_instance.to_dict()
# create an instance of RightClick from a dict
right_click_from_dict = RightClick.from_dict(right_click_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


