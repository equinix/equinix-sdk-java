

# InvoiceItems


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**transactionId** | **String** | Unique identifier for a specific transaction. A transaction type can be an &#x60;INVOICE&#x60; or &#x60;CREDIT_MEMO&#x60;.  |  [optional] |
|**businessLegalEntity** | **String** | Name of the Equinix entity that issued billing document |  [optional] |
|**region** | [**RegionEnum**](#RegionEnum) | Region of the Equinix legal entity |  [optional] |
|**countryCode** | **String** | Country code of the Equinix legal entity. This is not to be confused with the customer legal entity’s countryCode |  [optional] |
|**transactionType** | [**TransactionTypeEnum**](#TransactionTypeEnum) | Type of transaction. Can be of &#x60;CREDIT_MEMO&#x60; or &#x60;INVOICE&#x60;  |  [optional] |
|**transactionDate** | **LocalDate** | Date of transaction in &#x60;YYYY-MM-DD&#x60; format |  [optional] |
|**orderId** | **String** | Unique identifier of the order |  [optional] |
|**channel** | [**ChannelEnum**](#ChannelEnum) | Type of channel used to place the order |  [optional] |
|**subChannel** | [**SubChannelEnum**](#SubChannelEnum) | Type of sub-channel used to place the order |  [optional] |
|**lineNumber** | **String** | Line number for line item. |  [optional] |
|**subLineNumber** | **String** | Sub-line number for line item. |  [optional] |
|**customerDetails** | [**InvoiceItemsCustomerDetails**](InvoiceItemsCustomerDetails.md) |  |  [optional] |
|**purchaseOrderNumber** | **String** | Purchase order number |  [optional] |
|**billingAgreementId** | **String** | Billing Agreement Number. |  [optional] |
|**customerReferenceId** | **String** | Customer Reference Identifier / External Reference Identifier |  [optional] |
|**priorAdjustmentReference** | **String** | Prior Adjustment Invoice Id or Credit Memo Id |  [optional] |
|**ibxs** | **List&lt;String&gt;** | Equinix datacenter location code |  [optional] |
|**recurringStartDate** | **LocalDate** | This refers to the start date of &#x60;totalRecurringAmount&#x60; in &#x60;YYYY-MM-DD&#x60; format |  [optional] |
|**recurringEndDate** | **LocalDate** | This refers to the end date of &#x60;totalRecurringAmount&#x60; in &#x60;YYYY-MM-DD&#x60; format |  [optional] |
|**contacts** | [**List&lt;InvoiceItemsContactsInner&gt;**](InvoiceItemsContactsInner.md) |  |  [optional] |
|**orderBookedDate** | **LocalDate** |  |  [optional] |
|**activityType** | [**ActivityTypeEnum**](#ActivityTypeEnum) |  |  [optional] |
|**productCategory** | **String** | Name of product category. |  [optional] |
|**productDescription** | **String** | Description of the product. |  [optional] |
|**productCode** | **String** | Product catalog code. |  [optional] |
|**productName** | **String** | Product name. |  [optional] |
|**detailedDescription** | **String** |  |  [optional] |
|**ibxDescription** | **String** |  |  [optional] |
|**quantity** | **BigDecimal** | The total amount of quantity bought. To be used with &#x60;unitOfMeasure&#x60; |  [optional] |
|**unitOfMeasure** | **String** | Metric of &#x60;quantity&#x60;  |  [optional] |
|**unitPrice** | **BigDecimal** | The unit price of product / service |  [optional] |
|**frequency** | [**FrequencyEnum**](#FrequencyEnum) | The period of recurring charges |  [optional] |
|**currencyCode** | **CurrencyCode** |  |  [optional] |
|**localCurrencyCode** | **CurrencyCode** |  |  [optional] |
|**exchangeRate** | **BigDecimal** | The exchange rate used in computing charges when local currency is different from invoice currency.  |  [optional] |
|**nonRecurringAmount** | **BigDecimal** | Amount of non-recurring charges. |  [optional] |
|**recurringAmount** | **BigDecimal** | Amount of recurring charges. |  [optional] |
|**adjustment** | **BigDecimal** | Amount of discounts or adjustments applied |  [optional] |
|**taxAmount** | **BigDecimal** | Amount of tax applied |  [optional] |
|**totalAmount** | **BigDecimal** | Net total amount after applicable taxes and discounts.  |  [optional] |
|**legacyOrderId** | **String** | Order ID that were previously used in legacy orders |  [optional] |
|**additionalInfo** | [**List&lt;AdditionalDetailsOfTheProductInner&gt;**](AdditionalDetailsOfTheProductInner.md) |  |  [optional] |
|**termsOfUse** | [**List&lt;TermsOfUseItems&gt;**](TermsOfUseItems.md) |  |  [optional] |



## Enum: RegionEnum

| Name | Value |
|---- | -----|
| APAC | &quot;APAC&quot; |
| AMER | &quot;AMER&quot; |
| EMEA | &quot;EMEA&quot; |



## Enum: TransactionTypeEnum

| Name | Value |
|---- | -----|
| CREDIT_MEMO | &quot;CREDIT_MEMO&quot; |
| INVOICE | &quot;INVOICE&quot; |



## Enum: ChannelEnum

| Name | Value |
|---- | -----|
| API | &quot;API&quot; |
| PORTAL | &quot;PORTAL&quot; |
| MOBILE | &quot;MOBILE&quot; |
| OFFLINE | &quot;OFFLINE&quot; |
| OTHER | &quot;OTHER&quot; |



## Enum: SubChannelEnum

| Name | Value |
|---- | -----|
| QUOTE | &quot;QUOTE&quot; |
| IX | &quot;IX&quot; |
| ECX | &quot;ECX&quot; |
| ECP | &quot;ECP&quot; |
| CSC | &quot;CSC&quot; |
| NRC_CHARGE_UPLOAD | &quot;NRC_CHARGE_UPLOAD&quot; |



## Enum: ActivityTypeEnum

| Name | Value |
|---- | -----|
| CREDIT_MRC | &quot;CREDIT_MRC&quot; |
| CREDIT_NRC | &quot;CREDIT_NRC&quot; |
| ONE_TIME_CHARGE | &quot;ONE_TIME_CHARGE&quot; |
| RECURRING_CHARGE | &quot;RECURRING_CHARGE&quot; |
| PRIOR_RECURRING_CHARGE | &quot;PRIOR_RECURRING_CHARGE&quot; |
| ADJUSTMENT_CHARGE | &quot;ADJUSTMENT_CHARGE&quot; |
| DEINSTALL | &quot;DEINSTALL&quot; |



## Enum: FrequencyEnum

| Name | Value |
|---- | -----|
| MONTHLY | &quot;MONTHLY&quot; |
| QUARTERLY | &quot;QUARTERLY&quot; |
| YEARLY | &quot;YEARLY&quot; |



