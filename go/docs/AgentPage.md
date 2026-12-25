# AgentPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Items** | [**[]Agent**](Agent.md) | The agents on this page. | 
**NextCursor** | **NullableString** | Send it as &#x60;cursor&#x60; for the next page. &#x60;null&#x60; on the last page. | 

## Methods

### NewAgentPage

`func NewAgentPage(items []Agent, nextCursor NullableString, ) *AgentPage`

NewAgentPage instantiates a new AgentPage object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAgentPageWithDefaults

`func NewAgentPageWithDefaults() *AgentPage`

NewAgentPageWithDefaults instantiates a new AgentPage object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetItems

`func (o *AgentPage) GetItems() []Agent`

GetItems returns the Items field if non-nil, zero value otherwise.

### GetItemsOk

`func (o *AgentPage) GetItemsOk() (*[]Agent, bool)`

GetItemsOk returns a tuple with the Items field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetItems

`func (o *AgentPage) SetItems(v []Agent)`

SetItems sets Items field to given value.


### GetNextCursor

`func (o *AgentPage) GetNextCursor() string`

GetNextCursor returns the NextCursor field if non-nil, zero value otherwise.

### GetNextCursorOk

`func (o *AgentPage) GetNextCursorOk() (*string, bool)`

GetNextCursorOk returns a tuple with the NextCursor field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNextCursor

`func (o *AgentPage) SetNextCursor(v string)`

SetNextCursor sets NextCursor field to given value.


### SetNextCursorNil

`func (o *AgentPage) SetNextCursorNil(b bool)`

 SetNextCursorNil sets the value for NextCursor to be an explicit nil

### UnsetNextCursor
`func (o *AgentPage) UnsetNextCursor()`

UnsetNextCursor ensures that no value is present for NextCursor, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


