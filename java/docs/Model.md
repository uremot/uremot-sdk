

# Model

A model an agent can run, and how hard it can think.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Use it as &#x60;model&#x60; in a hire. On &#x60;opencode&#x60; it starts with the provider, and one key can list several: &#x60;zai-coding-plan/&#x60; is Z.AI&#39;s Coding Plan and &#x60;zai/&#x60; its pay-per-use API. Take the one your key is for. |  |
|**name** | **String** | Its name, for people. |  |
|**harness** | **String** | The harness that runs it, such as &#x60;claude-code&#x60;. A hire with this connection runs it unless it names another. |  |
|**efforts** | **List&lt;String&gt;** | The values &#x60;effort&#x60; takes with this model, as its harness lists them. Empty: it takes none. |  |
|**exactId** | **String** | The exact model a name that moves with each release, such as &#x60;opus&#x60;, runs now. Hire with this id to stay on one version. &#x60;null&#x60; when &#x60;id&#x60; is exact already. |  |



