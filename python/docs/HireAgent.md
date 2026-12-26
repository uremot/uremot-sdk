# HireAgent

The agent to hire.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** | What to call it. It must be free in your organization. | 
**instructions** | **str** | Its role: what it does, how, and for whom. Up to 64 KB. | 
**connection** | **str** | The name of the saved connection its model signs in with, from &#x60;connections.list&#x60;. | 
**idempotency_key** | **str** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again within a day never does the action twice, and with other content it is refused. | 
**harness** | **str** | The program that runs it: &#x60;claude-code&#x60;, &#x60;codex&#x60; or &#x60;opencode&#x60;. Default: the one that fits the connection. | [optional] 
**model** | **str** | The model, as its provider names it. Default: the one the harness picks itself. A connection that runs on &#x60;opencode&#x60; needs it, unless it is one of Z.AI. | [optional] 
**effort** | **str** | How hard the model thinks before it acts, such as &#x60;low&#x60;, &#x60;medium&#x60;, &#x60;high&#x60; or &#x60;xhigh&#x60;. Each model has its own list. Default: the default of the model. | [optional] 
**desk** | [**DeskOptions**](DeskOptions.md) | Where its desk runs and what is on it. Default: UremotOS on Uremot Cloud, the smallest size. | [optional] 

## Example

```python
from uremot.models.hire_agent import HireAgent

# TODO update the JSON string below
json = "{}"
# create an instance of HireAgent from a JSON string
hire_agent_instance = HireAgent.from_json(json)
# print the JSON string representation of the object
print(HireAgent.to_json())

# convert the object into a dict
hire_agent_dict = hire_agent_instance.to_dict()
# create an instance of HireAgent from a dict
hire_agent_from_dict = HireAgent.from_dict(hire_agent_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


