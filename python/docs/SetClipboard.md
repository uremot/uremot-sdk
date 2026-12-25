# SetClipboard

Puts text on the clipboard.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**text** | **str** | The text. Up to 64 KB for all of the call. | 

## Example

```python
from uremot.models.set_clipboard import SetClipboard

# TODO update the JSON string below
json = "{}"
# create an instance of SetClipboard from a JSON string
set_clipboard_instance = SetClipboard.from_json(json)
# print the JSON string representation of the object
print(SetClipboard.to_json())

# convert the object into a dict
set_clipboard_dict = set_clipboard_instance.to_dict()
# create an instance of SetClipboard from a dict
set_clipboard_from_dict = SetClipboard.from_dict(set_clipboard_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


