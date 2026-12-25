# Uremot.Model.Action
One thing to do on a desk. `kind` says which.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | The kind of action. | 
**X** | **int** | Pixels from the left of the screenshot. | 
**Y** | **int** | Pixels from the top of the screenshot. | 
**Modifiers** | **string** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. | [optional] 
**Path** | [**List&lt;DragPathInner&gt;**](DragPathInner.md) | 2 to 64 points, first to last. | 
**Direction** | **string** | Which way. | 
**Amount** | **int** | How many steps of the wheel, 1 to 30. | 
**Text** | **string** | The text. Up to 64 KB for all of the call. | 
**Chord** | **string** | Such as &#x60;Enter&#x60;, &#x60;ctrl+c&#x60; or &#x60;alt+Tab&#x60;. | 
**Repeat** | **int** | How many times, 1 to 100. | [optional] [default to 1]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

