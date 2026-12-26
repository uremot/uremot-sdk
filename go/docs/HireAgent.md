# HireAgent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** | What to call it. It must be free in your organization. | 
**Instructions** | **string** | Its role: what it does, how, and for whom. Up to 64 KB. | 
**Connection** | **string** | The name of the saved connection its model signs in with, from &#x60;connections.list&#x60;. | 
**IdempotencyKey** | **string** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again within a day never does the action twice, and with other content it is refused. | 
**Harness** | Pointer to **string** | The program that runs it: &#x60;claude-code&#x60;, &#x60;codex&#x60; or &#x60;opencode&#x60;. Default: the one that fits the connection. | [optional] 
**Model** | Pointer to **string** | The model, as its provider names it. Default: the one the harness picks itself. A connection that runs on &#x60;opencode&#x60; needs it, unless it is one of Z.AI. | [optional] 
**Effort** | Pointer to **string** | How hard the model thinks before it acts, such as &#x60;low&#x60;, &#x60;medium&#x60;, &#x60;high&#x60; or &#x60;xhigh&#x60;. Each model has its own list. Default: the default of the model. | [optional] 
**Desk** | Pointer to [**DeskOptions**](DeskOptions.md) | Where its desk runs and what is on it. Default: UremotOS on Uremot Cloud, the smallest size. | [optional] 

## Methods

### NewHireAgent

`func NewHireAgent(name string, instructions string, connection string, idempotencyKey string, ) *HireAgent`

NewHireAgent instantiates a new HireAgent object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewHireAgentWithDefaults

`func NewHireAgentWithDefaults() *HireAgent`

NewHireAgentWithDefaults instantiates a new HireAgent object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *HireAgent) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *HireAgent) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *HireAgent) SetName(v string)`

SetName sets Name field to given value.


### GetInstructions

`func (o *HireAgent) GetInstructions() string`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *HireAgent) GetInstructionsOk() (*string, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *HireAgent) SetInstructions(v string)`

SetInstructions sets Instructions field to given value.


### GetConnection

`func (o *HireAgent) GetConnection() string`

GetConnection returns the Connection field if non-nil, zero value otherwise.

### GetConnectionOk

`func (o *HireAgent) GetConnectionOk() (*string, bool)`

GetConnectionOk returns a tuple with the Connection field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConnection

`func (o *HireAgent) SetConnection(v string)`

SetConnection sets Connection field to given value.


### GetIdempotencyKey

`func (o *HireAgent) GetIdempotencyKey() string`

GetIdempotencyKey returns the IdempotencyKey field if non-nil, zero value otherwise.

### GetIdempotencyKeyOk

`func (o *HireAgent) GetIdempotencyKeyOk() (*string, bool)`

GetIdempotencyKeyOk returns a tuple with the IdempotencyKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIdempotencyKey

`func (o *HireAgent) SetIdempotencyKey(v string)`

SetIdempotencyKey sets IdempotencyKey field to given value.


### GetHarness

`func (o *HireAgent) GetHarness() string`

GetHarness returns the Harness field if non-nil, zero value otherwise.

### GetHarnessOk

`func (o *HireAgent) GetHarnessOk() (*string, bool)`

GetHarnessOk returns a tuple with the Harness field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHarness

`func (o *HireAgent) SetHarness(v string)`

SetHarness sets Harness field to given value.

### HasHarness

`func (o *HireAgent) HasHarness() bool`

HasHarness returns a boolean if a field has been set.

### GetModel

`func (o *HireAgent) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *HireAgent) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *HireAgent) SetModel(v string)`

SetModel sets Model field to given value.

### HasModel

`func (o *HireAgent) HasModel() bool`

HasModel returns a boolean if a field has been set.

### GetEffort

`func (o *HireAgent) GetEffort() string`

GetEffort returns the Effort field if non-nil, zero value otherwise.

### GetEffortOk

`func (o *HireAgent) GetEffortOk() (*string, bool)`

GetEffortOk returns a tuple with the Effort field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEffort

`func (o *HireAgent) SetEffort(v string)`

SetEffort sets Effort field to given value.

### HasEffort

`func (o *HireAgent) HasEffort() bool`

HasEffort returns a boolean if a field has been set.

### GetDesk

`func (o *HireAgent) GetDesk() DeskOptions`

GetDesk returns the Desk field if non-nil, zero value otherwise.

### GetDeskOk

`func (o *HireAgent) GetDeskOk() (*DeskOptions, bool)`

GetDeskOk returns a tuple with the Desk field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDesk

`func (o *HireAgent) SetDesk(v DeskOptions)`

SetDesk sets Desk field to given value.

### HasDesk

`func (o *HireAgent) HasDesk() bool`

HasDesk returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


