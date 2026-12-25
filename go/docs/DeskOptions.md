# DeskOptions

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**AppId** | Pointer to **string** | An App from &#x60;apps.list&#x60; whose &#x60;kind&#x60; is &#x60;desk&#x60;. Default: UremotOS. | [optional] 
**Variant** | Pointer to **string** | The name of one of the App&#39;s variants. Default: its first. | [optional] 
**Region** | Pointer to **string** | A region from &#x60;regions.list&#x60;. Default: your first one. Not together with &#x60;compute_id&#x60;. | [optional] 
**ComputeId** | Pointer to **string** | A machine of yours from &#x60;computes.list&#x60;, in place of Uremot Cloud. | [optional] 
**Size** | Pointer to **string** | A size from &#x60;regions.list&#x60; or &#x60;computes.list&#x60;. Default: the smallest on Uremot Cloud, no limit on a machine of yours. | [optional] 
**SleepWhenIdle** | Pointer to **bool** | Whether the desk sleeps when the agent has nothing to do and nobody watches. A message wakes it. Default: &#x60;true&#x60; on Uremot Cloud, &#x60;false&#x60; on a machine of yours. | [optional] 
**Tailnet** | Pointer to **bool** | Whether it joins the Tailscale network your organization linked, if any, where everything on that network can reach it. It cannot change later. Default: &#x60;true&#x60;. | [optional] 
**Env** | Pointer to **map[string]string** | Environment variables with plain values. Anyone who can open the desk can read them; use &#x60;secrets&#x60; for the rest. | [optional] 
**Secrets** | Pointer to **map[string]string** | Environment variables filled from saved variables: the name in the environment, then the name of the variable in Uremot. Never put a secret value here. | [optional] 

## Methods

### NewDeskOptions

`func NewDeskOptions() *DeskOptions`

NewDeskOptions instantiates a new DeskOptions object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewDeskOptionsWithDefaults

`func NewDeskOptionsWithDefaults() *DeskOptions`

NewDeskOptionsWithDefaults instantiates a new DeskOptions object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetAppId

`func (o *DeskOptions) GetAppId() string`

GetAppId returns the AppId field if non-nil, zero value otherwise.

### GetAppIdOk

`func (o *DeskOptions) GetAppIdOk() (*string, bool)`

GetAppIdOk returns a tuple with the AppId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAppId

`func (o *DeskOptions) SetAppId(v string)`

SetAppId sets AppId field to given value.

### HasAppId

`func (o *DeskOptions) HasAppId() bool`

HasAppId returns a boolean if a field has been set.

### GetVariant

`func (o *DeskOptions) GetVariant() string`

GetVariant returns the Variant field if non-nil, zero value otherwise.

### GetVariantOk

`func (o *DeskOptions) GetVariantOk() (*string, bool)`

GetVariantOk returns a tuple with the Variant field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariant

`func (o *DeskOptions) SetVariant(v string)`

SetVariant sets Variant field to given value.

### HasVariant

`func (o *DeskOptions) HasVariant() bool`

HasVariant returns a boolean if a field has been set.

### GetRegion

`func (o *DeskOptions) GetRegion() string`

GetRegion returns the Region field if non-nil, zero value otherwise.

### GetRegionOk

`func (o *DeskOptions) GetRegionOk() (*string, bool)`

GetRegionOk returns a tuple with the Region field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRegion

`func (o *DeskOptions) SetRegion(v string)`

SetRegion sets Region field to given value.

### HasRegion

`func (o *DeskOptions) HasRegion() bool`

HasRegion returns a boolean if a field has been set.

### GetComputeId

`func (o *DeskOptions) GetComputeId() string`

GetComputeId returns the ComputeId field if non-nil, zero value otherwise.

### GetComputeIdOk

`func (o *DeskOptions) GetComputeIdOk() (*string, bool)`

GetComputeIdOk returns a tuple with the ComputeId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetComputeId

`func (o *DeskOptions) SetComputeId(v string)`

SetComputeId sets ComputeId field to given value.

### HasComputeId

`func (o *DeskOptions) HasComputeId() bool`

HasComputeId returns a boolean if a field has been set.

### GetSize

`func (o *DeskOptions) GetSize() string`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *DeskOptions) GetSizeOk() (*string, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *DeskOptions) SetSize(v string)`

SetSize sets Size field to given value.

### HasSize

`func (o *DeskOptions) HasSize() bool`

HasSize returns a boolean if a field has been set.

### GetSleepWhenIdle

`func (o *DeskOptions) GetSleepWhenIdle() bool`

GetSleepWhenIdle returns the SleepWhenIdle field if non-nil, zero value otherwise.

### GetSleepWhenIdleOk

`func (o *DeskOptions) GetSleepWhenIdleOk() (*bool, bool)`

GetSleepWhenIdleOk returns a tuple with the SleepWhenIdle field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSleepWhenIdle

`func (o *DeskOptions) SetSleepWhenIdle(v bool)`

SetSleepWhenIdle sets SleepWhenIdle field to given value.

### HasSleepWhenIdle

`func (o *DeskOptions) HasSleepWhenIdle() bool`

HasSleepWhenIdle returns a boolean if a field has been set.

### GetTailnet

`func (o *DeskOptions) GetTailnet() bool`

GetTailnet returns the Tailnet field if non-nil, zero value otherwise.

### GetTailnetOk

`func (o *DeskOptions) GetTailnetOk() (*bool, bool)`

GetTailnetOk returns a tuple with the Tailnet field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTailnet

`func (o *DeskOptions) SetTailnet(v bool)`

SetTailnet sets Tailnet field to given value.

### HasTailnet

`func (o *DeskOptions) HasTailnet() bool`

HasTailnet returns a boolean if a field has been set.

### GetEnv

`func (o *DeskOptions) GetEnv() map[string]string`

GetEnv returns the Env field if non-nil, zero value otherwise.

### GetEnvOk

`func (o *DeskOptions) GetEnvOk() (*map[string]string, bool)`

GetEnvOk returns a tuple with the Env field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnv

`func (o *DeskOptions) SetEnv(v map[string]string)`

SetEnv sets Env field to given value.

### HasEnv

`func (o *DeskOptions) HasEnv() bool`

HasEnv returns a boolean if a field has been set.

### GetSecrets

`func (o *DeskOptions) GetSecrets() map[string]string`

GetSecrets returns the Secrets field if non-nil, zero value otherwise.

### GetSecretsOk

`func (o *DeskOptions) GetSecretsOk() (*map[string]string, bool)`

GetSecretsOk returns a tuple with the Secrets field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSecrets

`func (o *DeskOptions) SetSecrets(v map[string]string)`

SetSecrets sets Secrets field to given value.

### HasSecrets

`func (o *DeskOptions) HasSecrets() bool`

HasSecrets returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


