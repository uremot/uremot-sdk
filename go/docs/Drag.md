# Drag

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**Path** | [**[]DragPathInner**](DragPathInner.md) | 2 to 64 points, first to last. | 
**Modifiers** | Pointer to **string** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 

## Methods

### NewDrag

`func NewDrag(kind string, path []DragPathInner, ) *Drag`

NewDrag instantiates a new Drag object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDragWithDefaults

`func NewDragWithDefaults() *Drag`

NewDragWithDefaults instantiates a new Drag object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *Drag) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *Drag) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *Drag) SetKind(v string)`

SetKind sets Kind field to given value.


### GetPath

`func (o *Drag) GetPath() []DragPathInner`

GetPath returns the Path field if non-nil, zero value otherwise.

### GetPathOk

`func (o *Drag) GetPathOk() (*[]DragPathInner, bool)`

GetPathOk returns a tuple with the Path field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPath

`func (o *Drag) SetPath(v []DragPathInner)`

SetPath sets Path field to given value.


### GetModifiers

`func (o *Drag) GetModifiers() string`

GetModifiers returns the Modifiers field if non-nil, zero value otherwise.

### GetModifiersOk

`func (o *Drag) GetModifiersOk() (*string, bool)`

GetModifiersOk returns a tuple with the Modifiers field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModifiers

`func (o *Drag) SetModifiers(v string)`

SetModifiers sets Modifiers field to given value.

### HasModifiers

`func (o *Drag) HasModifiers() bool`

HasModifiers returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


