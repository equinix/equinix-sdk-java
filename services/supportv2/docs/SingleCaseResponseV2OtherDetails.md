

# SingleCaseResponseV2OtherDetails

Additional details of the case, such as category, status history and product line items.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**contactUCMID** | **String** | Identifier of the case contact. |  [optional] |
|**recordType** | [**RecordTypeEnum**](#RecordTypeEnum) | Channel through which the case was created. |  [optional] |
|**subChannel** | [**SubChannelEnum**](#SubChannelEnum) | Sub-channel through which the case was created. |  [optional] |
|**finalScheduledDate** | **OffsetDateTime** | A datetime string with format YYYY-MM-DDTHH:mm:ss.sssZ. |  [optional] |
|**category** | **String** | Category of the case. |  [optional] |
|**subCategory** | **String** | Sub-category of the case. |  [optional] |
|**description** | **String** | Description of the case. |  [optional] |
|**updatedDateTime** | **OffsetDateTime** | A datetime string with format YYYY-MM-DDTHH:mm:ss.sssZ. |  [optional] |
|**updatedByFullName** | **String** | Identifier of the user who last updated the case. |  [optional] |
|**requestedTerminationDate** | **LocalDate** | Date on which termination of the service is requested. |  [optional] |
|**statusHistory** | [**List&lt;SingleCaseResponseV2OtherDetailsStatusHistoryInner&gt;**](SingleCaseResponseV2OtherDetailsStatusHistoryInner.md) | History of the status changes of the case. |  [optional] |
|**purchaseOrders** | **List&lt;String&gt;** | Purchase order numbers associated with the case. |  [optional] |
|**products** | **List&lt;String&gt;** | Products associated with the case. |  [optional] |
|**productOfferingCodes** | **List&lt;String&gt;** | Product offering codes associated with the case. |  [optional] |
|**details** | [**List&lt;SingleCaseResponseV2OtherDetailsDetailsInner&gt;**](SingleCaseResponseV2OtherDetailsDetailsInner.md) | Line items of the case, one per product requested. |  [optional] |
|**additionalInfo** | [**List&lt;SingleCaseResponseV2OtherDetailsAdditionalInfoInner&gt;**](SingleCaseResponseV2OtherDetailsAdditionalInfoInner.md) | Additional information about the case as key-value pairs. |  [optional] |
|**modifiable** | **Boolean** | Indicates whether the case can be modified. |  [optional] |
|**reOpen** | **Boolean** | Indicates whether the case can be reopened. |  [optional] |
|**cancellable** | **Boolean** | Indicates whether the case can be cancelled. |  [optional] |
|**respond** | **Boolean** | Indicates whether a response can be added to the case. |  [optional] |



## Enum: RecordTypeEnum

| Name | Value |
|---- | -----|
| ECM | &quot;ECM&quot; |
| GSD_CASE | &quot;GSD Case&quot; |



## Enum: SubChannelEnum

| Name | Value |
|---- | -----|
| ECP | &quot;ECP&quot; |



