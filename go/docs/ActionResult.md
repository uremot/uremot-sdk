# ActionResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Outcome** | [**ActionOutcome**](ActionOutcome.md) | What became of it. | 
**Error** | [**NullableProblem**](Problem.md) | Why it failed. &#x60;null&#x60; when it did not. | 

## Methods

### NewActionResult

`func NewActionResult(outcome ActionOutcome, error_ NullableProblem, ) *ActionResult`

NewActionResult instantiates a new ActionResult object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewActionResultWithDefaults

`func NewActionResultWithDefaults() *ActionResult`

NewActionResultWithDefaults instantiates a new ActionResult object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetOutcome

`func (o *ActionResult) GetOutcome() ActionOutcome`

GetOutcome returns the Outcome field if non-nil, zero value otherwise.

### GetOutcomeOk

`func (o *ActionResult) GetOutcomeOk() (*ActionOutcome, bool)`

GetOutcomeOk returns a tuple with the Outcome field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOutcome

`func (o *ActionResult) SetOutcome(v ActionOutcome)`

SetOutcome sets Outcome field to given value.


### GetError

`func (o *ActionResult) GetError() Problem`

GetError returns the Error field if non-nil, zero value otherwise.

### GetErrorOk

`func (o *ActionResult) GetErrorOk() (*Problem, bool)`

GetErrorOk returns a tuple with the Error field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetError

`func (o *ActionResult) SetError(v Problem)`

SetError sets Error field to given value.


### SetErrorNil

`func (o *ActionResult) SetErrorNil(b bool)`

 SetErrorNil sets the value for Error to be an explicit nil

### UnsetError
`func (o *ActionResult) UnsetError()`

UnsetError ensures that no value is present for Error, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


