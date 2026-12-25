

# Agent

An AI that works on its own desk.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | The agent&#39;s id. |  |
|**name** | **String** | Its name, unique in your organization. |  |
|**status** | **AgentStatus** | Whether it still exists. |  |
|**state** | **AgentState** | What it is doing. |  |
|**instructions** | **String** | Its role, in your words. |  |
|**connection** | **String** | The connection it signs in to its model with. |  |
|**harness** | **String** | The program that runs it, such as &#x60;claude-code&#x60;, &#x60;codex&#x60; or &#x60;opencode&#x60;. |  |
|**model** | **String** | Its model, as its provider names it. &#x60;null&#x60;: the harness picks one. |  |
|**effort** | **String** | How hard its model thinks, such as &#x60;high&#x60;. &#x60;null&#x60;: the default of the model. |  |
|**instanceId** | **String** | Its desk. Use it with &#x60;instances&#x60; and &#x60;desks&#x60;. |  |
|**hiredBy** | [**Party**](Party.md) | Who hired it: you, or one of your agents. |  |
|**createdAt** | **OffsetDateTime** | When it was hired. |  |
|**retiredAt** | **OffsetDateTime** | When it was retired. |  |



