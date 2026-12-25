# ActionResult

What became of one action.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**outcome** | [**ActionOutcome**](ActionOutcome.md) | What became of it. | 
**error** | [**Problem**](Problem.md) | Why it failed. &#x60;null&#x60; when it did not. | 

## Example

```python
from uremot.models.action_result import ActionResult

# TODO update the JSON string below
json = "{}"
# create an instance of ActionResult from a JSON string
action_result_instance = ActionResult.from_json(json)
# print the JSON string representation of the object
print(ActionResult.to_json())

# convert the object into a dict
action_result_dict = action_result_instance.to_dict()
# create an instance of ActionResult from a dict
action_result_from_dict = ActionResult.from_dict(action_result_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


