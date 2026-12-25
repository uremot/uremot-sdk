

# Action

One thing to do on a desk. `kind` says which.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) | The kind of action. |  |
|**x** | **Integer** | Pixels from the left of the screenshot. |  |
|**y** | **Integer** | Pixels from the top of the screenshot. |  |
|**modifiers** | **String** | Keys held down meanwhile, such as &#x60;ctrl+shift&#x60;. |  [optional] |
|**path** | [**List&lt;DragPathInner&gt;**](DragPathInner.md) | 2 to 64 points, first to last. |  |
|**direction** | [**DirectionEnum**](#DirectionEnum) | Which way. |  |
|**amount** | **Integer** | How many steps of the wheel, 1 to 30. |  |
|**text** | **String** | The text. Up to 64 KB for all of the call. |  |
|**chord** | **String** | Such as &#x60;Enter&#x60;, &#x60;ctrl+c&#x60; or &#x60;alt+Tab&#x60;. |  |
|**repeat** | **Integer** | How many times, 1 to 100. |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| SET_CLIPBOARD | &quot;set_clipboard&quot; |
| UNRECOGNIZED | &quot;unrecognized&quot; |



## Enum: DirectionEnum

| Name | Value |
|---- | -----|
| UP | &quot;up&quot; |
| DOWN | &quot;down&quot; |
| LEFT | &quot;left&quot; |
| RIGHT | &quot;right&quot; |
| UNRECOGNIZED | &quot;unrecognized&quot; |



