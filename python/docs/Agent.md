# Agent

An AI that works on its own desk.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The agent&#39;s id. | 
**name** | **str** | Its name, unique in your organization. | 
**status** | [**AgentStatus**](AgentStatus.md) | Whether it still exists. | 
**state** | [**AgentState**](AgentState.md) | What it is doing. | 
**instructions** | **str** | Its role, in your words. | 
**connection** | **str** | The connection it signs in to its model with. | 
**harness** | **str** | The program that runs it, such as &#x60;claude-code&#x60;, &#x60;codex&#x60; or &#x60;opencode&#x60;. | 
**model** | **str** | Its model, as its provider names it. &#x60;null&#x60;: the harness picks one. | 
**effort** | **str** | How hard its model thinks, such as &#x60;high&#x60;. &#x60;null&#x60;: the default of the model. | 
**instance_id** | **str** | Its desk. Use it with &#x60;instances&#x60; and &#x60;desks&#x60;. | 
**hired_by** | [**Party**](Party.md) | Who hired it: you, or one of your agents. | 
**created_at** | **datetime** | When it was hired. | 
**retired_at** | **datetime** | When it was retired. | 

## Example

```python
from uremot.models.agent import Agent

# TODO update the JSON string below
json = "{}"
# create an instance of Agent from a JSON string
agent_instance = Agent.from_json(json)
# print the JSON string representation of the object
print(Agent.to_json())

# convert the object into a dict
agent_dict = agent_instance.to_dict()
# create an instance of Agent from a dict
agent_from_dict = Agent.from_dict(agent_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


