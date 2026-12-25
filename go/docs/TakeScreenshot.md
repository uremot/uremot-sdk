# TakeScreenshot

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Format** | Pointer to [**ImageFormat**](ImageFormat.md) | The format of the picture. Default: &#x60;jpeg&#x60;. | [optional] 

## Methods

### NewTakeScreenshot

`func NewTakeScreenshot() *TakeScreenshot`

NewTakeScreenshot instantiates a new TakeScreenshot object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewTakeScreenshotWithDefaults

`func NewTakeScreenshotWithDefaults() *TakeScreenshot`

NewTakeScreenshotWithDefaults instantiates a new TakeScreenshot object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetFormat

`func (o *TakeScreenshot) GetFormat() ImageFormat`

GetFormat returns the Format field if non-nil, zero value otherwise.

### GetFormatOk

`func (o *TakeScreenshot) GetFormatOk() (*ImageFormat, bool)`

GetFormatOk returns a tuple with the Format field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFormat

`func (o *TakeScreenshot) SetFormat(v ImageFormat)`

SetFormat sets Format field to given value.

### HasFormat

`func (o *TakeScreenshot) HasFormat() bool`

HasFormat returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


