# App

Something you can launch.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The App&#39;s id. | 
**name** | **str** | Its name. | 
**kind** | [**InstanceKind**](InstanceKind.md) | What it starts: a desk or a service. | 
**publisher** | **str** | Who made it. | 
**version** | **str** | Its newest version. | 
**description** | **str** | What it is for. | 
**runs_on_cloud** | **bool** | Whether it can run on Uremot Cloud. If not, it needs a machine of yours. | 
**variants** | [**List[AppVariantsInner]**](AppVariantsInner.md) | Its variants. Most Apps have one. | 

## Example

```python
from uremot.models.app import App

# TODO update the JSON string below
json = "{}"
# create an instance of App from a JSON string
app_instance = App.from_json(json)
# print the JSON string representation of the object
print(App.to_json())

# convert the object into a dict
app_dict = app_instance.to_dict()
# create an instance of App from a dict
app_from_dict = App.from_dict(app_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


