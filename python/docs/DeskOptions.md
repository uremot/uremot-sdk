# DeskOptions

Where the desk runs and what is on it. Leave out what you do not need.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**app_id** | **str** | An App from &#x60;apps.list&#x60; whose &#x60;kind&#x60; is &#x60;desk&#x60;. Default: UremotOS. | [optional] 
**variant** | **str** | The name of one of the App&#39;s variants. Default: its first. | [optional] 
**region** | **str** | A region from &#x60;regions.list&#x60;. Default: your first one. Not together with &#x60;compute_id&#x60;. | [optional] 
**compute_id** | **str** | A machine of yours from &#x60;computes.list&#x60;, in place of Uremot Cloud. | [optional] 
**size** | **str** | A size from &#x60;regions.list&#x60; or &#x60;computes.list&#x60;. Default: the smallest on Uremot Cloud, no limit on a machine of yours. | [optional] 
**sleep_when_idle** | **bool** | Whether the desk sleeps when the agent has nothing to do and nobody watches. A message wakes it. Default: &#x60;true&#x60; on Uremot Cloud, &#x60;false&#x60; on a machine of yours. | [optional] 
**tailnet** | **bool** | Whether it joins the Tailscale network your organization linked, if any, where everything on that network can reach it. It cannot change later. Default: &#x60;true&#x60;. | [optional] 
**env** | **Dict[str, str]** | Environment variables with plain values. Anyone who can open the desk can read them; use &#x60;secrets&#x60; for the rest. | [optional] 
**secrets** | **Dict[str, str]** | Environment variables filled from saved variables: the name in the environment, then the name of the variable in Uremot. Never put a secret value here. | [optional] 

## Example

```python
from uremot.models.desk_options import DeskOptions

# TODO update the JSON string below
json = "{}"
# create an instance of DeskOptions from a JSON string
desk_options_instance = DeskOptions.from_json(json)
# print the JSON string representation of the object
print(DeskOptions.to_json())

# convert the object into a dict
desk_options_dict = desk_options_instance.to_dict()
# create an instance of DeskOptions from a dict
desk_options_from_dict = DeskOptions.from_dict(desk_options_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


