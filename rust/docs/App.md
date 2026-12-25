# App

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | The App's id. | 
**name** | **String** | Its name. | 
**kind** | [**models::InstanceKind**](InstanceKind.md) | What it starts: a desk or a service. | 
**publisher** | **String** | Who made it. | 
**version** | **String** | Its newest version. | 
**description** | Option<**String**> | What it is for. | 
**runs_on_cloud** | **bool** | Whether it can run on Uremot Cloud. If not, it needs a machine of yours. | 
**variants** | [**Vec<models::AppVariantsInner>**](AppVariantsInner.md) | Its variants. Most Apps have one. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


