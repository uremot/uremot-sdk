

# Scroll

Turns the wheel.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) | The kind of action. |  |
|**x** | **Integer** | Pixels from the left of the screenshot. |  [optional] |
|**y** | **Integer** | Pixels from the top of the screenshot. |  [optional] |
|**direction** | [**DirectionEnum**](#DirectionEnum) | Which way. |  |
|**amount** | **Integer** | How many steps of the wheel, 1 to 30. |  |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| SCROLL | &quot;scroll&quot; |
| UNRECOGNIZED | &quot;unrecognized&quot; |



## Enum: DirectionEnum

| Name | Value |
|---- | -----|
| UP | &quot;up&quot; |
| DOWN | &quot;down&quot; |
| LEFT | &quot;left&quot; |
| RIGHT | &quot;right&quot; |
| UNRECOGNIZED | &quot;unrecognized&quot; |



