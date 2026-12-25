# Me

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | [**models::PartyKind**](PartyKind.md) | Who the key acts as: a service account or a personal key. | 
**id** | **String** | Its id. The same one is in `hired_by` and `sender` for what this key does. | 
**name** | **String** | Its name. | 
**workspace** | [**models::MeWorkspace**](MeWorkspace.md) |  | 
**scopes** | **Vec<String>** | What the key may do. `:write` includes `:read`. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


