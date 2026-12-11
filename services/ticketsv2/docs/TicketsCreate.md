

# TicketsCreate

A ticket is a record of an issue in a ticket management system.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**code** | [**CodeEnum**](#CodeEnum) | Ticket Code. |  |
|**description** | **String** | Description of the trouble or issue. |  |
|**primaryId** | **String** | Primary reference identifier. |  |
|**occurredDateTime** | **OffsetDateTime** | Date and time the issue occurred. |  |
|**secondaryId** | **String** | Secondary reference identifier |  [optional] |
|**customerReferenceId** | **String** | Customer Reference Number / External Reference Number. |  [optional] |
|**attachments** | [**List&lt;Attachment&gt;**](Attachment.md) | File(s) attached to the ticket. e.g. picture of broken device, scanned copy of bill or charge. To learn about including attachments in your request, see POST Attachments API. |  [optional] |
|**contacts** | [**List&lt;TicketsCreateContactsInner&gt;**](TicketsCreateContactsInner.md) | List of persons who will be contacted for this ticket. |  [optional] |
|**details** | [**TicketsDetails**](TicketsDetails.md) |  |  [optional] |



## Enum: CodeEnum

| Name | Value |
|---- | -----|
| _0000_0000 | &quot;0000-0000&quot; |
| _0000_0001 | &quot;0000-0001&quot; |
| _0000_0002 | &quot;0000-0002&quot; |
| _0001_0000 | &quot;0001-0000&quot; |
| _0001_0001 | &quot;0001-0001&quot; |
| _0001_0002 | &quot;0001-0002&quot; |
| _0001_0003 | &quot;0001-0003&quot; |
| _0002_0000 | &quot;0002-0000&quot; |
| _0002_0001 | &quot;0002-0001&quot; |
| _0003_0000 | &quot;0003-0000&quot; |
| _0003_0001 | &quot;0003-0001&quot; |
| _0003_0002 | &quot;0003-0002&quot; |
| _0003_0003 | &quot;0003-0003&quot; |
| _0004_0000 | &quot;0004-0000&quot; |
| _0005_0000 | &quot;0005-0000&quot; |
| _0005_0001 | &quot;0005-0001&quot; |
| _0007_0000 | &quot;0007-0000&quot; |
| _0007_0001 | &quot;0007-0001&quot; |
| _0007_0002 | &quot;0007-0002&quot; |
| _0007_0003 | &quot;0007-0003&quot; |
| _0007_0004 | &quot;0007-0004&quot; |
| _0008_0000 | &quot;0008-0000&quot; |
| _0008_0001 | &quot;0008-0001&quot; |
| _0008_0002 | &quot;0008-0002&quot; |
| _0008_0003 | &quot;0008-0003&quot; |
| _0008_0004 | &quot;0008-0004&quot; |
| _0008_0005 | &quot;0008-0005&quot; |
| _0008_0006 | &quot;0008-0006&quot; |
| _0008_0007 | &quot;0008-0007&quot; |
| _0008_0008 | &quot;0008-0008&quot; |
| _0008_0009 | &quot;0008-0009&quot; |
| _0008_0010 | &quot;0008-0010&quot; |
| _0012_0000 | &quot;0012-0000&quot; |
| _0012_0001 | &quot;0012-0001&quot; |
| _0012_0002 | &quot;0012-0002&quot; |
| _0012_0003 | &quot;0012-0003&quot; |
| _0012_0004 | &quot;0012-0004&quot; |
| _0012_0005 | &quot;0012-0005&quot; |



