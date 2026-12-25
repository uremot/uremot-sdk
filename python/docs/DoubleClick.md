# DoubleClick

Clicks the left button twice. Give `x` and `y` together. Without them it clicks where the pointer is.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**x** | **int** | Pixels from the left of the screenshot. | [optional] 
**y** | **int** | Pixels from the top of the screenshot. | [optional] 
**modifiers** | **str** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 

## Example

```python
from uremot.models.double_click import DoubleClick

# TODO update the JSON string below
json = "{}"
# create an instance of DoubleClick from a JSON string
double_click_instance = DoubleClick.from_json(json)
# print the JSON string representation of the object
print(DoubleClick.to_json())

# convert the object into a dict
double_click_dict = double_click_instance.to_dict()
# create an instance of DoubleClick from a dict
double_click_from_dict = DoubleClick.from_dict(double_click_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


