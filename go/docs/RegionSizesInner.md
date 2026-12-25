# RegionSizesInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** | Its name, such as &#x60;small&#x60;. | 
**Vcpus** | **int32** | Its processor cores. | 
**MemoryGb** | **float64** | Its memory in GB. | 
**DiskGb** | **int32** | Its disk in GB. | 

## Methods

### NewRegionSizesInner

`func NewRegionSizesInner(name string, vcpus int32, memoryGb float64, diskGb int32, ) *RegionSizesInner`

NewRegionSizesInner instantiates a new RegionSizesInner object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRegionSizesInnerWithDefaults

`func NewRegionSizesInnerWithDefaults() *RegionSizesInner`

NewRegionSizesInnerWithDefaults instantiates a new RegionSizesInner object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *RegionSizesInner) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *RegionSizesInner) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *RegionSizesInner) SetName(v string)`

SetName sets Name field to given value.


### GetVcpus

`func (o *RegionSizesInner) GetVcpus() int32`

GetVcpus returns the Vcpus field if non-nil, zero value otherwise.

### GetVcpusOk

`func (o *RegionSizesInner) GetVcpusOk() (*int32, bool)`

GetVcpusOk returns a tuple with the Vcpus field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVcpus

`func (o *RegionSizesInner) SetVcpus(v int32)`

SetVcpus sets Vcpus field to given value.


### GetMemoryGb

`func (o *RegionSizesInner) GetMemoryGb() float64`

GetMemoryGb returns the MemoryGb field if non-nil, zero value otherwise.

### GetMemoryGbOk

`func (o *RegionSizesInner) GetMemoryGbOk() (*float64, bool)`

GetMemoryGbOk returns a tuple with the MemoryGb field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMemoryGb

`func (o *RegionSizesInner) SetMemoryGb(v float64)`

SetMemoryGb sets MemoryGb field to given value.


### GetDiskGb

`func (o *RegionSizesInner) GetDiskGb() int32`

GetDiskGb returns the DiskGb field if non-nil, zero value otherwise.

### GetDiskGbOk

`func (o *RegionSizesInner) GetDiskGbOk() (*int32, bool)`

GetDiskGbOk returns a tuple with the DiskGb field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDiskGb

`func (o *RegionSizesInner) SetDiskGb(v int32)`

SetDiskGb sets DiskGb field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


