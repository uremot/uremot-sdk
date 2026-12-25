# RetireAgent

How to retire it.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**subagents** | **str** | What happens to agents this one hired. &#x60;keep&#x60;: they stay. &#x60;retire&#x60;: they are retired too. | [optional] [default to 'keep']

## Example

```python
from uremot.models.retire_agent import RetireAgent

# TODO update the JSON string below
json = "{}"
# create an instance of RetireAgent from a JSON string
retire_agent_instance = RetireAgent.from_json(json)
# print the JSON string representation of the object
print(RetireAgent.to_json())

# convert the object into a dict
retire_agent_dict = retire_agent_instance.to_dict()
# create an instance of RetireAgent from a dict
retire_agent_from_dict = RetireAgent.from_dict(retire_agent_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


