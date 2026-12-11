

# Contact

Contact interface

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | [**TypeEnum**](#TypeEnum) | Notification messages category relevant to a given contact person. |  |
|**registeredUser** | **String** | Registered user identified by contactId, userId, or userKey. If a registered user is specified, you don&#39;t have to provide first name and last name information. |  [optional] |
|**firstName** | **String** | Contact person&#39;s first name. Required if registeredUser isn&#39;t provided. |  [optional] |
|**lastName** | **String** | Contact person&#39;s last name. Required if registeredUser isn&#39;t provided. |  [optional] |
|**timezone** | **String** | Contact Timezone |  [optional] |
|**availability** | [**AvailabilityEnum**](#AvailabilityEnum) | Contact person&#39;s availability. |  [optional] |
|**details** | [**List&lt;ContactDetails&gt;**](ContactDetails.md) | Means of contact. |  |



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



