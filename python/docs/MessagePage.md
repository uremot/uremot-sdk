# MessagePage

One page of messages.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**items** | [**List[Message]**](Message.md) | The messages on this page. | 
**next_cursor** | **str** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Example

```python
from uremot.models.message_page import MessagePage

# TODO update the JSON string below
json = "{}"
# create an instance of MessagePage from a JSON string
message_page_instance = MessagePage.from_json(json)
# print the JSON string representation of the object
print(MessagePage.to_json())

# convert the object into a dict
message_page_dict = message_page_instance.to_dict()
# create an instance of MessagePage from a dict
message_page_from_dict = MessagePage.from_dict(message_page_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


