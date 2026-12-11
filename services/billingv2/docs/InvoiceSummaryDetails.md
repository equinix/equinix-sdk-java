

# InvoiceSummaryDetails


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**transactionId** | **String** | Unique identifier for a specific transaction. A transaction type can be an &#x60;INVOICE&#x60; or &#x60;CREDIT_MEMO&#x60;.  |  [optional] |
|**businessLegalEntity** | **String** | Name of the Equinix entity that issued billing document |  [optional] |
|**customerDetails** | [**InvoiceSummaryDetailsCustomerDetails**](InvoiceSummaryDetailsCustomerDetails.md) |  |  [optional] |
|**transactionType** | [**TransactionTypeEnum**](#TransactionTypeEnum) | Billing Type |  [optional] |
|**transactionDate** | **LocalDate** | Billing Date |  [optional] |
|**billingPurchaseOrder** | **String** | Purchase order reference for invoice. When there are more than 1 applicable purchase order reference, this field will display multiple instead of showing specific purchase order number.  |  [optional] |
|**billingCycle** | **String** | The start date which billing is being triggered |  [optional] |
|**billingContacts** | [**InvoiceSummaryDetailsBillingContacts**](InvoiceSummaryDetailsBillingContacts.md) |  |  [optional] |
|**paymentDueDate** | **LocalDate** | Date which payment is due for the invoice in &#x60;YYYY-MM-DD&#x60; format |  [optional] |
|**paymentTerms** | **String** | Invoice payment terms |  [optional] |
|**currencyCode** | **CurrencyCode** |  |  [optional] |
|**totalRecurringAmount** | **BigDecimal** | Total recurring charges. |  [optional] |
|**totalNonRecurringAmount** | **BigDecimal** | Total non-recurring charges. |  [optional] |
|**totalAmount** | **BigDecimal** | Total invoice charges. This includes recurring and non-recurring charges. |  [optional] |
|**totalAdjustment** | **BigDecimal** | Total adjustment amount.  |  [optional] |
|**vatNumber** | **String** | Customer VAT Registration number |  [optional] |
|**paymentInstructions** | [**PaymentInstructions**](PaymentInstructions.md) |  |  [optional] |
|**taxInfo** | [**List&lt;TaxInfo&gt;**](TaxInfo.md) |  |  [optional] |
|**priorAdjustmentInfo** | [**List&lt;PriorAdjustmentInfo&gt;**](PriorAdjustmentInfo.md) |  |  [optional] |
|**totalPriorAdjustmentAmount** | **BigDecimal** | Adjusted original total amount. |  [optional] |



## Enum: TransactionTypeEnum

| Name | Value |
|---- | -----|
| INVOICE | &quot;INVOICE&quot; |
| CREDIT_MEMO | &quot;CREDIT_MEMO&quot; |



