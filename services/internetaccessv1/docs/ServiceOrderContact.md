

# ServiceOrderContact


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
|**registeredUser** | **String** | Identifies (e.g., userName) a registered user. If a registered user is specified, then firstName/lastName need not be provided  |  [optional] |



## Enum: AvailabilityEnum

| Name | Value |
|---- | -----|
| WORK_HOURS | &quot;WORK_HOURS&quot; |
| ANYTIME | &quot;ANYTIME&quot; |
| CUSTOMER_BUSINESS_HOURS | &quot;CUSTOMER_BUSINESS_HOURS&quot; |
| NOT_AVAILABLE | &quot;NOT_AVAILABLE&quot; |



