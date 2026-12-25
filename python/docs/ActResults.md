# ActResults

What became of the actions.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**results** | [**List[ActionResult]**](ActionResult.md) | One for each action, in the same order. | 

## Example

```python
from uremot.models.act_results import ActResults

# TODO update the JSON string below
json = "{}"
# create an instance of ActResults from a JSON string
act_results_instance = ActResults.from_json(json)
# print the JSON string representation of the object
print(ActResults.to_json())

# convert the object into a dict
act_results_dict = act_results_instance.to_dict()
# create an instance of ActResults from a dict
act_results_from_dict = ActResults.from_dict(act_results_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


