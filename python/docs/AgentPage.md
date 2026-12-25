# AgentPage

One page of agents.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[Agent]**](Agent.md) | The agents on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.agent_page import AgentPage

# TODO update the JSON string below
json = "{}"
# create an instance of AgentPage from a JSON string
agent_page_instance = AgentPage.from_json(json)
# print the JSON string representation of the object
print(AgentPage.to_json())

# convert the object into a dict
agent_page_dict = agent_page_instance.to_dict()
# create an instance of AgentPage from a dict
agent_page_from_dict = AgentPage.from_dict(agent_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


