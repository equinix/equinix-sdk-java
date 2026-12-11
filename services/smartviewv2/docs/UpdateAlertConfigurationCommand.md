

# UpdateAlertConfigurationCommand

Request payload for updating an existing power alert configuration

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**alertConfigurationUid** | **UUID** | Unique identifier of the power alert configuration to update |  |
|**state** | [**StateEnum**](#StateEnum) | New state for the configuration |  [optional] |
|**condition** | [**PowerAlertCondition**](PowerAlertCondition.md) |  |  [optional] |
|**recipients** | [**List&lt;PowerAlertRecipient&gt;**](PowerAlertRecipient.md) | Updated list of recipients |  [optional] |
|**assets** | [**UpdateAlertConfigurationCommandAssets**](UpdateAlertConfigurationCommandAssets.md) |  |  [optional] |



## Enum: StateEnum

| Name | Value |
|---- | -----|
| ACTIVE | &quot;ACTIVE&quot; |
| PAUSED | &quot;PAUSED&quot; |
| DELETED | &quot;DELETED&quot; |



