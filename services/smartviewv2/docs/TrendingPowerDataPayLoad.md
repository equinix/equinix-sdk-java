

# TrendingPowerDataPayLoad


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**accountNumber** | **String** |  |  [optional] |
|**ibx** | **String** |  |  [optional] |
|**levelType** | [**LevelTypeEnum**](#LevelTypeEnum) | power hierarchy node levelType linked to the power data |  [optional] |
|**levelValue** | **String** | ibx code, cage unique space id, cabinet unique space id and serial number for levelType ibx, cage, cabinet, circuit resp. |  [optional] |
|**interval** | [**IntervalEnum**](#IntervalEnum) | interval |  [optional] |
|**data** | [**List&lt;ComparisonDataTrend&gt;**](ComparisonDataTrend.md) |  |  [optional] |



## Enum: LevelTypeEnum

| Name | Value |
|---- | -----|
| IBX | &quot;ibx&quot; |
| CAGE | &quot;cage&quot; |
| CABINET | &quot;cabinet&quot; |
| CIRCUIT | &quot;circuit&quot; |



## Enum: IntervalEnum

| Name | Value |
|---- | -----|
| _5M | &quot;5m&quot; |
| _15M | &quot;15m&quot; |
| _1D | &quot;1d&quot; |



