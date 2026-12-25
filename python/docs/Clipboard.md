# Clipboard

What is on the clipboard.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**text** | **str** | The text. Empty when nothing was copied. | 

## Example

```python
from uremot.models.clipboard import Clipboard

# TODO update the JSON string below
json = "{}"
# create an instance of Clipboard from a JSON string
clipboard_instance = Clipboard.from_json(json)
# print the JSON string representation of the object
print(Clipboard.to_json())

# convert the object into a dict
clipboard_dict = clipboard_instance.to_dict()
# create an instance of Clipboard from a dict
clipboard_from_dict = Clipboard.from_dict(clipboard_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


