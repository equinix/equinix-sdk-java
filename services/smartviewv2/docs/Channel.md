

# Channel

Subscription can be created using one channel.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**channelType** | [**ChannelTypeEnum**](#ChannelTypeEnum) |  |  [optional] |
|**awsIotCoreChannelConfiguration** | [**AwsIotCoreChannelConfiguration**](AwsIotCoreChannelConfiguration.md) |  |  [optional] |
|**webhookChannelConfiguration** | [**WebhookChannelConfiguration**](WebhookChannelConfiguration.md) |  |  [optional] |
|**azureChannelConfiguration** | [**AzureChannelConfiguration**](AzureChannelConfiguration.md) |  |  [optional] |
|**restChannelConfiguration** | **Object** | The configuration for a &#39;REST&#39; channel. No parameters are required; send an empty object. Use the subscription ID returned in the &#x60;Location&#x60; header to consume the real-time feed from the Equinix API. |  [optional] |



## Enum: ChannelTypeEnum

| Name | Value |
|---- | -----|
| AWS_IOT_CORE | &quot;AWS_IOT_CORE&quot; |
| WEBHOOK | &quot;WEBHOOK&quot; |
| AZURE | &quot;AZURE&quot; |
| REST | &quot;REST&quot; |



