

# QuoteDetails


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**lineId** | **String** | Unique identifier associated with line item. |  [optional] |
|**parentLineId** | **String** | Unique identifier associated with &#x60;lineId&#x60; to denote hierarchy of the product. When this field is null, item is at root level. |  [optional] |
|**rootLineId** | **String** | Unique identifier to specify root item. Useful when product order hierarchy exceeds 2. |  [optional] |
|**ibx** | **String** | Location code of Equinix datacenter |  [optional] |
|**cage** | **String** | Cage ID |  [optional] |
|**productDescription** | **String** | Description of the product.  |  [optional] |
|**productType** | [**ProductTypeEnum**](#ProductTypeEnum) | Product type |  [optional] |
|**productCode** | **String** | Equinix Product catalog code. |  [optional] |
|**productName** | **String** | Product name |  [optional] |
|**assetizable** | **Boolean** | When this value is &#x60;true&#x60;, line item is assetizable. |  [optional] |
|**lineItemModified** | **Boolean** | When this value is &#x60;true&#x60;, it means there are changes to POE. |  [optional] |
|**quantity** | **BigDecimal** | The total amount of quantity bought. To be used with &#x60;unitOfMeasure&#x60; to derive value |  [optional] |
|**unitOfMeasure** | [**UnitOfMeasureEnum**](#UnitOfMeasureEnum) | Metric of &#x60;quantity&#x60; |  [optional] |
|**unitPricing** | [**List&lt;PricingDetails&gt;**](PricingDetails.md) |  |  [optional] |
|**totalPricing** | [**List&lt;PricingDetails&gt;**](PricingDetails.md) |  |  [optional] |
|**requestType** | [**RequestTypeEnum**](#RequestTypeEnum) | Type of order request. For example, requestType can be of ADD if you are adding new services/product. |  [optional] |
|**additionalInfo** | [**List&lt;QuoteDetailsAdditionalInfoInner&gt;**](QuoteDetailsAdditionalInfoInner.md) | This section is reserved to display product specific information |  [optional] |



## Enum: ProductTypeEnum

| Name | Value |
|---- | -----|
| CROSS_CONNECT | &quot;CROSS_CONNECT&quot; |
| SMART_HANDS | &quot;SMART_HANDS&quot; |
| WORK_VISIT | &quot;WORK_VISIT&quot; |
| SECURITY_ACCESS | &quot;SECURITY_ACCESS&quot; |
| CONFERENCE_ROOM | &quot;CONFERENCE_ROOM&quot; |
| TROUBLE_TICKET | &quot;TROUBLE_TICKET&quot; |
| SHIPMENTS | &quot;SHIPMENTS&quot; |
| NETWORK_PORTS | &quot;NETWORK_PORTS&quot; |
| DEINSTALL_CROSS_CONNECT | &quot;DEINSTALL_CROSS_CONNECT&quot; |
| CLOUD_EXCHANGE_PORTS | &quot;CLOUD_EXCHANGE_PORTS&quot; |
| OTHER | &quot;OTHER&quot; |



## Enum: UnitOfMeasureEnum

| Name | Value |
|---- | -----|
| CAB | &quot;CAB&quot; |
| EACH | &quot;EACH&quot; |
| MBP | &quot;MBP&quot; |
| KVA | &quot;KVA&quot; |
| GB | &quot;GB&quot; |
| HRS | &quot;HRS&quot; |
| SFT | &quot;SFT&quot; |
| LF | &quot;LF&quot; |
| KWH | &quot;KWH&quot; |



## Enum: RequestTypeEnum

| Name | Value |
|---- | -----|
| ADD | &quot;ADD&quot; |
| DELETE | &quot;DELETE&quot; |
| UPDATE | &quot;UPDATE&quot; |
| NO_CHANGE | &quot;NO_CHANGE&quot; |



