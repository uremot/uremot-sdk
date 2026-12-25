# PressKey

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**Chord** | **string** | Such as &#x60;Enter&#x60;, &#x60;ctrl+c&#x60; or &#x60;alt+Tab&#x60;. | 
**Repeat** | Pointer to **int32** | How many times, 1 to 100. | [optional] [default to 1]

## Methods

### NewPressKey

`func NewPressKey(kind string, chord string, ) *PressKey`

NewPressKey instantiates a new PressKey object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewPressKeyWithDefaults

`func NewPressKeyWithDefaults() *PressKey`

NewPressKeyWithDefaults instantiates a new PressKey object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *PressKey) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *PressKey) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *PressKey) SetKind(v string)`

SetKind sets Kind field to given value.


### GetChord

`func (o *PressKey) GetChord() string`

GetChord returns the Chord field if non-nil, zero value otherwise.

### GetChordOk

`func (o *PressKey) GetChordOk() (*string, bool)`

GetChordOk returns a tuple with the Chord field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChord

`func (o *PressKey) SetChord(v string)`

SetChord sets Chord field to given value.


### GetRepeat

`func (o *PressKey) GetRepeat() int32`

GetRepeat returns the Repeat field if non-nil, zero value otherwise.

### GetRepeatOk

`func (o *PressKey) GetRepeatOk() (*int32, bool)`

GetRepeatOk returns a tuple with the Repeat field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRepeat

`func (o *PressKey) SetRepeat(v int32)`

SetRepeat sets Repeat field to given value.

### HasRepeat

`func (o *PressKey) HasRepeat() bool`

HasRepeat returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


