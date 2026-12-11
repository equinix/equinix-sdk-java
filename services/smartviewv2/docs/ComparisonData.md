

# ComparisonData

comparison of readings with the current reading for specified datapoint

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**datapoint** | [**DatapointEnum**](#DatapointEnum) | datapoint on which the comparison is done. |  [optional] |
|**yesterday** | **BigDecimal** | comparison for the current value of the datapoint with yesterday&#39;s value |  [optional] |
|**lastWeek** | **BigDecimal** | comparison for the current value of the datapoint with last week&#39;s value |  [optional] |
|**lastMonth** | **BigDecimal** | comparison for the current value of the datapoint with the last month&#39;s value |  [optional] |
|**lastQuarter** | **BigDecimal** | comparison for the current value of the datapoint with the last quarter&#39;s value |  [optional] |



## Enum: DatapointEnum

| Name | Value |
|---- | -----|
| PERCENTAGEKVA | &quot;percentageKva&quot; |



