# Act

The actions to do.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**screen** | [**ActScreen**](ActScreen.md) |  | 
**actions** | [**List[Action]**](Action.md) | 1 to 16 actions, done in order. | 

## Example

```python
from uremot.models.act import Act

# TODO update the JSON string below
json = "{}"
# create an instance of Act from a JSON string
act_instance = Act.from_json(json)
# print the JSON string representation of the object
print(Act.to_json())

# convert the object into a dict
act_dict = act_instance.to_dict()
# create an instance of Act from a dict
act_from_dict = Act.from_dict(act_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


