

# Supports


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Unique identifier for the specific plan. Note that &#x60;id&#x60; can be repeated for rollover plans or plan assignment.  |  [optional] |
|**accountNumber** | **String** | Account number of the owner of support plan  |  [optional] |
|**planName** | **String** | Name of support plan |  [optional] |
|**productCode** | **String** | Equinix product catalog code |  [optional] |
|**ibxs** | **List&lt;String&gt;** | List of IBXs where support plans can be used |  [optional] |
|**ibxSpecific** | **Boolean** | When &#x60;true&#x60;, support plans can only be used on a specific IBX.  |  [optional] |
|**planFrequency** | [**PlanFrequencyEnum**](#PlanFrequencyEnum) | Plan frequency  |  [optional] |
|**purchasedMinutes** | **Integer** | Shows the number of minutes purchased for a specific plan |  [optional] |
|**assignedMinutes** | **Integer** | Shows the number of minutes assigned for a specific plan when plan is pro-rated. Plans are pro-rated when they are not purchased on the 1st of the month. |  [optional] |
|**consumedMinutes** | **Integer** | Shows the number of minutes consumed for a specific plan |  [optional] |
|**remainingMinutes** | **Integer** | Shows the number of minutes remaining for a specific plan |  [optional] |
|**previousConsumedMinutes** | **Integer** | Shows the number of minutes consumed in the previous month. This is only  applicable for &#x60;MONTHLY&#x60; and &#x60;MONTHLY_ROLLOVER&#x60; |  [optional] |
|**currentConsumedMinutes** | **Integer** | Shows the number of minutes consumed in the current month. This is only  applicable for &#x60;MONTHLY&#x60; and &#x60;MONTHLY_ROLLOVER&#x60; |  [optional] |
|**prepaidConsumedMinutes** | **Integer** | Shows the number of minutes consumed for prepaid plans. This is only applicable if plan frequency is of &#x60;ANNUAL&#x60;  |  [optional] |
|**transitionMinutes** | **Integer** | Shows the number of minutes assigned to your end customer. Applicable to resellers only. |  [optional] |
|**startDate** | **LocalDate** | Plan start date in &#x60;YYYY-MM-DD&#x60; format |  [optional] |
|**endDate** | **LocalDate** | Plan end date &#x60;YYYY-MM-DD&#x60; format |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Status of support plan. This can be of &#x60;ACTIVE&#x60; or &#x60;CANCELLED&#x60;  |  [optional] |
|**createdDateTime** | **OffsetDateTime** | Shows the date and time when support plan was created in ISO 8601 format |  [optional] |
|**updatedDateTime** | **OffsetDateTime** | Shows the date and time when support plan was last updated in ISO 8601 format. |  [optional] |
|**assignment** | [**Assignment**](Assignment.md) |  |  [optional] |



## Enum: PlanFrequencyEnum

| Name | Value |
|---- | -----|
| MONTHLY | &quot;MONTHLY&quot; |
| ANNUAL | &quot;ANNUAL&quot; |
| MONTHLY_ROLLOVER | &quot;MONTHLY_ROLLOVER&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| ACTIVE | &quot;ACTIVE&quot; |
| CANCELLED | &quot;CANCELLED&quot; |



