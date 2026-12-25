# Message

A message between you and an agent. People in the workspace who look after the agent see it in Agents Chat.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **str** | The message&#39;s id. | 
**agent_id** | **str** | The agent it was sent to, or that sent it. | 
**sender** | [**Party**](Party.md) | Who wrote it. | 
**text** | **str** | The text, as Markdown. | 
**reply_to** | **str** | The message this one replies to: always the first one of its thread. | 
**created_at** | **datetime** | When it was sent. | 
**answer** | [**Answer**](Answer.md) | The answer of the agent. &#x60;null&#x60; on a message the agent wrote itself. | 
**error** | [**Problem**](Problem.md) | Why the agent has not started on it, for example because Uremot Cloud has no room. &#x60;null&#x60; when nothing is wrong. | 

## Example

```python
from uremot.models.message import Message

# TODO update the JSON string below
json = "{}"
# create an instance of Message from a JSON string
message_instance = Message.from_json(json)
# print the JSON string representation of the object
print(Message.to_json())

# convert the object into a dict
message_dict = message_instance.to_dict()
# create an instance of Message from a dict
message_from_dict = Message.from_dict(message_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


