

# ShipmentModifyRequestDetails


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**carrier** | [**CarrierEnum**](#CarrierEnum) | The carrier service that will be delivering the shipment. |  [optional] |
|**carrierTrackingNumbers** | **List&lt;String&gt;** | Shipment tracking number. |  [optional] |
|**carrierName** | **String** | This field should be used to specify carrier name when &#x60;carrier&#x60; is of &#x60;OTHER&#x60;. |  [optional] |
|**numberOfBoxes** | **BigDecimal** | Number of boxes to be sent.  |  [optional] |
|**cageDelivery** | **Boolean** | When set to &#x60;true&#x60;, shipment will be delivered to cage. |  [optional] |
|**declaredValue** | **BigDecimal** | Declared value of outbound shipment in dollars.  |  [optional] |
|**declaredValueCurrency** | **DeclaredValueCurrency** |  |  [optional] |
|**requirePickup** | **Boolean** | When set to &#x60;true&#x60;, Equinix will pick up shipment from your cage. Note that this will incur additional Smarthands fees based on contract rate. |  [optional] |
|**insureShipment** | **Boolean** | When set to &#x60;true&#x60;, Equinix will insure outbound shipment .Note that this will incur additional Smarthands fees based on contract rate. |  [optional] |
|**shipmentAttachmentId** | **String** | Attachment ID of uploaded shipment label. Refer to Attachment API on how to upload documents via API |  [optional] |
|**shipmentAddress** | [**ShipmentAddress**](ShipmentAddress.md) |  |  [optional] |



## Enum: CarrierEnum

| Name | Value |
|---- | -----|
| DHL | &quot;DHL&quot; |
| FEDEX | &quot;FEDEX&quot; |
| UPS | &quot;UPS&quot; |
| OTHER | &quot;OTHER&quot; |



