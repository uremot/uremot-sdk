

# DeskOptions

Where the desk runs and what is on it. Leave out what you do not need.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**appId** | **String** | An App from &#x60;apps.list&#x60; whose &#x60;kind&#x60; is &#x60;desk&#x60;. Default: UremotOS. |  [optional] |
|**variant** | **String** | The name of one of the App&#39;s variants. Default: its first. |  [optional] |
|**region** | **String** | A region from &#x60;regions.list&#x60;. Default: your first one. Not together with &#x60;compute_id&#x60;. |  [optional] |
|**computeId** | **String** | A machine of yours from &#x60;computes.list&#x60;, in place of Uremot Cloud. |  [optional] |
|**size** | **String** | A size from &#x60;regions.list&#x60; or &#x60;computes.list&#x60;. Default: the smallest on Uremot Cloud, no limit on a machine of yours. |  [optional] |
|**sleepWhenIdle** | **Boolean** | Whether the desk sleeps when the agent has nothing to do and nobody watches. A message wakes it. Default: &#x60;true&#x60; on Uremot Cloud, &#x60;false&#x60; on a machine of yours. |  [optional] |
|**tailnet** | **Boolean** | Whether it joins the Tailscale network your organization linked, if any, where everything on that network can reach it. It cannot change later. Default: &#x60;true&#x60;. |  [optional] |
|**env** | **Map&lt;String, String&gt;** | Environment variables with plain values. Anyone who can open the desk can read them; use &#x60;secrets&#x60; for the rest. |  [optional] |
|**secrets** | **Map&lt;String, String&gt;** | Environment variables filled from saved variables: the name in the environment, then the name of the variable in Uremot. Never put a secret value here. |  [optional] |



