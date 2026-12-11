

# PurchaseOrder

Purchase order required only when the Account PO Bareing

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | [**TypeEnum**](#TypeEnum) | Type of the Purchase Order |  |
|**number** | **String** | Purchase order number is applicable when &#x60;type&#x60; is &#x60;EXISTING&#x60; or &#x60;NEW&#x60;. |  [optional] |
|**amount** | **BigDecimal** | The purchase order amount. This is only applicable when &#x60;type&#x60; is &#x60;NEW&#x60; |  [optional] |
|**startDate** | **LocalDate** | The start date for which the purchase order is valid for. This is only applicable when &#x60;type&#x60; is &#x60;NEW&#x60; |  [optional] |
|**endDate** | **LocalDate** | The end date for which the purchase order is valid for. This is only applicable when &#x60;type&#x60; is &#x60;NEW&#x60;. |  [optional] |
|**attachmentId** | **String** | Attachment ID of Purchase Order document. |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| EXEMPTED | &quot;EXEMPTED&quot; |
| NEW | &quot;NEW&quot; |
| EXISTING | &quot;EXISTING&quot; |



