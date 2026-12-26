# LaunchInstance

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | What to call it. | 
**app_id** | **String** | An App from `apps.list`. | 
**idempotency_key** | **String** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again within a day never does the action twice, and with other content it is refused. | 
**variant** | Option<**String**> | The name of one of the App's variants. Default: its first. | [optional]
**region** | Option<**String**> | A region from `regions.list`, for a desk on Uremot Cloud. Default: your first one. | [optional]
**compute_id** | Option<**String**> | A machine of yours from `computes.list`. A service needs one. | [optional]
**size** | Option<**String**> | A size from `regions.list` or `computes.list`. Default: the smallest on Uremot Cloud, no limit on a machine of yours. | [optional]
**slug** | Option<**String**> | A name other Instances on the same machine reach it by. It must be free in the workspace. Default: made from `name`. | [optional]
**sleep_when_idle** | Option<**bool**> | Whether a desk sleeps when nobody uses it. Default: `true` on Uremot Cloud, `false` on a machine of yours. | [optional]
**tailnet** | Option<**bool**> | Whether it joins the Tailscale network your organization linked, if any, where everything on that network can reach it. It cannot change later. Default: `true`. Send `false` for a service without a password. | [optional]
**env** | Option<**std::collections::HashMap<String, String>**> | Environment variables with plain values. Anyone who can open the desk can read them; use `secrets` for the rest. | [optional]
**secrets** | Option<**std::collections::HashMap<String, String>**> | Environment variables filled from saved variables: the name in the environment, then the name of the variable in Uremot. Never put a secret value here. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


