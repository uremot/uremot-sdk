# Act

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Screen** | [**ActScreen**](ActScreen.md) |  | 
**Actions** | [**[]Action**](Action.md) | 1 to 16 actions, done in order. | 

## Methods

### NewAct

`func NewAct(screen ActScreen, actions []Action, ) *Act`

NewAct instantiates a new Act object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewActWithDefaults

`func NewActWithDefaults() *Act`

NewActWithDefaults instantiates a new Act object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetScreen

`func (o *Act) GetScreen() ActScreen`

GetScreen returns the Screen field if non-nil, zero value otherwise.

### GetScreenOk

`func (o *Act) GetScreenOk() (*ActScreen, bool)`

GetScreenOk returns a tuple with the Screen field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetScreen

`func (o *Act) SetScreen(v ActScreen)`

SetScreen sets Screen field to given value.


### GetActions

`func (o *Act) GetActions() []Action`

GetActions returns the Actions field if non-nil, zero value otherwise.

### GetActionsOk

`func (o *Act) GetActionsOk() (*[]Action, bool)`

GetActionsOk returns a tuple with the Actions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetActions

`func (o *Act) SetActions(v []Action)`

SetActions sets Actions field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


