# Action

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**X** | **int32** | Pixels from the left of the screenshot. | 
**Y** | **int32** | Pixels from the top of the screenshot. | 
**Modifiers** | Pointer to **string** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 
**Path** | [**[]DragPathInner**](DragPathInner.md) | 2 to 64 points, first to last. | 
**Direction** | **string** | Which way. | 
**Amount** | **int32** | How many steps of the wheel, 1 to 30. | 
**Text** | **string** | The text. Up to 64 KB for all of the call. | 
**Chord** | **string** | Such as &#x60;Enter&#x60;, &#x60;ctrl+c&#x60; or &#x60;alt+Tab&#x60;. | 
**Repeat** | Pointer to **int32** | How many times, 1 to 100. | [optional] [default to 1]

## Methods

### NewAction

`func NewAction(kind string, x int32, y int32, path []DragPathInner, direction string, amount int32, text string, chord string, ) *Action`

NewAction instantiates a new Action object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewActionWithDefaults

`func NewActionWithDefaults() *Action`

NewActionWithDefaults instantiates a new Action object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *Action) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *Action) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *Action) SetKind(v string)`

SetKind sets Kind field to given value.


### GetX

`func (o *Action) GetX() int32`

GetX returns the X field if non-nil, zero value otherwise.

### GetXOk

`func (o *Action) GetXOk() (*int32, bool)`

GetXOk returns a tuple with the X field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetX

`func (o *Action) SetX(v int32)`

SetX sets X field to given value.


### GetY

`func (o *Action) GetY() int32`

GetY returns the Y field if non-nil, zero value otherwise.

### GetYOk

`func (o *Action) GetYOk() (*int32, bool)`

GetYOk returns a tuple with the Y field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetY

`func (o *Action) SetY(v int32)`

SetY sets Y field to given value.


### GetModifiers

`func (o *Action) GetModifiers() string`

GetModifiers returns the Modifiers field if non-nil, zero value otherwise.

### GetModifiersOk

`func (o *Action) GetModifiersOk() (*string, bool)`

GetModifiersOk returns a tuple with the Modifiers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModifiers

`func (o *Action) SetModifiers(v string)`

SetModifiers sets Modifiers field to given value.

### HasModifiers

`func (o *Action) HasModifiers() bool`

HasModifiers returns a boolean if a field has been set.

### GetPath

`func (o *Action) GetPath() []DragPathInner`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *Action) GetPathOk() (*[]DragPathInner, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *Action) SetPath(v []DragPathInner)`

SetPath sets Path field to given value.


### GetDirection

`func (o *Action) GetDirection() string`

GetDirection returns the Direction field if non-nil, zero value otherwise.

### GetDirectionOk

`func (o *Action) GetDirectionOk() (*string, bool)`

GetDirectionOk returns a tuple with the Direction field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDirection

`func (o *Action) SetDirection(v string)`

SetDirection sets Direction field to given value.


### GetAmount

`func (o *Action) GetAmount() int32`

GetAmount returns the Amount field if non-nil, zero value otherwise.

### GetAmountOk

`func (o *Action) GetAmountOk() (*int32, bool)`

GetAmountOk returns a tuple with the Amount field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAmount

`func (o *Action) SetAmount(v int32)`

SetAmount sets Amount field to given value.


### GetText

`func (o *Action) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *Action) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *Action) SetText(v string)`

SetText sets Text field to given value.


### GetChord

`func (o *Action) GetChord() string`

GetChord returns the Chord field if non-nil, zero value otherwise.

### GetChordOk

`func (o *Action) GetChordOk() (*string, bool)`

GetChordOk returns a tuple with the Chord field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetChord

`func (o *Action) SetChord(v string)`

SetChord sets Chord field to given value.


### GetRepeat

`func (o *Action) GetRepeat() int32`

GetRepeat returns the Repeat field if non-nil, zero value otherwise.

### GetRepeatOk

`func (o *Action) GetRepeatOk() (*int32, bool)`

GetRepeatOk returns a tuple with the Repeat field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRepeat

`func (o *Action) SetRepeat(v int32)`

SetRepeat sets Repeat field to given value.

### HasRepeat

`func (o *Action) HasRepeat() bool`

HasRepeat returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


