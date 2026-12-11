

# OrderReadModel


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**href** | **String** | Order URI |  |
|**uuid** | **UUID** | Order identifier |  |
|**type** | [**TypeEnum**](#TypeEnum) | Order type |  |
|**draft** | **Boolean** | Describes if the service is a draft |  |
|**status** | [**StatusEnum**](#StatusEnum) | Order status |  |
|**changeLog** | [**ChangeLog**](ChangeLog.md) |  |  |
|**number** | **String** | Order number |  |
|**purchaseOrder** | [**PurchaseOrderReadModel**](PurchaseOrderReadModel.md) |  |  [optional] |
|**contacts** | [**List&lt;ContactItem&gt;**](ContactItem.md) |  |  [optional] |
|**tags** | **List&lt;String&gt;** |  |  [optional] |
|**links** | [**List&lt;Link&gt;**](Link.md) |  |  |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| NEW | &quot;NEW&quot; |
| AMENDMENT | &quot;AMENDMENT&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| DRAFT | &quot;DRAFT&quot; |
| PROCESSING | &quot;PROCESSING&quot; |
| AWAITING_SIGNATURE | &quot;AWAITING_SIGNATURE&quot; |
| SIGNATURE_REJECTED | &quot;SIGNATURE_REJECTED&quot; |
| SIGNATURE_EXPIRED | &quot;SIGNATURE_EXPIRED&quot; |
| SUBMITTED | &quot;SUBMITTED&quot; |
| COMPLETED | &quot;COMPLETED&quot; |
| FAILED | &quot;FAILED&quot; |



