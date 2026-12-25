# Uremot.Model.Me
A key and what it may do.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **PartyKind** | Who the key acts as: a service account or a personal key. | 
**Id** | **string** | Its id. The same one is in &#x60;hired_by&#x60; and &#x60;sender&#x60; for what this key does. | 
**Name** | **string** | Its name. | 
**Workspace** | [**MeWorkspace**](MeWorkspace.md) |  | 
**Scopes** | **List&lt;string&gt;** | What the key may do. &#x60;:write&#x60; includes &#x60;:read&#x60;. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

