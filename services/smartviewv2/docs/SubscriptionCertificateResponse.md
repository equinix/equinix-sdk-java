

# SubscriptionCertificateResponse

Subscription Certificate Response

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**channelType** | [**ChannelTypeEnum**](#ChannelTypeEnum) |  |  [optional] |
|**certificateBase64** | **byte[]** | Base64-encoded certificate |  [optional] |
|**expiryDate** | **OffsetDateTime** | The date and time when the certificate expires. |  [optional] |



## Enum: ChannelTypeEnum

| Name | Value |
|---- | -----|
| AWS_IOT_CORE | &quot;AWS_IOT_CORE&quot; |
| WEBHOOK | &quot;WEBHOOK&quot; |



