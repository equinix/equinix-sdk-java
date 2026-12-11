

# AlertConfigurationReadModel

Represents a single power alert configuration

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**alertConfigurationUid** | **UUID** | Unique identifier of the alert configuration |  [optional] |
|**ibx** | **String** | IBX code associated with the alert configuration |  [optional] |
|**state** | [**StateEnum**](#StateEnum) | Current state of the alert configuration |  [optional] |
|**section** | **String** | Section type of the alert configuration |  [optional] |
|**source** | **String** | Source system that created the configuration |  [optional] |
|**condition** | [**PowerAlertCondition**](PowerAlertCondition.md) |  |  [optional] |
|**recipients** | [**List&lt;PowerAlertRecipient&gt;**](PowerAlertRecipient.md) | List of configured notification recipients |  [optional] |
|**creator** | [**AlertConfigurationReadModelCreator**](AlertConfigurationReadModelCreator.md) |  |  [optional] |
|**createdOn** | **OffsetDateTime** | Timestamp when the configuration was created |  [optional] |
|**updatedOn** | **OffsetDateTime** | Timestamp when the configuration was last updated |  [optional] |
|**assets** | **Map&lt;String, List&lt;PowerAlertConfigurationAsset&gt;&gt;** | Assets being monitored, keyed by level type (CAGE, CABINET, CIRCUIT) |  [optional] |



## Enum: StateEnum

| Name | Value |
|---- | -----|
| ACTIVE | &quot;ACTIVE&quot; |
| PAUSED | &quot;PAUSED&quot; |
| DELETED | &quot;DELETED&quot; |



