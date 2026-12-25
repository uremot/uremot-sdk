# Instance

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The Instance&#39;s id. | 
**Name** | **string** | Its name. | 
**Kind** | [**InstanceKind**](InstanceKind.md) | A desk or a service. | 
**Status** | [**InstanceStatus**](InstanceStatus.md) | Whether it still exists. | 
**State** | [**InstanceState**](InstanceState.md) | What it is doing. | 
**AgentId** | **NullableString** | The agent that works on it. &#x60;null&#x60; for an Instance without one. | 
**App** | [**InstanceApp**](InstanceApp.md) |  | 
**Region** | **NullableString** | Its region on Uremot Cloud. &#x60;null&#x60; on a machine of yours. | 
**ComputeId** | **NullableString** | The machine of yours it runs on. &#x60;null&#x60; on Uremot Cloud. | 
**Size** | **NullableString** | Its size. &#x60;null&#x60;: no limit, on a machine of yours. | 
**Slug** | **string** | The name other Instances on the same machine reach it by, unique in the workspace. | 
**SleepWhenIdle** | **bool** | Whether it sleeps when nothing happens. | 
**Error** | [**NullableProblem**](Problem.md) | What is wrong. &#x60;null&#x60; when nothing is. | 
**CreatedAt** | **time.Time** | When it was launched. | 

## Methods

### NewInstance

`func NewInstance(id string, name string, kind InstanceKind, status InstanceStatus, state InstanceState, agentId NullableString, app InstanceApp, region NullableString, computeId NullableString, size NullableString, slug string, sleepWhenIdle bool, error_ NullableProblem, createdAt time.Time, ) *Instance`

NewInstance instantiates a new Instance object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewInstanceWithDefaults

`func NewInstanceWithDefaults() *Instance`

NewInstanceWithDefaults instantiates a new Instance object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Instance) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Instance) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Instance) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *Instance) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *Instance) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *Instance) SetName(v string)`

SetName sets Name field to given value.


### GetKind

`func (o *Instance) GetKind() InstanceKind`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *Instance) GetKindOk() (*InstanceKind, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *Instance) SetKind(v InstanceKind)`

SetKind sets Kind field to given value.


### GetStatus

`func (o *Instance) GetStatus() InstanceStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *Instance) GetStatusOk() (*InstanceStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *Instance) SetStatus(v InstanceStatus)`

SetStatus sets Status field to given value.


### GetState

`func (o *Instance) GetState() InstanceState`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *Instance) GetStateOk() (*InstanceState, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *Instance) SetState(v InstanceState)`

SetState sets State field to given value.


### GetAgentId

`func (o *Instance) GetAgentId() string`

GetAgentId returns the AgentId field if non-nil, zero value otherwise.

### GetAgentIdOk

`func (o *Instance) GetAgentIdOk() (*string, bool)`

GetAgentIdOk returns a tuple with the AgentId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAgentId

`func (o *Instance) SetAgentId(v string)`

SetAgentId sets AgentId field to given value.


### SetAgentIdNil

`func (o *Instance) SetAgentIdNil(b bool)`

 SetAgentIdNil sets the value for AgentId to be an explicit nil

### UnsetAgentId
`func (o *Instance) UnsetAgentId()`

UnsetAgentId ensures that no value is present for AgentId, not even an explicit nil
### GetApp

`func (o *Instance) GetApp() InstanceApp`

GetApp returns the App field if non-nil, zero value otherwise.

### GetAppOk

`func (o *Instance) GetAppOk() (*InstanceApp, bool)`

GetAppOk returns a tuple with the App field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetApp

`func (o *Instance) SetApp(v InstanceApp)`

SetApp sets App field to given value.


### GetRegion

`func (o *Instance) GetRegion() string`

GetRegion returns the Region field if non-nil, zero value otherwise.

### GetRegionOk

`func (o *Instance) GetRegionOk() (*string, bool)`

GetRegionOk returns a tuple with the Region field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRegion

`func (o *Instance) SetRegion(v string)`

SetRegion sets Region field to given value.


### SetRegionNil

`func (o *Instance) SetRegionNil(b bool)`

 SetRegionNil sets the value for Region to be an explicit nil

### UnsetRegion
`func (o *Instance) UnsetRegion()`

UnsetRegion ensures that no value is present for Region, not even an explicit nil
### GetComputeId

`func (o *Instance) GetComputeId() string`

GetComputeId returns the ComputeId field if non-nil, zero value otherwise.

### GetComputeIdOk

`func (o *Instance) GetComputeIdOk() (*string, bool)`

GetComputeIdOk returns a tuple with the ComputeId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetComputeId

`func (o *Instance) SetComputeId(v string)`

SetComputeId sets ComputeId field to given value.


### SetComputeIdNil

`func (o *Instance) SetComputeIdNil(b bool)`

 SetComputeIdNil sets the value for ComputeId to be an explicit nil

### UnsetComputeId
`func (o *Instance) UnsetComputeId()`

UnsetComputeId ensures that no value is present for ComputeId, not even an explicit nil
### GetSize

`func (o *Instance) GetSize() string`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *Instance) GetSizeOk() (*string, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *Instance) SetSize(v string)`

SetSize sets Size field to given value.


### SetSizeNil

`func (o *Instance) SetSizeNil(b bool)`

 SetSizeNil sets the value for Size to be an explicit nil

### UnsetSize
`func (o *Instance) UnsetSize()`

UnsetSize ensures that no value is present for Size, not even an explicit nil
### GetSlug

`func (o *Instance) GetSlug() string`

GetSlug returns the Slug field if non-nil, zero value otherwise.

### GetSlugOk

`func (o *Instance) GetSlugOk() (*string, bool)`

GetSlugOk returns a tuple with the Slug field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSlug

`func (o *Instance) SetSlug(v string)`

SetSlug sets Slug field to given value.


### GetSleepWhenIdle

`func (o *Instance) GetSleepWhenIdle() bool`

GetSleepWhenIdle returns the SleepWhenIdle field if non-nil, zero value otherwise.

### GetSleepWhenIdleOk

`func (o *Instance) GetSleepWhenIdleOk() (*bool, bool)`

GetSleepWhenIdleOk returns a tuple with the SleepWhenIdle field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSleepWhenIdle

`func (o *Instance) SetSleepWhenIdle(v bool)`

SetSleepWhenIdle sets SleepWhenIdle field to given value.


### GetError

`func (o *Instance) GetError() Problem`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *Instance) GetErrorOk() (*Problem, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *Instance) SetError(v Problem)`

SetError sets Error field to given value.


### SetErrorNil

`func (o *Instance) SetErrorNil(b bool)`

 SetErrorNil sets the value for Error to be an explicit nil

### UnsetError
`func (o *Instance) UnsetError()`

UnsetError ensures that no value is present for Error, not even an explicit nil
### GetCreatedAt

`func (o *Instance) GetCreatedAt() time.Time`

GetCreatedAt returns the CreatedAt field if non-nil, zero value otherwise.

### GetCreatedAtOk

`func (o *Instance) GetCreatedAtOk() (*time.Time, bool)`

GetCreatedAtOk returns a tuple with the CreatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCreatedAt

`func (o *Instance) SetCreatedAt(v time.Time)`

SetCreatedAt sets CreatedAt field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


