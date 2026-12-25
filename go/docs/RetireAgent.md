# RetireAgent

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Subagents** | Pointer to **string** | What happens to agents this one hired. &#x60;keep&#x60;: they stay. &#x60;retire&#x60;: they are retired too. | [optional] [default to "keep"]

## Methods

### NewRetireAgent

`func NewRetireAgent() *RetireAgent`

NewRetireAgent instantiates a new RetireAgent object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRetireAgentWithDefaults

`func NewRetireAgentWithDefaults() *RetireAgent`

NewRetireAgentWithDefaults instantiates a new RetireAgent object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSubagents

`func (o *RetireAgent) GetSubagents() string`

GetSubagents returns the Subagents field if non-nil, zero value otherwise.

### GetSubagentsOk

`func (o *RetireAgent) GetSubagentsOk() (*string, bool)`

GetSubagentsOk returns a tuple with the Subagents field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSubagents

`func (o *RetireAgent) SetSubagents(v string)`

SetSubagents sets Subagents field to given value.

### HasSubagents

`func (o *RetireAgent) HasSubagents() bool`

HasSubagents returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


