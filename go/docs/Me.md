# Me

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | [**PartyKind**](PartyKind.md) | Who the key acts as: a service account or a personal key. | 
**Id** | **string** | Its id. The same one is in &#x60;hired_by&#x60; and &#x60;sender&#x60; for what this key does. | 
**Name** | **string** | Its name. | 
**Workspace** | [**MeWorkspace**](MeWorkspace.md) |  | 
**Scopes** | **[]string** | What the key may do. &#x60;:write&#x60; includes &#x60;:read&#x60;. | 

## Methods

### NewMe

`func NewMe(kind PartyKind, id string, name string, workspace MeWorkspace, scopes []string, ) *Me`

NewMe instantiates a new Me object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewMeWithDefaults

`func NewMeWithDefaults() *Me`

NewMeWithDefaults instantiates a new Me object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *Me) GetKind() PartyKind`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *Me) GetKindOk() (*PartyKind, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *Me) SetKind(v PartyKind)`

SetKind sets Kind field to given value.


### GetId

`func (o *Me) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Me) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Me) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *Me) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *Me) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *Me) SetName(v string)`

SetName sets Name field to given value.


### GetWorkspace

`func (o *Me) GetWorkspace() MeWorkspace`

GetWorkspace returns the Workspace field if non-nil, zero value otherwise.

### GetWorkspaceOk

`func (o *Me) GetWorkspaceOk() (*MeWorkspace, bool)`

GetWorkspaceOk returns a tuple with the Workspace field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWorkspace

`func (o *Me) SetWorkspace(v MeWorkspace)`

SetWorkspace sets Workspace field to given value.


### GetScopes

`func (o *Me) GetScopes() []string`

GetScopes returns the Scopes field if non-nil, zero value otherwise.

### GetScopesOk

`func (o *Me) GetScopesOk() (*[]string, bool)`

GetScopesOk returns a tuple with the Scopes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScopes

`func (o *Me) SetScopes(v []string)`

SetScopes sets Scopes field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


