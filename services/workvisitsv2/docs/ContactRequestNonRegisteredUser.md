

# ContactRequestNonRegisteredUser

Contact information of a registered user. Ensure that the user status of this contact is approved, active or locked.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**firstName** | **String** | First name of the contact. |  |
|**lastName** | **String** | Last name of the contact. |  |
|**details** | [**List&lt;ContactsRequestDetails&gt;**](ContactsRequestDetails.md) | Reference of the related party, could be a party reference or a party role reference |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) | Type of contact. |  |
|**availability** | [**AvailabilityEnum**](#AvailabilityEnum) | Contact&#39;s availability to receive calls. |  [optional] |
|**timezone** | **TIMEZONELIST** |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| TECHNICAL | &quot;TECHNICAL&quot; |



## Enum: AvailabilityEnum

| Name | Value |
|---- | -----|
| WORK_HOURS | &quot;WORK_HOURS&quot; |
| ANYTIME | &quot;ANYTIME&quot; |



