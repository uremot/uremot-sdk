# TypeText

Types text as if on the keyboard.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **str** | The kind of action. | 
**text** | **str** | The text to type. Up to 1 KB for all of the call. | 

## Example

```python
from uremot.models.type_text import TypeText

# TODO update the JSON string below
json = "{}"
# create an instance of TypeText from a JSON string
type_text_instance = TypeText.from_json(json)
# print the JSON string representation of the object
print(TypeText.to_json())

# convert the object into a dict
type_text_dict = type_text_instance.to_dict()
# create an instance of TypeText from a dict
type_text_from_dict = TypeText.from_dict(type_text_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


