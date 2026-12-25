# Agent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The agent&#39;s id. | 
**Name** | **string** | Its name, unique in your organization. | 
**Status** | [**AgentStatus**](AgentStatus.md) | Whether it still exists. | 
**State** | [**AgentState**](AgentState.md) | What it is doing. | 
**Instructions** | **NullableString** | Its role, in your words. | 
**Connection** | **NullableString** | The connection it signs in to its model with. | 
**Harness** | **NullableString** | The program that runs it, such as &#x60;claude-code&#x60;, &#x60;codex&#x60; or &#x60;opencode&#x60;. | 
**Model** | **NullableString** | Its model, as its provider names it. &#x60;null&#x60;: the harness picks one. | 
**Effort** | **NullableString** | How hard its model thinks, such as &#x60;high&#x60;. &#x60;null&#x60;: the default of the model. | 
**InstanceId** | **NullableString** | Its desk. Use it with &#x60;instances&#x60; and &#x60;desks&#x60;. | 
**HiredBy** | [**Party**](Party.md) | Who hired it: you, or one of your agents. | 
**CreatedAt** | **time.Time** | When it was hired. | 
**RetiredAt** | **NullableTime** | When it was retired. | 

## Methods

### NewAgent

`func NewAgent(id string, name string, status AgentStatus, state AgentState, instructions NullableString, connection NullableString, harness NullableString, model NullableString, effort NullableString, instanceId NullableString, hiredBy Party, createdAt time.Time, retiredAt NullableTime, ) *Agent`

NewAgent instantiates a new Agent object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAgentWithDefaults

`func NewAgentWithDefaults() *Agent`

NewAgentWithDefaults instantiates a new Agent object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Agent) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Agent) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Agent) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *Agent) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *Agent) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *Agent) SetName(v string)`

SetName sets Name field to given value.


### GetStatus

`func (o *Agent) GetStatus() AgentStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *Agent) GetStatusOk() (*AgentStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *Agent) SetStatus(v AgentStatus)`

SetStatus sets Status field to given value.


### GetState

`func (o *Agent) GetState() AgentState`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *Agent) GetStateOk() (*AgentState, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *Agent) SetState(v AgentState)`

SetState sets State field to given value.


### GetInstructions

`func (o *Agent) GetInstructions() string`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *Agent) GetInstructionsOk() (*string, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *Agent) SetInstructions(v string)`

SetInstructions sets Instructions field to given value.


### SetInstructionsNil

`func (o *Agent) SetInstructionsNil(b bool)`

 SetInstructionsNil sets the value for Instructions to be an explicit nil

### UnsetInstructions
`func (o *Agent) UnsetInstructions()`

UnsetInstructions ensures that no value is present for Instructions, not even an explicit nil
### GetConnection

`func (o *Agent) GetConnection() string`

GetConnection returns the Connection field if non-nil, zero value otherwise.

### GetConnectionOk

`func (o *Agent) GetConnectionOk() (*string, bool)`

GetConnectionOk returns a tuple with the Connection field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConnection

`func (o *Agent) SetConnection(v string)`

SetConnection sets Connection field to given value.


### SetConnectionNil

`func (o *Agent) SetConnectionNil(b bool)`

 SetConnectionNil sets the value for Connection to be an explicit nil

### UnsetConnection
`func (o *Agent) UnsetConnection()`

UnsetConnection ensures that no value is present for Connection, not even an explicit nil
### GetHarness

`func (o *Agent) GetHarness() string`

GetHarness returns the Harness field if non-nil, zero value otherwise.

### GetHarnessOk

`func (o *Agent) GetHarnessOk() (*string, bool)`

GetHarnessOk returns a tuple with the Harness field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHarness

`func (o *Agent) SetHarness(v string)`

SetHarness sets Harness field to given value.


### SetHarnessNil

`func (o *Agent) SetHarnessNil(b bool)`

 SetHarnessNil sets the value for Harness to be an explicit nil

### UnsetHarness
`func (o *Agent) UnsetHarness()`

UnsetHarness ensures that no value is present for Harness, not even an explicit nil
### GetModel

`func (o *Agent) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *Agent) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *Agent) SetModel(v string)`

SetModel sets Model field to given value.


### SetModelNil

`func (o *Agent) SetModelNil(b bool)`

 SetModelNil sets the value for Model to be an explicit nil

### UnsetModel
`func (o *Agent) UnsetModel()`

UnsetModel ensures that no value is present for Model, not even an explicit nil
### GetEffort

`func (o *Agent) GetEffort() string`

GetEffort returns the Effort field if non-nil, zero value otherwise.

### GetEffortOk

`func (o *Agent) GetEffortOk() (*string, bool)`

GetEffortOk returns a tuple with the Effort field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEffort

`func (o *Agent) SetEffort(v string)`

SetEffort sets Effort field to given value.


### SetEffortNil

`func (o *Agent) SetEffortNil(b bool)`

 SetEffortNil sets the value for Effort to be an explicit nil

### UnsetEffort
`func (o *Agent) UnsetEffort()`

UnsetEffort ensures that no value is present for Effort, not even an explicit nil
### GetInstanceId

`func (o *Agent) GetInstanceId() string`

GetInstanceId returns the InstanceId field if non-nil, zero value otherwise.

### GetInstanceIdOk

`func (o *Agent) GetInstanceIdOk() (*string, bool)`

GetInstanceIdOk returns a tuple with the InstanceId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstanceId

`func (o *Agent) SetInstanceId(v string)`

SetInstanceId sets InstanceId field to given value.


### SetInstanceIdNil

`func (o *Agent) SetInstanceIdNil(b bool)`

 SetInstanceIdNil sets the value for InstanceId to be an explicit nil

### UnsetInstanceId
`func (o *Agent) UnsetInstanceId()`

UnsetInstanceId ensures that no value is present for InstanceId, not even an explicit nil
### GetHiredBy

`func (o *Agent) GetHiredBy() Party`

GetHiredBy returns the HiredBy field if non-nil, zero value otherwise.

### GetHiredByOk

`func (o *Agent) GetHiredByOk() (*Party, bool)`

GetHiredByOk returns a tuple with the HiredBy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHiredBy

`func (o *Agent) SetHiredBy(v Party)`

SetHiredBy sets HiredBy field to given value.


### GetCreatedAt

`func (o *Agent) GetCreatedAt() time.Time`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *Agent) GetCreatedAtOk() (*time.Time, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *Agent) SetCreatedAt(v time.Time)`

SetCreatedAt sets CreatedAt field to given value.


### GetRetiredAt

`func (o *Agent) GetRetiredAt() time.Time`

GetRetiredAt returns the RetiredAt field if non-nil, zero value otherwise.

### GetRetiredAtOk

`func (o *Agent) GetRetiredAtOk() (*time.Time, bool)`

GetRetiredAtOk returns a tuple with the RetiredAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRetiredAt

`func (o *Agent) SetRetiredAt(v time.Time)`

SetRetiredAt sets RetiredAt field to given value.


### SetRetiredAtNil

`func (o *Agent) SetRetiredAtNil(b bool)`

 SetRetiredAtNil sets the value for RetiredAt to be an explicit nil

### UnsetRetiredAt
`func (o *Agent) UnsetRetiredAt()`

UnsetRetiredAt ensures that no value is present for RetiredAt, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


