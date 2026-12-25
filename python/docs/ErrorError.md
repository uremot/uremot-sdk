# ErrorError

What went wrong.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**code** | **str** | A fixed word for the cause, such as &#x60;missing_scope&#x60;. Decide on this in your code. New ones can appear. | 
**message** | **str** | What happened and what to do next, for people. It can change. | 
**retryable** | **bool** | Whether the same call can succeed later. The SDKs retry these for you. | 
**trace_id** | **str** | Give this to support. | 

## Example

```python
from uremot.models.error_error import ErrorError

# TODO update the JSON string below
json = "{}"
# create an instance of ErrorError from a JSON string
error_error_instance = ErrorError.from_json(json)
# print the JSON string representation of the object
print(ErrorError.to_json())

# convert the object into a dict
error_error_dict = error_error_instance.to_dict()
# create an instance of ErrorError from a dict
error_error_from_dict = ErrorError.from_dict(error_error_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


