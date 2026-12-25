# ConnectionPage

One page of connections.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[Connection]**](Connection.md) | The connections on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.connection_page import ConnectionPage

# TODO update the JSON string below
json = "{}"
# create an instance of ConnectionPage from a JSON string
connection_page_instance = ConnectionPage.from_json(json)
# print the JSON string representation of the object
print(ConnectionPage.to_json())

# convert the object into a dict
connection_page_dict = connection_page_instance.to_dict()
# create an instance of ConnectionPage from a dict
connection_page_from_dict = ConnectionPage.from_dict(connection_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


