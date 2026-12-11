

# TicketsCreateContactsInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**registeredUsers** | **List&lt;String&gt;** | Username of a registered user. |  |
|**type** | [**TypeEnum**](#TypeEnum) | Type of contact. |  |
|**firstName** | **String** | First name of the contact. |  [optional] |
|**lastName** | **String** | Last name of the contact. |  [optional] |
|**details** | [**List&lt;ContactsRequestDetails&gt;**](ContactsRequestDetails.md) | Communications Details. |  |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| NOTIFICATION | &quot;NOTIFICATION&quot; |
| TECHNICAL | &quot;TECHNICAL&quot; |



