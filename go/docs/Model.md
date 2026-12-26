# Model

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Use it as &#x60;model&#x60; in a hire. On &#x60;opencode&#x60; it starts with the provider, and one key can list several: &#x60;zai-coding-plan/&#x60; is Z.AI&#39;s Coding Plan and &#x60;zai/&#x60; its pay-per-use API. Take the one your key is for. | 
**Name** | **string** | Its name, for people. | 
**Harness** | **string** | The harness that runs it, such as &#x60;claude-code&#x60;. A hire with this connection runs it unless it names another. | 
**Efforts** | **[]string** | The values &#x60;effort&#x60; takes with this model, as its harness lists them. Empty: it takes none. | 
**ExactId** | **NullableString** | The exact model a name that moves with each release, such as &#x60;opus&#x60;, runs now. Hire with this id to stay on one version. &#x60;null&#x60; when &#x60;id&#x60; is exact already. | 

## Methods

### NewModel

`func NewModel(id string, name string, harness string, efforts []string, exactId NullableString, ) *Model`

NewModel instantiates a new Model object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewModelWithDefaults

`func NewModelWithDefaults() *Model`

NewModelWithDefaults instantiates a new Model object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Model) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Model) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Model) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *Model) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *Model) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *Model) SetName(v string)`

SetName sets Name field to given value.


### GetHarness

`func (o *Model) GetHarness() string`

GetHarness returns the Harness field if non-nil, zero value otherwise.

### GetHarnessOk

`func (o *Model) GetHarnessOk() (*string, bool)`

GetHarnessOk returns a tuple with the Harness field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHarness

`func (o *Model) SetHarness(v string)`

SetHarness sets Harness field to given value.


### GetEfforts

`func (o *Model) GetEfforts() []string`

GetEfforts returns the Efforts field if non-nil, zero value otherwise.

### GetEffortsOk

`func (o *Model) GetEffortsOk() (*[]string, bool)`

GetEffortsOk returns a tuple with the Efforts field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEfforts

`func (o *Model) SetEfforts(v []string)`

SetEfforts sets Efforts field to given value.


### GetExactId

`func (o *Model) GetExactId() string`

GetExactId returns the ExactId field if non-nil, zero value otherwise.

### GetExactIdOk

`func (o *Model) GetExactIdOk() (*string, bool)`

GetExactIdOk returns a tuple with the ExactId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExactId

`func (o *Model) SetExactId(v string)`

SetExactId sets ExactId field to given value.


### SetExactIdNil

`func (o *Model) SetExactIdNil(b bool)`

 SetExactIdNil sets the value for ExactId to be an explicit nil

### UnsetExactId
`func (o *Model) UnsetExactId()`

UnsetExactId ensures that no value is present for ExactId, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


