

# ModelCase

A case is a record of an issue in the system.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**code** | **String** | Ticket code. See GET /support/v2/tickets/codes for the list of valid ticket codes, and GET /support/v2/tickets/codes/{code}/schema for the required fields for a given ticket code. |  |
|**description** | **String** | Description of the issue. |  |
|**primaryId** | **String** | Primary reference identifier. |  [optional] |
|**secondaryId** | **String** | Secondary reference identifier. |  [optional] |
|**occurredDateTime** | **OffsetDateTime** | Date and time the issue occurred. |  [optional] |
|**customerReferenceId** | **String** | Customer or external reference number. |  [optional] |
|**attachments** | [**List&lt;Attachment&gt;**](Attachment.md) | Supporting files to attach in the case, such as a picture of a broken device. |  [optional] |
|**contacts** | [**List&lt;CaseContactsInner&gt;**](CaseContactsInner.md) | List of persons who will be contacted for this case. |  [optional] |
|**details** | **Object** | Additional details or requirements for case resolution. The shape depends on the ticket code — see GET /support/v2/tickets/codes/{code}/schema for the fields applicable to a given code. |  [optional] |



