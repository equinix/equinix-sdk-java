

# Note


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Identifier of the note |  [optional] |
|**createdDateTime** | **OffsetDateTime** | The date and time the note was created. |  [optional] |
|**text** | **String** | The text of the note |  [optional] |
|**author** | **String** | Username or system name that created the note. |  [optional] |
|**referenceId** | **String** | Reference identification related to troubleshooting activity. |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) | Type of notes. |  [optional] |
|**attachments** | [**List&lt;Attachment&gt;**](Attachment.md) | File(s) attached to the ticket. e.g. picture of broken device, scanned copy of bill or charge. To learn about including attachments in your request, see POST Attachments API. |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| CUSTOMER_QUERY | &quot;CUSTOMER_QUERY&quot; |
| CUSTOMER_NOTES | &quot;CUSTOMER_NOTES&quot; |
| TECHNICIAN_QUERY | &quot;TECHNICIAN_QUERY&quot; |
| TECHNICIAN_NOTES | &quot;TECHNICIAN_NOTES&quot; |



