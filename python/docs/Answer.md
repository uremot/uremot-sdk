# Answer

What the agent answered. This is the agent's own word: check what matters before you act on it.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**state** | [**AnswerState**](AnswerState.md) | How far the answer is. | 
**result** | **object** | The JSON the agent answered with, up to 32 KB. It has the shape of your &#x60;result_schema&#x60; if you gave one. Left out when there is none, and in &#x60;messages.list&#x60;: read it with &#x60;messages.get&#x60;. | [optional] 
**note** | **str** | A short note from the agent. | 
**ref** | **str** | A link to the work, such as a pull request. | 
**reason** | **str** | A fixed word for why no answer will come, such as &#x60;agent_retired&#x60;. New ones can appear. | 
**updated_at** | **datetime** | When the answer last changed. | 

## Example

```python
from uremot.models.answer import Answer

# TODO update the JSON string below
json = "{}"
# create an instance of Answer from a JSON string
answer_instance = Answer.from_json(json)
# print the JSON string representation of the object
print(Answer.to_json())

# convert the object into a dict
answer_dict = answer_instance.to_dict()
# create an instance of Answer from a dict
answer_from_dict = Answer.from_dict(answer_dict)
```
[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


