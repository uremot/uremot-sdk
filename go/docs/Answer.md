# Answer

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**State** | [**AnswerState**](AnswerState.md) | How far the answer is. | 
**Result** | Pointer to **interface{}** | The JSON the agent answered with, up to 32 KB. It has the shape of your &#x60;result_schema&#x60; if you gave one. Left out when there is none, and in &#x60;messages.list&#x60;: read it with &#x60;messages.get&#x60;. | [optional] 
**Note** | **NullableString** | A short note from the agent. | 
**Ref** | **NullableString** | A link to the work, such as a pull request. | 
**Reason** | **NullableString** | A fixed word for why no answer will come, such as &#x60;agent_retired&#x60;. New ones can appear. | 
**UpdatedAt** | **NullableTime** | When the answer last changed. | 

## Methods

### NewAnswer

`func NewAnswer(state AnswerState, note NullableString, ref NullableString, reason NullableString, updatedAt NullableTime, ) *Answer`

NewAnswer instantiates a new Answer object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAnswerWithDefaults

`func NewAnswerWithDefaults() *Answer`

NewAnswerWithDefaults instantiates a new Answer object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetState

`func (o *Answer) GetState() AnswerState`

GetState returns the State field if non-nil, zero value otherwise.

### GetStateOk

`func (o *Answer) GetStateOk() (*AnswerState, bool)`

GetStateOk returns a tuple with the State field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetState

`func (o *Answer) SetState(v AnswerState)`

SetState sets State field to given value.


### GetResult

`func (o *Answer) GetResult() interface{}`

GetResult returns the Result field if non-nil, zero value otherwise.

### GetResultOk

`func (o *Answer) GetResultOk() (*interface{}, bool)`

GetResultOk returns a tuple with the Result field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetResult

`func (o *Answer) SetResult(v interface{})`

SetResult sets Result field to given value.

### HasResult

`func (o *Answer) HasResult() bool`

HasResult returns a boolean if a field has been set.

### SetResultNil

`func (o *Answer) SetResultNil(b bool)`

 SetResultNil sets the value for Result to be an explicit nil

### UnsetResult
`func (o *Answer) UnsetResult()`

UnsetResult ensures that no value is present for Result, not even an explicit nil
### GetNote

`func (o *Answer) GetNote() string`

GetNote returns the Note field if non-nil, zero value otherwise.

### GetNoteOk

`func (o *Answer) GetNoteOk() (*string, bool)`

GetNoteOk returns a tuple with the Note field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNote

`func (o *Answer) SetNote(v string)`

SetNote sets Note field to given value.


### SetNoteNil

`func (o *Answer) SetNoteNil(b bool)`

 SetNoteNil sets the value for Note to be an explicit nil

### UnsetNote
`func (o *Answer) UnsetNote()`

UnsetNote ensures that no value is present for Note, not even an explicit nil
### GetRef

`func (o *Answer) GetRef() string`

GetRef returns the Ref field if non-nil, zero value otherwise.

### GetRefOk

`func (o *Answer) GetRefOk() (*string, bool)`

GetRefOk returns a tuple with the Ref field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRef

`func (o *Answer) SetRef(v string)`

SetRef sets Ref field to given value.


### SetRefNil

`func (o *Answer) SetRefNil(b bool)`

 SetRefNil sets the value for Ref to be an explicit nil

### UnsetRef
`func (o *Answer) UnsetRef()`

UnsetRef ensures that no value is present for Ref, not even an explicit nil
### GetReason

`func (o *Answer) GetReason() string`

GetReason returns the Reason field if non-nil, zero value otherwise.

### GetReasonOk

`func (o *Answer) GetReasonOk() (*string, bool)`

GetReasonOk returns a tuple with the Reason field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetReason

`func (o *Answer) SetReason(v string)`

SetReason sets Reason field to given value.


### SetReasonNil

`func (o *Answer) SetReasonNil(b bool)`

 SetReasonNil sets the value for Reason to be an explicit nil

### UnsetReason
`func (o *Answer) UnsetReason()`

UnsetReason ensures that no value is present for Reason, not even an explicit nil
### GetUpdatedAt

`func (o *Answer) GetUpdatedAt() time.Time`

GetUpdatedAt returns the UpdatedAt field if non-nil, zero value otherwise.

### GetUpdatedAtOk

`func (o *Answer) GetUpdatedAtOk() (*time.Time, bool)`

GetUpdatedAtOk returns a tuple with the UpdatedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUpdatedAt

`func (o *Answer) SetUpdatedAt(v time.Time)`

SetUpdatedAt sets UpdatedAt field to given value.


### SetUpdatedAtNil

`func (o *Answer) SetUpdatedAtNil(b bool)`

 SetUpdatedAtNil sets the value for UpdatedAt to be an explicit nil

### UnsetUpdatedAt
`func (o *Answer) UnsetUpdatedAt()`

UnsetUpdatedAt ensures that no value is present for UpdatedAt, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


