

# ConfigurationReadModel


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**thresholdValue** | **String** | threshold value |  [optional] |
|**thresholdValueDisplayName** | **String** | threshold display value |  [optional] |
|**unitOfMeasurement** | **String** | unit of measurement |  [optional] |
|**thresholdType** | [**ThresholdTypeEnum**](#ThresholdTypeEnum) | threshold type |  [optional] |
|**conditionName** | [**ConditionNameEnum**](#ConditionNameEnum) | condition name |  [optional] |
|**customerVisible** | **Boolean** | asset is customer visible |  [optional] |
|**configurationVersion** | **String** | alert configuration version |  [optional] |



## Enum: ThresholdTypeEnum

| Name | Value |
|---- | -----|
| DIGITAL | &quot;DIGITAL&quot; |
| ABSOLUTE | &quot;ABSOLUTE&quot; |
| DEVIATION | &quot;DEVIATION&quot; |
| MULTI_STATE | &quot;MULTI_STATE&quot; |



## Enum: ConditionNameEnum

| Name | Value |
|---- | -----|
| ALARM | &quot;ALARM&quot; |
| WARNING | &quot;WARNING&quot; |
| VERY_LOW | &quot;VERY_LOW&quot; |
| LOW | &quot;LOW&quot; |
| HIGH | &quot;HIGH&quot; |
| VERY_HIGH | &quot;VERY_HIGH&quot; |



