# TakeScreenshot

The kind of picture.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**format** | [**ImageFormat**](ImageFormat.md) | The format of the picture. Default: &#x60;jpeg&#x60;. | [optional] 

## Example

```python
from uremot.models.take_screenshot import TakeScreenshot

# TODO update the JSON string below
json = "{}"
# create an instance of TakeScreenshot from a JSON string
take_screenshot_instance = TakeScreenshot.from_json(json)
# print the JSON string representation of the object
print(TakeScreenshot.to_json())

# convert the object into a dict
take_screenshot_dict = take_screenshot_instance.to_dict()
# create an instance of TakeScreenshot from a dict
take_screenshot_from_dict = TakeScreenshot.from_dict(take_screenshot_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


