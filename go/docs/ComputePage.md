# ComputePage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Items** | [**[]Compute**](Compute.md) | The machines on this page. | 
**NextCursor** | **NullableString** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Methods

### NewComputePage

`func NewComputePage(items []Compute, nextCursor NullableString, ) *ComputePage`

NewComputePage instantiates a new ComputePage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewComputePageWithDefaults

`func NewComputePageWithDefaults() *ComputePage`

NewComputePageWithDefaults instantiates a new ComputePage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetItems

`func (o *ComputePage) GetItems() []Compute`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *ComputePage) GetItemsOk() (*[]Compute, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *ComputePage) SetItems(v []Compute)`

SetItems sets Items field to given value.


### GetNextCursor

`func (o *ComputePage) GetNextCursor() string`

GetNextCursor returns the NextCursor field if non-nil, zero value otherwise.

### GetNextCursorOk

`func (o *ComputePage) GetNextCursorOk() (*string, bool)`

GetNextCursorOk returns a tuple with the NextCursor field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNextCursor

`func (o *ComputePage) SetNextCursor(v string)`

SetNextCursor sets NextCursor field to given value.


### SetNextCursorNil

`func (o *ComputePage) SetNextCursorNil(b bool)`

 SetNextCursorNil sets the value for NextCursor to be an explicit nil

### UnsetNextCursor
`func (o *ComputePage) UnsetNextCursor()`

UnsetNextCursor ensures that no value is present for NextCursor, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


