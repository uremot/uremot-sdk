# LaunchInstance

What to launch.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** | What to call it. | 
**app_id** | **str** | An App from &#x60;apps.list&#x60;. | 
**idempotency_key** | **str** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again within a day never does the action twice, and with other content it is refused. | 
**variant** | **str** | The name of one of the App&#39;s variants. Default: its first. | [optional] 
**region** | **str** | A region from &#x60;regions.list&#x60;, for a desk on Uremot Cloud. Default: your first one. | [optional] 
**compute_id** | **str** | A machine of yours from &#x60;computes.list&#x60;. A service needs one. | [optional] 
**size** | **str** | A size from &#x60;regions.list&#x60; or &#x60;computes.list&#x60;. Default: the smallest on Uremot Cloud, no limit on a machine of yours. | [optional] 
**slug** | **str** | A name other Instances on the same machine reach it by. It must be free in the workspace. Default: made from &#x60;name&#x60;. | [optional] 
**sleep_when_idle** | **bool** | Whether a desk sleeps when nobody uses it. Default: &#x60;true&#x60; on Uremot Cloud, &#x60;false&#x60; on a machine of yours. | [optional] 
**tailnet** | **bool** | Whether it joins the Tailscale network your organization linked, if any, where everything on that network can reach it. It cannot change later. Default: &#x60;true&#x60;. Send &#x60;false&#x60; for a service without a password. | [optional] 
**env** | **Dict[str, str]** | Environment variables with plain values. Anyone who can open the desk can read them; use &#x60;secrets&#x60; for the rest. | [optional] 
**secrets** | **Dict[str, str]** | Environment variables filled from saved variables: the name in the environment, then the name of the variable in Uremot. Never put a secret value here. | [optional] 

## Example

```python
from uremot.models.launch_instance import LaunchInstance

# TODO update the JSON string below
json = "{}"
# create an instance of LaunchInstance from a JSON string
launch_instance_instance = LaunchInstance.from_json(json)
# print the JSON string representation of the object
print(LaunchInstance.to_json())

# convert the object into a dict
launch_instance_dict = launch_instance_instance.to_dict()
# create an instance of LaunchInstance from a dict
launch_instance_from_dict = LaunchInstance.from_dict(launch_instance_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


