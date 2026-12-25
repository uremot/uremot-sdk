

# Answer

What the agent answered. This is the agent's own word: check what matters before you act on it.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**state** | **AnswerState** | How far the answer is. |  |
|**result** | **Object** | The JSON the agent answered with, up to 32 KB. It has the shape of your &#x60;result_schema&#x60; if you gave one. Left out when there is none, and in &#x60;messages.list&#x60;: read it with &#x60;messages.get&#x60;. |  [optional] |
|**note** | **String** | A short note from the agent. |  |
|**ref** | **URI** | A link to the work, such as a pull request. |  |
|**reason** | **String** | A fixed word for why no answer will come, such as &#x60;agent_retired&#x60;. New ones can appear. |  |
|**updatedAt** | **OffsetDateTime** | When the answer last changed. |  |



