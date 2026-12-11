

# Alarm

message data

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**streamId** | **String** | unique message id |  |
|**ibx** | **String** | ibx |  |
|**region** | **String** | region |  [optional] |
|**metro** | **String** | metro |  [optional] |
|**country** | **String** | country |  [optional] |
|**conditionName** | **String** | condition name |  [optional] |
|**severity** | **Integer** | severity |  [optional] |
|**type** | **String** | type |  [optional] |
|**heartbeat** | **Boolean** | heartbeat |  [optional] |
|**triggerRule** | **String** | trigger rule |  [optional] |
|**definitionId** | **String** | unique message id |  |
|**currentValue** | [**AlarmCurrentValueDetails**](AlarmCurrentValueDetails.md) |  |  |
|**asset** | [**AlarmAssetDetails**](AlarmAssetDetails.md) |  |  |
|**tag** | [**AlarmTagDetails**](AlarmTagDetails.md) |  |  |
|**status** | [**AlarmStatusDetails**](AlarmStatusDetails.md) |  |  |
|**threshold** | [**AlarmThresholdDetails**](AlarmThresholdDetails.md) |  |  |
|**triggeredTime** | **String** | alarm triggered time |  [optional] |
|**processedTime** | **String** | alarm processed time |  [optional] |
|**normalProcessedTime** | **String** | alarm normal processed time |  [optional] |
|**normalTriggeredTime** | **String** | alarm normal triggered time |  [optional] |
|**dataQuality** | **String** | data quality - Good | Bad | Uncertain |  [optional] |



