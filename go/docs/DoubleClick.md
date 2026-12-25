# DoubleClick

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**X** | Pointer to **int32** | Pixels from the left of the screenshot. | [optional] 
**Y** | Pointer to **int32** | Pixels from the top of the screenshot. | [optional] 
**Modifiers** | Pointer to **string** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 

## Methods

### NewDoubleClick

`func NewDoubleClick(kind string, ) *DoubleClick`

NewDoubleClick instantiates a new DoubleClick object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDoubleClickWithDefaults

`func NewDoubleClickWithDefaults() *DoubleClick`

NewDoubleClickWithDefaults instantiates a new DoubleClick object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *DoubleClick) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *DoubleClick) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *DoubleClick) SetKind(v string)`

SetKind sets Kind field to given value.


### GetX

`func (o *DoubleClick) GetX() int32`

GetX returns the X field if non-nil, zero value otherwise.

### GetXOk

`func (o *DoubleClick) GetXOk() (*int32, bool)`

GetXOk returns a tuple with the X field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetX

`func (o *DoubleClick) SetX(v int32)`

SetX sets X field to given value.

### HasX

`func (o *DoubleClick) HasX() bool`

HasX returns a boolean if a field has been set.

### GetY

`func (o *DoubleClick) GetY() int32`

GetY returns the Y field if non-nil, zero value otherwise.

### GetYOk

`func (o *DoubleClick) GetYOk() (*int32, bool)`

GetYOk returns a tuple with the Y field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetY

`func (o *DoubleClick) SetY(v int32)`

SetY sets Y field to given value.

### HasY

`func (o *DoubleClick) HasY() bool`

HasY returns a boolean if a field has been set.

### GetModifiers

`func (o *DoubleClick) GetModifiers() string`

GetModifiers returns the Modifiers field if non-nil, zero value otherwise.

### GetModifiersOk

`func (o *DoubleClick) GetModifiersOk() (*string, bool)`

GetModifiersOk returns a tuple with the Modifiers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModifiers

`func (o *DoubleClick) SetModifiers(v string)`

SetModifiers sets Modifiers field to given value.

### HasModifiers

`func (o *DoubleClick) HasModifiers() bool`

HasModifiers returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


