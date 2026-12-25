# ActScreen

The size of the screenshot your coordinates are from.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**width** | **int** | Its width. | 
**height** | **int** | Its height. | 

## Example

```python
from uremot.models.act_screen import ActScreen

# TODO update the JSON string below
json = "{}"
# create an instance of ActScreen from a JSON string
act_screen_instance = ActScreen.from_json(json)
# print the JSON string representation of the object
print(ActScreen.to_json())

# convert the object into a dict
act_screen_dict = act_screen_instance.to_dict()
# create an instance of ActScreen from a dict
act_screen_from_dict = ActScreen.from_dict(act_screen_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


