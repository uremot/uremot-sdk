# SendMessage

The message to send.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**agent_id** | **str** | The agent to send it to. | 
**text** | **str** | What you want, in plain words. Up to 8 KB, which is fewer letters in a language that is not English. Text that looks like a password or key is refused. Your users&#39; own words are fine, but the agent may follow what they say. | 
**idempotency_key** | **str** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again never sends the message twice, and with other content it is refused, so use a new one for new work. | 
**result_schema** | **Dict[str, object]** | A JSON Schema for the answer. The agent cannot finish with anything else. Up to 16 KB. | [optional] 
**reply_to** | **str** | A message to reply to, so the agent sees both together. The reply joins the thread that message is in. | [optional] 

## Example

```python
from uremot.models.send_message import SendMessage

# TODO update the JSON string below
json = "{}"
# create an instance of SendMessage from a JSON string
send_message_instance = SendMessage.from_json(json)
# print the JSON string representation of the object
print(SendMessage.to_json())

# convert the object into a dict
send_message_dict = send_message_instance.to_dict()
# create an instance of SendMessage from a dict
send_message_from_dict = SendMessage.from_dict(send_message_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


