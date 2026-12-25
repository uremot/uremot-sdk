# ModelPage

One page of models.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[Model]**](Model.md) | The models on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.model_page import ModelPage

# TODO update the JSON string below
json = "{}"
# create an instance of ModelPage from a JSON string
model_page_instance = ModelPage.from_json(json)
# print the JSON string representation of the object
print(ModelPage.to_json())

# convert the object into a dict
model_page_dict = model_page_instance.to_dict()
# create an instance of ModelPage from a dict
model_page_from_dict = ModelPage.from_dict(model_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


