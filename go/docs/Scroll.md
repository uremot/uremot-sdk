# Scroll

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**X** | Pointer to **int32** | Pixels from the left of the screenshot. | [optional] 
**Y** | Pointer to **int32** | Pixels from the top of the screenshot. | [optional] 
**Direction** | **string** | Which way. | 
**Amount** | **int32** | How many steps of the wheel, 1 to 30. | 

## Methods

### NewScroll

`func NewScroll(kind string, direction string, amount int32, ) *Scroll`

NewScroll instantiates a new Scroll object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewScrollWithDefaults

`func NewScrollWithDefaults() *Scroll`

NewScrollWithDefaults instantiates a new Scroll object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *Scroll) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *Scroll) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *Scroll) SetKind(v string)`

SetKind sets Kind field to given value.


### GetX

`func (o *Scroll) GetX() int32`

GetX returns the X field if non-nil, zero value otherwise.

### GetXOk

`func (o *Scroll) GetXOk() (*int32, bool)`

GetXOk returns a tuple with the X field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetX

`func (o *Scroll) SetX(v int32)`

SetX sets X field to given value.

### HasX

`func (o *Scroll) HasX() bool`

HasX returns a boolean if a field has been set.

### GetY

`func (o *Scroll) GetY() int32`

GetY returns the Y field if non-nil, zero value otherwise.

### GetYOk

`func (o *Scroll) GetYOk() (*int32, bool)`

GetYOk returns a tuple with the Y field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetY

`func (o *Scroll) SetY(v int32)`

SetY sets Y field to given value.

### HasY

`func (o *Scroll) HasY() bool`

HasY returns a boolean if a field has been set.

### GetDirection

`func (o *Scroll) GetDirection() string`

GetDirection returns the Direction field if non-nil, zero value otherwise.

### GetDirectionOk

`func (o *Scroll) GetDirectionOk() (*string, bool)`

GetDirectionOk returns a tuple with the Direction field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDirection

`func (o *Scroll) SetDirection(v string)`

SetDirection sets Direction field to given value.


### GetAmount

`func (o *Scroll) GetAmount() int32`

GetAmount returns the Amount field if non-nil, zero value otherwise.

### GetAmountOk

`func (o *Scroll) GetAmountOk() (*int32, bool)`

GetAmountOk returns a tuple with the Amount field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAmount

`func (o *Scroll) SetAmount(v int32)`

SetAmount sets Amount field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


