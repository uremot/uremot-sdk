# MouseMove

Moves the pointer.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**x** | **int** | Pixels from the left of the screenshot. | 
**y** | **int** | Pixels from the top of the screenshot. | 

## Example

```python
from uremot.models.mouse_move import MouseMove

# TODO update the JSON string below
json = "{}"
# create an instance of MouseMove from a JSON string
mouse_move_instance = MouseMove.from_json(json)
# print the JSON string representation of the object
print(MouseMove.to_json())

# convert the object into a dict
mouse_move_dict = mouse_move_instance.to_dict()
# create an instance of MouseMove from a dict
mouse_move_from_dict = MouseMove.from_dict(mouse_move_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


