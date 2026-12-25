# Me

A key and what it may do.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | [**PartyKind**](PartyKind.md) | Who the key acts as: a service account or a personal key. | 
**id** | **str** | Its id. The same one is in &#x60;hired_by&#x60; and &#x60;sender&#x60; for what this key does. | 
**name** | **str** | Its name. | 
**workspace** | [**MeWorkspace**](MeWorkspace.md) |  | 
**scopes** | **List[str]** | What the key may do. &#x60;:write&#x60; includes &#x60;:read&#x60;. | 

## Example

```python
from uremot.models.me import Me

# TODO update the JSON string below
json = "{}"
# create an instance of Me from a JSON string
me_instance = Me.from_json(json)
# print the JSON string representation of the object
print(Me.to_json())

# convert the object into a dict
me_dict = me_instance.to_dict()
# create an instance of Me from a dict
me_from_dict = Me.from_dict(me_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


