# DeskOptions

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**app_id** | Option<**String**> | An App from `apps.list` whose `kind` is `desk`. Default: UremotOS. | [optional]
**variant** | Option<**String**> | The name of one of the App's variants. Default: its first. | [optional]
**region** | Option<**String**> | A region from `regions.list`. Default: your first one. Not together with `compute_id`. | [optional]
**compute_id** | Option<**String**> | A machine of yours from `computes.list`, in place of Uremot Cloud. | [optional]
**size** | Option<**String**> | A size from `regions.list` or `computes.list`. Default: the smallest on Uremot Cloud, no limit on a machine of yours. | [optional]
**sleep_when_idle** | Option<**bool**> | Whether the desk sleeps when the agent has nothing to do and nobody watches. A message wakes it. Default: `true` on Uremot Cloud, `false` on a machine of yours. | [optional]
**tailnet** | Option<**bool**> | Whether it joins the Tailscale network your organization linked, if any, where everything on that network can reach it. It cannot change later. Default: `true`. | [optional]
**env** | Option<**std::collections::HashMap<String, String>**> | Environment variables with plain values. Anyone who can open the desk can read them; use `secrets` for the rest. | [optional]
**secrets** | Option<**std::collections::HashMap<String, String>**> | Environment variables filled from saved variables: the name in the environment, then the name of the variable in Uremot. Never put a secret value here. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


