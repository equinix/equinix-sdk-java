

# ShipmentCreate


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | [**TypeEnum**](#TypeEnum) | Type of shipment to be scheduled. |  |
|**requestedDateTime** | **OffsetDateTime** | Date and time of shipment schedule  in UTC timezone in ISO 8601 format. |  |
|**cageId** | **String** | ID of cage where shipment is to be delivered to or retrieve from. |  |
|**details** | [**ShipmentCreateDetails**](ShipmentCreateDetails.md) |  |  |
|**accountNumber** | **String** | Customer account number. This is required if cage is shared. |  [optional] |
|**description** | **String** | Any additional information that the technician may need to complete your request |  [optional] |
|**customerReferenceId** | **String** | Customer Reference Number / External Reference Number |  [optional] |
|**purchaseOrder** | [**PurchaseOrder**](PurchaseOrder.md) |  |  [optional] |
|**attachments** | [**List&lt;Attachment&gt;**](Attachment.md) | Additional attachments that is required to facilitate scheduled shipments such as instruction manual or photos. To learn about including attachments in your request, see POST Attachment API.  |  [optional] |
|**contacts** | [**List&lt;ShipmentCreateContactsInner&gt;**](ShipmentCreateContactsInner.md) | The ordering user is the default Technical and Notification contacts. If you would like to provide a different Technical contact and/or additional Notification contacts, provide the Techical contact and Notificition contact(s) details. There can only be 1 Technical contact (registered user or not), but there can be more than 1 Notification contacts (registered users). |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| INBOUND | &quot;INBOUND&quot; |
| OUTBOUND | &quot;OUTBOUND&quot; |



