# SetClipboard

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**Text** | **string** | The text. Up to 64 KB for all of the call. | 

## Methods

### NewSetClipboard

`func NewSetClipboard(kind string, text string, ) *SetClipboard`

NewSetClipboard instantiates a new SetClipboard object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewSetClipboardWithDefaults

`func NewSetClipboardWithDefaults() *SetClipboard`

NewSetClipboardWithDefaults instantiates a new SetClipboard object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *SetClipboard) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *SetClipboard) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *SetClipboard) SetKind(v string)`

SetKind sets Kind field to given value.


### GetText

`func (o *SetClipboard) GetText() string`

GetText returns the Text field if non-nil, zero value otherwise.

### GetTextOk

`func (o *SetClipboard) GetTextOk() (*string, bool)`

GetTextOk returns a tuple with the Text field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetText

`func (o *SetClipboard) SetText(v string)`

SetText sets Text field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


