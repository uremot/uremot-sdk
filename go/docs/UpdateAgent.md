# UpdateAgent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | Pointer to **string** | A new name. | [optional] 
**Instructions** | Pointer to **string** | New instructions, in place of the old ones. Up to 64 KB. | [optional] 
**Connection** | Pointer to **string** | Another connection to sign in with, of the same provider. | [optional] 
**Model** | Pointer to **string** | Another model. | [optional] 
**Effort** | Pointer to **string** | How hard the model thinks before it acts, such as &#x60;low&#x60;, &#x60;medium&#x60;, &#x60;high&#x60; or &#x60;xhigh&#x60;. Each model has its own list. | [optional] 

## Methods

### NewUpdateAgent

`func NewUpdateAgent() *UpdateAgent`

NewUpdateAgent instantiates a new UpdateAgent object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewUpdateAgentWithDefaults

`func NewUpdateAgentWithDefaults() *UpdateAgent`

NewUpdateAgentWithDefaults instantiates a new UpdateAgent object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *UpdateAgent) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *UpdateAgent) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *UpdateAgent) SetName(v string)`

SetName sets Name field to given value.

### HasName

`func (o *UpdateAgent) HasName() bool`

HasName returns a boolean if a field has been set.

### GetInstructions

`func (o *UpdateAgent) GetInstructions() string`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *UpdateAgent) GetInstructionsOk() (*string, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *UpdateAgent) SetInstructions(v string)`

SetInstructions sets Instructions field to given value.

### HasInstructions

`func (o *UpdateAgent) HasInstructions() bool`

HasInstructions returns a boolean if a field has been set.

### GetConnection

`func (o *UpdateAgent) GetConnection() string`

GetConnection returns the Connection field if non-nil, zero value otherwise.

### GetConnectionOk

`func (o *UpdateAgent) GetConnectionOk() (*string, bool)`

GetConnectionOk returns a tuple with the Connection field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConnection

`func (o *UpdateAgent) SetConnection(v string)`

SetConnection sets Connection field to given value.

### HasConnection

`func (o *UpdateAgent) HasConnection() bool`

HasConnection returns a boolean if a field has been set.

### GetModel

`func (o *UpdateAgent) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *UpdateAgent) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *UpdateAgent) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *UpdateAgent) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetEffort

`func (o *UpdateAgent) GetEffort() string`

GetEffort returns the Effort field if non-nil, zero value otherwise.

### GetEffortOk

`func (o *UpdateAgent) GetEffortOk() (*string, bool)`

GetEffortOk returns a tuple with the Effort field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEffort

`func (o *UpdateAgent) SetEffort(v string)`

SetEffort sets Effort field to given value.

### HasEffort

`func (o *UpdateAgent) HasEffort() bool`

HasEffort returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


