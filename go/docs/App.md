# App

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The App&#39;s id. | 
**Name** | **string** | Its name. | 
**Kind** | [**InstanceKind**](InstanceKind.md) | What it starts: a desk or a service. | 
**Publisher** | **string** | Who made it. | 
**Version** | **string** | Its newest version. | 
**Description** | **NullableString** | What it is for. | 
**RunsOnCloud** | **bool** | Whether it can run on Uremot Cloud. If not, it needs a machine of yours. | 
**Variants** | [**[]AppVariantsInner**](AppVariantsInner.md) | Its variants. Most Apps have one. | 

## Methods

### NewApp

`func NewApp(id string, name string, kind InstanceKind, publisher string, version string, description NullableString, runsOnCloud bool, variants []AppVariantsInner, ) *App`

NewApp instantiates a new App object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewAppWithDefaults

`func NewAppWithDefaults() *App`

NewAppWithDefaults instantiates a new App object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetId

`func (o *App) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *App) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *App) SetId(v string)`

SetId sets Id field to given value.


### GetName

`func (o *App) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *App) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *App) SetName(v string)`

SetName sets Name field to given value.


### GetKind

`func (o *App) GetKind() InstanceKind`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *App) GetKindOk() (*InstanceKind, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *App) SetKind(v InstanceKind)`

SetKind sets Kind field to given value.


### GetPublisher

`func (o *App) GetPublisher() string`

GetPublisher returns the Publisher field if non-nil, zero value otherwise.

### GetPublisherOk

`func (o *App) GetPublisherOk() (*string, bool)`

GetPublisherOk returns a tuple with the Publisher field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPublisher

`func (o *App) SetPublisher(v string)`

SetPublisher sets Publisher field to given value.


### GetVersion

`func (o *App) GetVersion() string`

GetVersion returns the Version field if non-nil, zero value otherwise.

### GetVersionOk

`func (o *App) GetVersionOk() (*string, bool)`

GetVersionOk returns a tuple with the Version field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVersion

`func (o *App) SetVersion(v string)`

SetVersion sets Version field to given value.


### GetDescription

`func (o *App) GetDescription() string`

GetDescription returns the Description field if non-nil, zero value otherwise.

### GetDescriptionOk

`func (o *App) GetDescriptionOk() (*string, bool)`

GetDescriptionOk returns a tuple with the Description field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDescription

`func (o *App) SetDescription(v string)`

SetDescription sets Description field to given value.


### SetDescriptionNil

`func (o *App) SetDescriptionNil(b bool)`

 SetDescriptionNil sets the value for Description to be an explicit nil

### UnsetDescription
`func (o *App) UnsetDescription()`

UnsetDescription ensures that no value is present for Description, not even an explicit nil
### GetRunsOnCloud

`func (o *App) GetRunsOnCloud() bool`

GetRunsOnCloud returns the RunsOnCloud field if non-nil, zero value otherwise.

### GetRunsOnCloudOk

`func (o *App) GetRunsOnCloudOk() (*bool, bool)`

GetRunsOnCloudOk returns a tuple with the RunsOnCloud field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRunsOnCloud

`func (o *App) SetRunsOnCloud(v bool)`

SetRunsOnCloud sets RunsOnCloud field to given value.


### GetVariants

`func (o *App) GetVariants() []AppVariantsInner`

GetVariants returns the Variants field if non-nil, zero value otherwise.

### GetVariantsOk

`func (o *App) GetVariantsOk() (*[]AppVariantsInner, bool)`

GetVariantsOk returns a tuple with the Variants field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariants

`func (o *App) SetVariants(v []AppVariantsInner)`

SetVariants sets Variants field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


