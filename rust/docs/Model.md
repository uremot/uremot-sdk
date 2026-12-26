# Model

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Use it as `model` in a hire. On `opencode` it starts with the provider, and one key can list several: `zai-coding-plan/` is Z.AI's Coding Plan and `zai/` its pay-per-use API. Take the one your key is for. | 
**name** | **String** | Its name, for people. | 
**harness** | **String** | The harness that runs it, such as `claude-code`. A hire with this connection runs it unless it names another. | 
**efforts** | **Vec<String>** | The values `effort` takes with this model, as its harness lists them. Empty: it takes none. | 
**exact_id** | Option<**String**> | The exact model a name that moves with each release, such as `opus`, runs now. Hire with this id to stay on one version. `null` when `id` is exact already. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


