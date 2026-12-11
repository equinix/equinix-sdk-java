

# SubscriptionResponse

Subscription Response

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) |  |  [optional] |
|**messageType** | [**MessageType**](MessageType.md) |  |  [optional] |
|**channel** | [**Channel**](Channel.md) |  |  [optional] |
|**orgId** | **String** |  |  [optional] |
|**createdBy** | **String** |  |  [optional] |
|**createdDateTime** | **OffsetDateTime** |  |  [optional] |
|**updatedBy** | **String** |  |  [optional] |
|**updatedDateTime** | **OffsetDateTime** |  |  [optional] |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| PENDING | &quot;PENDING&quot; |
| ACTIVE | &quot;ACTIVE&quot; |
| FAILED | &quot;FAILED&quot; |
| DELETE_IN_PROGRESS | &quot;DELETE_IN_PROGRESS&quot; |
| DELETED | &quot;DELETED&quot; |



