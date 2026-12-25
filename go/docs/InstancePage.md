# InstancePage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Items** | [**[]Instance**](Instance.md) | The Instances on this page. | 
**NextCursor** | **NullableString** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Methods

### NewInstancePage

`func NewInstancePage(items []Instance, nextCursor NullableString, ) *InstancePage`

NewInstancePage instantiates a new InstancePage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewInstancePageWithDefaults

`func NewInstancePageWithDefaults() *InstancePage`

NewInstancePageWithDefaults instantiates a new InstancePage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetItems

`func (o *InstancePage) GetItems() []Instance`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *InstancePage) GetItemsOk() (*[]Instance, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *InstancePage) SetItems(v []Instance)`

SetItems sets Items field to given value.


### GetNextCursor

`func (o *InstancePage) GetNextCursor() string`

GetNextCursor returns the NextCursor field if non-nil, zero value otherwise.

### GetNextCursorOk

`func (o *InstancePage) GetNextCursorOk() (*string, bool)`

GetNextCursorOk returns a tuple with the NextCursor field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNextCursor

`func (o *InstancePage) SetNextCursor(v string)`

SetNextCursor sets NextCursor field to given value.


### SetNextCursorNil

`func (o *InstancePage) SetNextCursorNil(b bool)`

 SetNextCursorNil sets the value for NextCursor to be an explicit nil

### UnsetNextCursor
`func (o *InstancePage) UnsetNextCursor()`

UnsetNextCursor ensures that no value is present for NextCursor, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


