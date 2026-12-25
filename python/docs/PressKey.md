# PressKey

Presses a key or a combination.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**chord** | **str** | Such as &#x60;Enter&#x60;, &#x60;ctrl+c&#x60; or &#x60;alt+Tab&#x60;. | 
**repeat** | **int** | How many times, 1 to 100. | [optional] [default to 1]

## Example

```python
from uremot.models.press_key import PressKey

# TODO update the JSON string below
json = "{}"
# create an instance of PressKey from a JSON string
press_key_instance = PressKey.from_json(json)
# print the JSON string representation of the object
print(PressKey.to_json())

# convert the object into a dict
press_key_dict = press_key_instance.to_dict()
# create an instance of PressKey from a dict
press_key_from_dict = PressKey.from_dict(press_key_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


