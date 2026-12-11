

# ContactItem


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**href** | **String** | Account URI |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) | Contact type |  |
|**registeredUser** | **String** | Identifies (e.g., contactId, userId, userKey) a registered user.  |  [optional] |
|**firstName** | **String** |  |  [optional] |
|**lastName** | **String** |  |  [optional] |
|**timezone** | **String** |  |  [optional] |
|**availability** | [**AvailabilityEnum**](#AvailabilityEnum) |  |  [optional] |
|**notes** | **String** | Describe any contact preferences  |  [optional] |
|**details** | [**List&lt;ContactItemDetails&gt;**](ContactItemDetails.md) |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| NOTIFICATION | &quot;NOTIFICATION&quot; |
| TECHNICAL | &quot;TECHNICAL&quot; |
| ORDERING | &quot;ORDERING&quot; |
| RESELLING | &quot;RESELLING&quot; |
| BILLING | &quot;BILLING&quot; |



## Enum: AvailabilityEnum

| Name | Value |
|---- | -----|
| WORK_HOURS | &quot;WORK_HOURS&quot; |
| ANYTIME | &quot;ANYTIME&quot; |
| CUSTOMER_BUSINESS_HOURS | &quot;CUSTOMER_BUSINESS_HOURS&quot; |
| NOT_AVAILABLE | &quot;NOT_AVAILABLE&quot; |



