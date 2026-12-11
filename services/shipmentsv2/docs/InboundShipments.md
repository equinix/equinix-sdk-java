

# InboundShipments


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**carrierName** | **String** | This field should be used to specify carrier name when &#x60;carrier&#x60; is of &#x60;OTHER&#x60; |  [optional] |
|**numberOfBoxes** | **BigDecimal** | Number of boxes to be received. |  [optional] |
|**carrier** | [**CarrierEnum**](#CarrierEnum) | The carrier service that will be delivering the shipment. |  [optional] |
|**carrierTrackingNumbers** | **List&lt;String&gt;** | Shipment tracking number. This field is optional when carrier is of &#x60;CUSTOMER_CARRIER&#x60; |  [optional] |
|**cageDelivery** | **Boolean** | When set to &#x60;true&#x60;, shipment will be delivered to cage. |  [optional] |



## Enum: CarrierEnum

| Name | Value |
|---- | -----|
| DHL | &quot;DHL&quot; |
| FEDEX | &quot;FEDEX&quot; |
| UPS | &quot;UPS&quot; |
| OTHER | &quot;OTHER&quot; |
| CUSTOMER_CARRIER | &quot;CUSTOMER_CARRIER&quot; |



