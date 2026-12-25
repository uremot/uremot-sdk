# Action

One thing to do on a desk. `kind` says which.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**x** | **int** | Pixels from the left of the screenshot. | 
**y** | **int** | Pixels from the top of the screenshot. | 
**modifiers** | **str** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 
**path** | [**List[DragPathInner]**](DragPathInner.md) | 2 to 64 points, first to last. | 
**direction** | **str** | Which way. | 
**amount** | **int** | How many steps of the wheel, 1 to 30. | 
**text** | **str** | The text. Up to 64 KB for all of the call. | 
**chord** | **str** | Such as &#x60;Enter&#x60;, &#x60;ctrl+c&#x60; or &#x60;alt+Tab&#x60;. | 
**repeat** | **int** | How many times, 1 to 100. | [optional] [default to 1]

## Example

```python
from uremot.models.action import Action

# TODO update the JSON string below
json = "{}"
# create an instance of Action from a JSON string
action_instance = Action.from_json(json)
# print the JSON string representation of the object
print(Action.to_json())

# convert the object into a dict
action_dict = action_instance.to_dict()
# create an instance of Action from a dict
action_from_dict = Action.from_dict(action_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


