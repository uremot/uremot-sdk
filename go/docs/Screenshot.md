# Screenshot

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Image** | **string** | The picture, as Base64. | 
**Format** | [**ImageFormat**](ImageFormat.md) | The format of the picture. | 
**Width** | **int32** | Its width in pixels. | 
**Height** | **int32** | Its height in pixels. | 
**CapturedAt** | **time.Time** | When it was taken. | 

## Methods

### NewScreenshot

`func NewScreenshot(image string, format ImageFormat, width int32, height int32, capturedAt time.Time, ) *Screenshot`

NewScreenshot instantiates a new Screenshot object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewScreenshotWithDefaults

`func NewScreenshotWithDefaults() *Screenshot`

NewScreenshotWithDefaults instantiates a new Screenshot object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetImage

`func (o *Screenshot) GetImage() string`

GetImage returns the Image field if non-nil, zero value otherwise.

### GetImageOk

`func (o *Screenshot) GetImageOk() (*string, bool)`

GetImageOk returns a tuple with the Image field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetImage

`func (o *Screenshot) SetImage(v string)`

SetImage sets Image field to given value.


### GetFormat

`func (o *Screenshot) GetFormat() ImageFormat`

GetFormat returns the Format field if non-nil, zero value otherwise.

### GetFormatOk

`func (o *Screenshot) GetFormatOk() (*ImageFormat, bool)`

GetFormatOk returns a tuple with the Format field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFormat

`func (o *Screenshot) SetFormat(v ImageFormat)`

SetFormat sets Format field to given value.


### GetWidth

`func (o *Screenshot) GetWidth() int32`

GetWidth returns the Width field if non-nil, zero value otherwise.

### GetWidthOk

`func (o *Screenshot) GetWidthOk() (*int32, bool)`

GetWidthOk returns a tuple with the Width field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetWidth

`func (o *Screenshot) SetWidth(v int32)`

SetWidth sets Width field to given value.


### GetHeight

`func (o *Screenshot) GetHeight() int32`

GetHeight returns the Height field if non-nil, zero value otherwise.

### GetHeightOk

`func (o *Screenshot) GetHeightOk() (*int32, bool)`

GetHeightOk returns a tuple with the Height field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetHeight

`func (o *Screenshot) SetHeight(v int32)`

SetHeight sets Height field to given value.


### GetCapturedAt

`func (o *Screenshot) GetCapturedAt() time.Time`

GetCapturedAt returns the CapturedAt field if non-nil, zero value otherwise.

### GetCapturedAtOk

`func (o *Screenshot) GetCapturedAtOk() (*time.Time, bool)`

GetCapturedAtOk returns a tuple with the CapturedAt field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCapturedAt

`func (o *Screenshot) SetCapturedAt(v time.Time)`

SetCapturedAt sets CapturedAt field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


