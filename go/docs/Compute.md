# Compute

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The machine&#39;s id. | 
**Name** | **string** | Its name. | 
**Online** | **bool** | Whether it is reachable now. Work for an offline machine waits for it. | 
**Sizes** | **[]string** | The sizes that fit on it, smallest first. | 

## Methods

### NewCompute

`func NewCompute(id string, name string, online bool, sizes []string, ) *Compute`

NewCompute instantiates a new Compute object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewComputeWithDefaults

`func NewComputeWithDefaults() *Compute`

NewComputeWithDefaults instantiates a new Compute object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *Compute) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *Compute) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *Compute) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *Compute) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *Compute) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *Compute) SetName(v string)`

SetName sets Name field to given value.


### GetOnline

`func (o *Compute) GetOnline() bool`

GetOnline returns the Online field if non-nil, zero value otherwise.

### GetOnlineOk

`func (o *Compute) GetOnlineOk() (*bool, bool)`

GetOnlineOk returns a tuple with the Online field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOnline

`func (o *Compute) SetOnline(v bool)`

SetOnline sets Online field to given value.


### GetSizes

`func (o *Compute) GetSizes() []string`

GetSizes returns the Sizes field if non-nil, zero value otherwise.

### GetSizesOk

`func (o *Compute) GetSizesOk() (*[]string, bool)`

GetSizesOk returns a tuple with the Sizes field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSizes

`func (o *Compute) SetSizes(v []string)`

SetSizes sets Sizes field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


