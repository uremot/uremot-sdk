# LaunchInstance

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** | What to call it. | 
**AppId** | **string** | An App from &#x60;apps.list&#x60;. | 
**IdempotencyKey** | **string** | Your own id for this action, such as an order or ticket number: letters, digits and signs, no spaces. Sending the same one again within a day never does the action twice, and with other content it is refused. | 
**Variant** | Pointer to **string** | The name of one of the App&#39;s variants. Default: its first. | [optional] 
**Region** | Pointer to **string** | A region from &#x60;regions.list&#x60;, for a desk on Uremot Cloud. Default: your first one. | [optional] 
**ComputeId** | Pointer to **string** | A machine of yours from &#x60;computes.list&#x60;. A service needs one. | [optional] 
**Size** | Pointer to **string** | A size from &#x60;regions.list&#x60; or &#x60;computes.list&#x60;. Default: the smallest on Uremot Cloud, no limit on a machine of yours. | [optional] 
**Slug** | Pointer to **string** | A name other Instances on the same machine reach it by. It must be free in the workspace. Default: made from &#x60;name&#x60;. | [optional] 
**SleepWhenIdle** | Pointer to **bool** | Whether a desk sleeps when nobody uses it. Default: &#x60;true&#x60; on Uremot Cloud, &#x60;false&#x60; on a machine of yours. | [optional] 
**Tailnet** | Pointer to **bool** | Whether it joins the Tailscale network your organization linked, if any, where everything on that network can reach it. It cannot change later. Default: &#x60;true&#x60;. Send &#x60;false&#x60; for a service without a password. | [optional] 
**Env** | Pointer to **map[string]string** | Environment variables with plain values. Anyone who can open the desk can read them; use &#x60;secrets&#x60; for the rest. | [optional] 
**Secrets** | Pointer to **map[string]string** | Environment variables filled from saved variables: the name in the environment, then the name of the variable in Uremot. Never put a secret value here. | [optional] 

## Methods

### NewLaunchInstance

`func NewLaunchInstance(name string, appId string, idempotencyKey string, ) *LaunchInstance`

NewLaunchInstance instantiates a new LaunchInstance object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewLaunchInstanceWithDefaults

`func NewLaunchInstanceWithDefaults() *LaunchInstance`

NewLaunchInstanceWithDefaults instantiates a new LaunchInstance object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetName

`func (o *LaunchInstance) GetName() string`

GetName returns the Name field if non-nil, zero value otherwise.

### GetNameOk

`func (o *LaunchInstance) GetNameOk() (*string, bool)`

GetNameOk returns a tuple with the Name field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetName

`func (o *LaunchInstance) SetName(v string)`

SetName sets Name field to given value.


### GetAppId

`func (o *LaunchInstance) GetAppId() string`

GetAppId returns the AppId field if non-nil, zero value otherwise.

### GetAppIdOk

`func (o *LaunchInstance) GetAppIdOk() (*string, bool)`

GetAppIdOk returns a tuple with the AppId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAppId

`func (o *LaunchInstance) SetAppId(v string)`

SetAppId sets AppId field to given value.


### GetIdempotencyKey

`func (o *LaunchInstance) GetIdempotencyKey() string`

GetIdempotencyKey returns the IdempotencyKey field if non-nil, zero value otherwise.

### GetIdempotencyKeyOk

`func (o *LaunchInstance) GetIdempotencyKeyOk() (*string, bool)`

GetIdempotencyKeyOk returns a tuple with the IdempotencyKey field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIdempotencyKey

`func (o *LaunchInstance) SetIdempotencyKey(v string)`

SetIdempotencyKey sets IdempotencyKey field to given value.


### GetVariant

`func (o *LaunchInstance) GetVariant() string`

GetVariant returns the Variant field if non-nil, zero value otherwise.

### GetVariantOk

`func (o *LaunchInstance) GetVariantOk() (*string, bool)`

GetVariantOk returns a tuple with the Variant field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVariant

`func (o *LaunchInstance) SetVariant(v string)`

SetVariant sets Variant field to given value.

### HasVariant

`func (o *LaunchInstance) HasVariant() bool`

HasVariant returns a boolean if a field has been set.

### GetRegion

`func (o *LaunchInstance) GetRegion() string`

GetRegion returns the Region field if non-nil, zero value otherwise.

### GetRegionOk

`func (o *LaunchInstance) GetRegionOk() (*string, bool)`

GetRegionOk returns a tuple with the Region field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRegion

`func (o *LaunchInstance) SetRegion(v string)`

SetRegion sets Region field to given value.

### HasRegion

`func (o *LaunchInstance) HasRegion() bool`

HasRegion returns a boolean if a field has been set.

### GetComputeId

`func (o *LaunchInstance) GetComputeId() string`

GetComputeId returns the ComputeId field if non-nil, zero value otherwise.

### GetComputeIdOk

`func (o *LaunchInstance) GetComputeIdOk() (*string, bool)`

GetComputeIdOk returns a tuple with the ComputeId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetComputeId

`func (o *LaunchInstance) SetComputeId(v string)`

SetComputeId sets ComputeId field to given value.

### HasComputeId

`func (o *LaunchInstance) HasComputeId() bool`

HasComputeId returns a boolean if a field has been set.

### GetSize

`func (o *LaunchInstance) GetSize() string`

GetSize returns the Size field if non-nil, zero value otherwise.

### GetSizeOk

`func (o *LaunchInstance) GetSizeOk() (*string, bool)`

GetSizeOk returns a tuple with the Size field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSize

`func (o *LaunchInstance) SetSize(v string)`

SetSize sets Size field to given value.

### HasSize

`func (o *LaunchInstance) HasSize() bool`

HasSize returns a boolean if a field has been set.

### GetSlug

`func (o *LaunchInstance) GetSlug() string`

GetSlug returns the Slug field if non-nil, zero value otherwise.

### GetSlugOk

`func (o *LaunchInstance) GetSlugOk() (*string, bool)`

GetSlugOk returns a tuple with the Slug field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSlug

`func (o *LaunchInstance) SetSlug(v string)`

SetSlug sets Slug field to given value.

### HasSlug

`func (o *LaunchInstance) HasSlug() bool`

HasSlug returns a boolean if a field has been set.

### GetSleepWhenIdle

`func (o *LaunchInstance) GetSleepWhenIdle() bool`

GetSleepWhenIdle returns the SleepWhenIdle field if non-nil, zero value otherwise.

### GetSleepWhenIdleOk

`func (o *LaunchInstance) GetSleepWhenIdleOk() (*bool, bool)`

GetSleepWhenIdleOk returns a tuple with the SleepWhenIdle field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSleepWhenIdle

`func (o *LaunchInstance) SetSleepWhenIdle(v bool)`

SetSleepWhenIdle sets SleepWhenIdle field to given value.

### HasSleepWhenIdle

`func (o *LaunchInstance) HasSleepWhenIdle() bool`

HasSleepWhenIdle returns a boolean if a field has been set.

### GetTailnet

`func (o *LaunchInstance) GetTailnet() bool`

GetTailnet returns the Tailnet field if non-nil, zero value otherwise.

### GetTailnetOk

`func (o *LaunchInstance) GetTailnetOk() (*bool, bool)`

GetTailnetOk returns a tuple with the Tailnet field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTailnet

`func (o *LaunchInstance) SetTailnet(v bool)`

SetTailnet sets Tailnet field to given value.

### HasTailnet

`func (o *LaunchInstance) HasTailnet() bool`

HasTailnet returns a boolean if a field has been set.

### GetEnv

`func (o *LaunchInstance) GetEnv() map[string]string`

GetEnv returns the Env field if non-nil, zero value otherwise.

### GetEnvOk

`func (o *LaunchInstance) GetEnvOk() (*map[string]string, bool)`

GetEnvOk returns a tuple with the Env field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetEnv

`func (o *LaunchInstance) SetEnv(v map[string]string)`

SetEnv sets Env field to given value.

### HasEnv

`func (o *LaunchInstance) HasEnv() bool`

HasEnv returns a boolean if a field has been set.

### GetSecrets

`func (o *LaunchInstance) GetSecrets() map[string]string`

GetSecrets returns the Secrets field if non-nil, zero value otherwise.

### GetSecretsOk

`func (o *LaunchInstance) GetSecretsOk() (*map[string]string, bool)`

GetSecretsOk returns a tuple with the Secrets field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSecrets

`func (o *LaunchInstance) SetSecrets(v map[string]string)`

SetSecrets sets Secrets field to given value.

### HasSecrets

`func (o *LaunchInstance) HasSecrets() bool`

HasSecrets returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


