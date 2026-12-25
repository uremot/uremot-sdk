

# Message

A message between you and an agent. People in the workspace who look after the agent see it in Agents Chat.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | The message&#39;s id. |  |
|**agentId** | **String** | The agent it was sent to, or that sent it. |  |
|**sender** | [**Party**](Party.md) | Who wrote it. |  |
|**text** | **String** | The text, as Markdown. |  |
|**replyTo** | **String** | The message this one replies to: always the first one of its thread. |  |
|**createdAt** | **OffsetDateTime** | When it was sent. |  |
|**answer** | [**Answer**](Answer.md) | The answer of the agent. &#x60;null&#x60; on a message the agent wrote itself. |  |
|**error** | [**Problem**](Problem.md) | Why the agent has not started on it, for example because Uremot Cloud has no room. &#x60;null&#x60; when nothing is wrong. |  |



