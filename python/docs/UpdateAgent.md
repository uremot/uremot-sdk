# UpdateAgent

The fields to change.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** | A new name. | [optional] 
**instructions** | **str** | New instructions, in place of the old ones. Up to 64 KB. | [optional] 
**connection** | **str** | Another connection to sign in with, of the same provider. | [optional] 
**model** | **str** | Another model. | [optional] 
**effort** | **str** | How hard the model thinks before it acts, such as &#x60;low&#x60;, &#x60;medium&#x60;, &#x60;high&#x60; or &#x60;xhigh&#x60;. Each model has its own list. | [optional] 

## Example

```python
from uremot.models.update_agent import UpdateAgent

# TODO update the JSON string below
json = "{}"
# create an instance of UpdateAgent from a JSON string
update_agent_instance = UpdateAgent.from_json(json)
# print the JSON string representation of the object
print(UpdateAgent.to_json())

# convert the object into a dict
update_agent_dict = update_agent_instance.to_dict()
# create an instance of UpdateAgent from a dict
update_agent_from_dict = UpdateAgent.from_dict(update_agent_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


