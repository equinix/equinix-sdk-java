

# PurchaseOrder

Purchase Order

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | [**TypeEnum**](#TypeEnum) | Type of the Purchase Order |  |
|**number** | **String** | Purchase order number is applicable when &#x60;type&#x60; is &#x60;EXISTING&#x60; or &#x60;NEW&#x60; |  [optional] |
|**amount** | **BigDecimal** | This is only applicable when &#x60;type&#x60; is &#x60;NEW&#x60;. |  [optional] |
|**startDate** | **LocalDate** | This is only applicable when &#x60;type&#x60; is &#x60;NEW&#x60;. |  [optional] |
|**endDate** | **LocalDate** | This is only applicable when &#x60;type&#x60; is &#x60;NEW&#x60;. |  [optional] |
|**attachmentId** | **String** | Attachment ID of Purchase Order document. |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| EXEMPTED | &quot;EXEMPTED&quot; |
| NEW | &quot;NEW&quot; |
| EXISTING | &quot;EXISTING&quot; |



