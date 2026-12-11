

# WorkvisitCreate


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**description** | **String** | Description of the Work Visit |  [optional] |
|**customerReferenceId** | **String** | Customer Reference Number / External Reference Number |  [optional] |
|**purchaseOrder** | [**PurchaseOrder**](PurchaseOrder.md) |  |  [optional] |
|**attachments** | [**List&lt;Attachment&gt;**](Attachment.md) | File(s) attached to the Work visit. To learn about including attachments in your request, see POST Attachments API. |  [optional] |
|**contacts** | [**List&lt;WorkvisitCreateContactsInner&gt;**](WorkvisitCreateContactsInner.md) | The ordering user is the default Technical and Notification contacts. If you would like to provide a different Technical contact and/or additional Notification contacts, specify the Technical contact and Notification contact(s) details. There can only be 1 Technical contact (registered user or not), but there can be more than 1 Notification contacts (registered users). |  [optional] |
|**details** | [**WorkvisitCreateDetails**](WorkvisitCreateDetails.md) |  |  |



