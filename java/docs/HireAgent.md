

# HireAgent

The agent to hire.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**name** | **String** | What to call it. It must be free in your organization. |  |
|**instructions** | **String** | Its role: what it does, how, and for whom. Up to 64 KB. |  |
|**connection** | **String** | The name of the saved connection its model signs in with, from &#x60;connections.list&#x60;. |  |
|**idempotencyKey** | **String** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again within a day never does the action twice, and with other content it is refused. |  |
|**harness** | **String** | The program that runs it: &#x60;claude-code&#x60;, &#x60;codex&#x60; or &#x60;opencode&#x60;. Default: the one that fits the connection. |  [optional] |
|**model** | **String** | The model, as its provider names it. Default: the one the harness picks itself. A connection that runs on &#x60;opencode&#x60; needs it, unless it is one of Z.AI. |  [optional] |
|**effort** | **String** | How hard the model thinks before it acts, such as &#x60;low&#x60;, &#x60;medium&#x60;, &#x60;high&#x60; or &#x60;xhigh&#x60;. Each model has its own list. Default: the default of the model. |  [optional] |
|**desk** | [**DeskOptions**](DeskOptions.md) | Where its desk runs and what is on it. Default: UremotOS on Uremot Cloud, the smallest size. |  [optional] |



