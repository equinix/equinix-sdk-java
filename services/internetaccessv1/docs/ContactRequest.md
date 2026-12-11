

# ContactRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | **ContactType** |  |  |
|**firstName** | **String** |  |  [optional] |
|**lastName** | **String** |  |  [optional] |
|**timezone** | **String** |  |  [optional] |
|**notes** | **String** |  |  [optional] |
|**availability** | [**AvailabilityEnum**](#AvailabilityEnum) |  |  [optional] |
|**details** | [**List&lt;ContactRequestDetails&gt;**](ContactRequestDetails.md) |  |  [optional] |



## Enum: AvailabilityEnum

| Name | Value |
|---- | -----|
| WORK_HOURS | &quot;WORK_HOURS&quot; |
| ANYTIME | &quot;ANYTIME&quot; |
| CUSTOMER_BUSINESS_HOURS | &quot;CUSTOMER_BUSINESS_HOURS&quot; |
| NOT_AVAILABLE | &quot;NOT_AVAILABLE&quot; |



