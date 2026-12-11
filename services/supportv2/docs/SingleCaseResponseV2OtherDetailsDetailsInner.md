

# SingleCaseResponseV2OtherDetailsDetailsInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**lineId** | **String** | Identifier of the line item. |  [optional] |
|**parentLineId** | **String** | Identifier of the parent line item. |  [optional] |
|**productType** | [**ProductTypeEnum**](#ProductTypeEnum) | Type of the product requested. |  [optional] |
|**productOfferingCode** | **String** | Code of the product offering requested. |  [optional] |
|**productCode** | **String** | Code of the product requested. |  [optional] |
|**productName** | **String** | Name of the product requested. |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Status of the line item. |  [optional] |
|**reOpen** | **String** | Indicates whether the line item can be reopened. |  [optional] |
|**respond** | **Boolean** | Indicates whether a response can be added to the line item. |  [optional] |
|**ibx** | **String** | IBX data center of the line item. |  [optional] |
|**cage** | **String** | Cage of the line item. |  [optional] |
|**requestType** | [**RequestTypeEnum**](#RequestTypeEnum) | Type of request made for the line item. |  [optional] |
|**activityId** | **String** | Identifier of the activity associated with the line item. |  [optional] |
|**purchaseOrder** | **Object** | Purchase order associated with the line item. |  [optional] |
|**estimatedCompletion** | [**SingleCaseResponseV2OtherDetailsDetailsInnerEstimatedCompletion**](SingleCaseResponseV2OtherDetailsDetailsInnerEstimatedCompletion.md) |  |  [optional] |
|**updatedDateTime** | **OffsetDateTime** | Date and time the line item was last updated. |  [optional] |
|**additionalInfo** | [**List&lt;SingleCaseResponseV2OtherDetailsDetailsInnerAdditionalInfoInner&gt;**](SingleCaseResponseV2OtherDetailsDetailsInnerAdditionalInfoInner.md) | Additional information about the line item as key-value pairs. |  [optional] |
|**modifiable** | **Boolean** | Indicates whether the line item can be modified. |  [optional] |
|**cancellable** | **Boolean** | Indicates whether the line item can be cancelled. |  [optional] |



## Enum: ProductTypeEnum

| Name | Value |
|---- | -----|
| SMART_HANDS | &quot;SMART_HANDS&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| IN_PROGRESS | &quot;IN_PROGRESS&quot; |
| CANCELLED | &quot;CANCELLED&quot; |
| SUBMITTED | &quot;SUBMITTED&quot; |
| CLOSED | &quot;CLOSED&quot; |
| ACTION_REQUIRED | &quot;ACTION_REQUIRED&quot; |
| RESOLVED | &quot;RESOLVED&quot; |



## Enum: RequestTypeEnum

| Name | Value |
|---- | -----|
| ADD | &quot;ADD&quot; |



