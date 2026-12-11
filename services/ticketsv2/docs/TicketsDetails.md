

# TicketsDetails

List of additional details or requirements to support ticket resolution, depending on the trouble category you are facing.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**callFromCage** | **Boolean** | Requirement for the IBX technician to call the technical contact from the cage. If true, IBX technician will call the technical contact from the cage. |  [optional] |
|**availability** | [**AvailabilityEnum**](#AvailabilityEnum) | Availability type if call from cage is set as true. |  [optional] |
|**timezone** | **TIMEZONELIST** |  |  [optional] |
|**submarineEngineerRequired** | **Boolean** | Requirement for submarine cable station engineering support. |  [optional] |
|**purchaseOrderNumber** | **String** | Purchase order number |  [optional] |
|**invoiceId** | **String** | Invoice number / Identifier |  [optional] |
|**paymentId** | **String** | Payment number / Identifier |  [optional] |



## Enum: AvailabilityEnum

| Name | Value |
|---- | -----|
| WORK_HOURS | &quot;WORK_HOURS&quot; |
| ANYTIME | &quot;ANYTIME&quot; |



