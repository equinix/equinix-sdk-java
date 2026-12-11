

# SingleCaseResponseV2


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Unique identifier used to retrieve a case, provided as either the case number or the order number. |  [optional] |
|**accountNumber** | **String** | User account number. |  [optional] |
|**accountName** | **String** | User account name. |  [optional] |
|**customerReferenceId** | **String** | Additional information for customer to reference. |  [optional] |
|**channel** | [**ChannelEnum**](#ChannelEnum) | Channel through which the case was created. |  [optional] |
|**orderId** | **String** | Unique identifier assigned to an order, used to retrieve or reference the case associated with it. |  [optional] |
|**location** | [**SingleCaseResponseV2Location**](SingleCaseResponseV2Location.md) |  |  [optional] |
|**status** | **StatusResponse** |  |  [optional] |
|**contacts** | [**List&lt;ContactResponse&gt;**](ContactResponse.md) | List of individuals associated with the case who are contacted regarding it. |  [optional] |
|**notes** | [**List&lt;SingleCaseResponseV2NotesInner&gt;**](SingleCaseResponseV2NotesInner.md) | Notes added to the case. |  [optional] |
|**attachments** | [**List&lt;Attachment&gt;**](Attachment.md) | File(s) attached to the case. e.g. picture of broken device, scanning of a bill or charge, etc... |  [optional] |
|**email** | [**List&lt;Email&gt;**](Email.md) | Email conversation(s) attached to the case. e.g. email conversation with a technician, email conversation with a customer, etc... |  [optional] |
|**createdDateTime** | **OffsetDateTime** | A datetime string with format YYYY-MM-DDTHH:mm:ss.sssZ. |  [optional] |
|**otherDetails** | [**SingleCaseResponseV2OtherDetails**](SingleCaseResponseV2OtherDetails.md) |  |  [optional] |



## Enum: ChannelEnum

| Name | Value |
|---- | -----|
| OFFLINE | &quot;OFFLINE&quot; |
| PORTAL | &quot;PORTAL&quot; |



