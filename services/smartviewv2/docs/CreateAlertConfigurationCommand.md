

# CreateAlertConfigurationCommand

Request payload for creating a new power alert configuration

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**accountNo** | **String** | Customer account number |  |
|**ibx** | **String** | IBX code where the alert should be monitored |  |
|**section** | **String** | Section type for the alert. Use POWER for power-related alerts. |  |
|**condition** | [**PowerAlertCondition**](PowerAlertCondition.md) |  |  |
|**recipients** | [**List&lt;PowerAlertRecipient&gt;**](PowerAlertRecipient.md) | List of recipients to be notified when the alert condition is met |  |
|**assets** | [**CreateAlertConfigurationCommandAssets**](CreateAlertConfigurationCommandAssets.md) |  |  [optional] |



