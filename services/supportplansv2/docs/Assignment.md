

# Assignment

Customer assignment details. This information's is available for reseller

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**name** | **String** | Customer name of assigned plans |  [optional] |
|**accountNumber** | **String** | Customer account number of assigned plans |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Shows the current status of assignment. |  [optional] |
|**eligible** | **Boolean** | When &#x60;true&#x60;, plans can be assigned to customers |  [optional] |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| ASSIGNED | &quot;ASSIGNED&quot; |
| UNASSIGNED | &quot;UNASSIGNED&quot; |
| PENDING_ASSIGNED | &quot;PENDING_ASSIGNED&quot; |
| PENDING_UNASSIGNED | &quot;PENDING_UNASSIGNED&quot; |
| CANCELLED | &quot;CANCELLED&quot; |



