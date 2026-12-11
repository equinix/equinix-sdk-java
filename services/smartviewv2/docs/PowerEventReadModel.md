

# PowerEventReadModel

Represents a single power event

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **Long** | Database ID of the power event |  [optional] |
|**alertUid** | **String** | Unique identifier of the power event |  [optional] |
|**traceUid** | **String** | Trace unique ID related to the power event status change |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Status of the power event |  [optional] |
|**asset** | [**PowerEventAssetReadModel**](PowerEventAssetReadModel.md) |  |  [optional] |
|**activeProcessing** | [**PowerEventProcessingTimeReadModel**](PowerEventProcessingTimeReadModel.md) |  |  [optional] |
|**category** | **String** | Category of the power event |  [optional] |
|**eventType** | **String** | Type of power event (e.g., CAGE_DRAW, CABINET_DRAW_TO_USABLE_KVA) |  [optional] |
|**conditionType** | **String** | Condition type that triggered the event (e.g., EXCEEDS, FALLS_BELOW) |  [optional] |
|**triggerValue** | **String** | The threshold value that was configured to trigger the event |  [optional] |
|**currentValue** | **String** | The actual value at the time the event was triggered |  [optional] |
|**accountNo** | **String** | Customer account number associated with the event |  [optional] |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| ACTIVE | &quot;ACTIVE&quot; |
| INACTIVE | &quot;INACTIVE&quot; |



