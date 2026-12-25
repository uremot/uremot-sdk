# AppVariantsInner

One variant of an App.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** | Its name. Use it as &#x60;variant&#x60;. | 

## Example

```python
from uremot.models.app_variants_inner import AppVariantsInner

# TODO update the JSON string below
json = "{}"
# create an instance of AppVariantsInner from a JSON string
app_variants_inner_instance = AppVariantsInner.from_json(json)
# print the JSON string representation of the object
print(AppVariantsInner.to_json())

# convert the object into a dict
app_variants_inner_dict = app_variants_inner_instance.to_dict()
# create an instance of AppVariantsInner from a dict
app_variants_inner_from_dict = AppVariantsInner.from_dict(app_variants_inner_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


