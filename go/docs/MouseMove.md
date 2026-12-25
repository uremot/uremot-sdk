# MouseMove

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**X** | **int32** | Pixels from the left of the screenshot. | 
**Y** | **int32** | Pixels from the top of the screenshot. | 

## Methods

### NewMouseMove

`func NewMouseMove(kind string, x int32, y int32, ) *MouseMove`

NewMouseMove instantiates a new MouseMove object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewMouseMoveWithDefaults

`func NewMouseMoveWithDefaults() *MouseMove`

NewMouseMoveWithDefaults instantiates a new MouseMove object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *MouseMove) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *MouseMove) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *MouseMove) SetKind(v string)`

SetKind sets Kind field to given value.


### GetX

`func (o *MouseMove) GetX() int32`

GetX returns the X field if non-nil, zero value otherwise.

### GetXOk

`func (o *MouseMove) GetXOk() (*int32, bool)`

GetXOk returns a tuple with the X field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetX

`func (o *MouseMove) SetX(v int32)`

SetX sets X field to given value.


### GetY

`func (o *MouseMove) GetY() int32`

GetY returns the Y field if non-nil, zero value otherwise.

### GetYOk

`func (o *MouseMove) GetYOk() (*int32, bool)`

GetYOk returns a tuple with the Y field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetY

`func (o *MouseMove) SetY(v int32)`

SetY sets Y field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


