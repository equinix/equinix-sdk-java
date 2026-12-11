

# Tickets

A ticket is a record of an issue in a ticket management system.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**category** | **String** | Tickets Category. |  [optional] |
|**subCategory** | **String** | Tickets Sub Category. |  [optional] |
|**description** | **String** | Description of the trouble or issue. |  [optional] |
|**primaryId** | **String** | Primary reference identifier associated with the troubled asset, such as cage identifier. |  [optional] |
|**occurredDateTime** | **OffsetDateTime** | Date and time the issue occurred. |  [optional] |
|**id** | **String** | Unique identifier of the ticket. |  [optional] |
|**secondaryId** | **String** | Secondary reference identifier associated with the troubled asset. |  [optional] |
|**customerReferenceId** | **String** | Customer Reference Number / External Reference Number. |  [optional] |
|**resolutionDateTime** | **OffsetDateTime** | The resolution date and time |  [optional] |
|**resolutions** | [**List&lt;Resolutions&gt;**](Resolutions.md) | Resolution Details. |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | The current status of the ticket. |  [optional] |
|**details** | [**TicketsDetails**](TicketsDetails.md) |  |  [optional] |
|**notes** | [**List&lt;Note&gt;**](Note.md) | The note(s) that are associated to the ticket. |  [optional] |
|**attachments** | [**List&lt;Attachment&gt;**](Attachment.md) | File(s) attached to the ticket |  [optional] |
|**contacts** | [**List&lt;Contacts&gt;**](Contacts.md) | List of persons who will be contacted for this ticket. |  [optional] |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| RECEIVED | &quot;RECEIVED&quot; |
| IN_PROGRESS | &quot;IN_PROGRESS&quot; |
| ON_HOLD | &quot;ON_HOLD&quot; |
| CLOSED | &quot;CLOSED&quot; |
| CANCELLED | &quot;CANCELLED&quot; |



