# Uremot.Model.Model
A model an agent can run, and how hard it can think.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Use it as &#x60;model&#x60; in a hire. | 
**Name** | **string** | Its name, for people. | 
**Harness** | **string** | The harness that runs it, such as &#x60;claude-code&#x60;. A hire with this connection runs it unless it names another. | 
**Efforts** | **List&lt;string&gt;** | The values &#x60;effort&#x60; takes with this model, as its harness lists them. Empty: it takes none. | 
**ExactId** | **string** | The exact model a name that moves with each release, such as &#x60;opus&#x60;, runs now. Hire with this id to stay on one version. &#x60;null&#x60; when &#x60;id&#x60; is exact already. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

