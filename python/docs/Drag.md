# Drag

Presses the left button, moves along a path and lets go.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**path** | [**List[DragPathInner]**](DragPathInner.md) | 2 to 64 points, first to last. | 
**modifiers** | **str** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 

## Example

```python
from uremot.models.drag import Drag

# TODO update the JSON string below
json = "{}"
# create an instance of Drag from a JSON string
drag_instance = Drag.from_json(json)
# print the JSON string representation of the object
print(Drag.to_json())

# convert the object into a dict
drag_dict = drag_instance.to_dict()
# create an instance of Drag from a dict
drag_from_dict = Drag.from_dict(drag_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


