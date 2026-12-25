# Connection

A saved sign-in or value your agents can use.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **str** | Its name. Use it for &#x60;connection&#x60; and in &#x60;secrets&#x60;. | 
**kind** | [**ConnectionKind**](ConnectionKind.md) | What it is. | 
**provider** | **str** | Whose it is, such as &#x60;anthropic&#x60;. &#x60;null&#x60; for a variable. | 

## Example

```python
from uremot.models.connection import Connection

# TODO update the JSON string below
json = "{}"
# create an instance of Connection from a JSON string
connection_instance = Connection.from_json(json)
# print the JSON string representation of the object
print(Connection.to_json())

# convert the object into a dict
connection_dict = connection_instance.to_dict()
# create an instance of Connection from a dict
connection_from_dict = Connection.from_dict(connection_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


