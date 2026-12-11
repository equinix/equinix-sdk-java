

# AlertReadModel


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **Long** | database ID |  [optional] |
|**alertUid** | **String** | alert unique ID |  [optional] |
|**traceUid** | **String** | alert trace unique ID related to status change |  [optional] |
|**assetTagUid** | **String** | asset tag point unique id |  [optional] |
|**assetTagDisplayName** | **String** | asset tag point display name |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | alert status |  [optional] |
|**value** | [**ValueReadModel**](ValueReadModel.md) |  |  [optional] |
|**asset** | [**AssetReadModel**](AssetReadModel.md) |  |  [optional] |
|**_configuration** | [**ConfigurationReadModel**](ConfigurationReadModel.md) |  |  [optional] |
|**activeProcessing** | [**ProcessingTimeReadModel**](ProcessingTimeReadModel.md) |  |  [optional] |
|**inactiveProcessing** | [**ProcessingTimeReadModel**](ProcessingTimeReadModel.md) |  |  [optional] |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| ACTIVE | &quot;ACTIVE&quot; |
| INACTIVE | &quot;INACTIVE&quot; |



