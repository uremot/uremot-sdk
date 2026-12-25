# Model

A model an agent can run, and how hard it can think.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | Use it as &#x60;model&#x60; in a hire. | 
**name** | **str** | Its name, for people. | 
**harness** | **str** | The harness that runs it, such as &#x60;claude-code&#x60;. A hire with this connection runs it unless it names another. | 
**efforts** | **List[str]** | The values &#x60;effort&#x60; takes with this model, as its harness lists them. Empty: it takes none. | 
**exact_id** | **str** | The exact model a name that moves with each release, such as &#x60;opus&#x60;, runs now. Hire with this id to stay on one version. &#x60;null&#x60; when &#x60;id&#x60; is exact already. | 

## Example

```python
from uremot.models.model import Model

# TODO update the JSON string below
json = "{}"
# create an instance of Model from a JSON string
model_instance = Model.from_json(json)
# print the JSON string representation of the object
print(Model.to_json())

# convert the object into a dict
model_dict = model_instance.to_dict()
# create an instance of Model from a dict
model_from_dict = Model.from_dict(model_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


