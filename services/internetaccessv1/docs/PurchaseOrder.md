

# PurchaseOrder


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | **PurchaseOrderType** |  |  |
|**number** | **String** | Purchase order number |  |
|**account** | [**PurchaseOrderAccount**](PurchaseOrderAccount.md) |  |  |
|**categories** | [**List&lt;CategoriesEnum&gt;**](#List&lt;CategoriesEnum&gt;) |  |  |
|**locations** | [**List&lt;PurchaseOrderLocations&gt;**](PurchaseOrderLocations.md) |  |  |
|**amount** | **Double** | Amount |  |
|**startDate** | **LocalDate** | Start date in YYYY-MM-DD format |  [optional] |
|**endDate** | **LocalDate** | End date in YYYY-MM-DD format |  [optional] |
|**description** | **String** | Purchase order description |  [optional] |
|**draft** | **Boolean** | Is draft |  |
|**status** | **PurchaseOrderStatus** |  |  [optional] |
|**currency** | **CurrencyCode** |  |  |



## Enum: List&lt;CategoriesEnum&gt;

| Name | Value |
|---- | -----|
| ALL_SERVICES | &quot;ALL_SERVICES&quot; |
| INTERCONNECTION | &quot;INTERCONNECTION&quot; |
| NETWORK | &quot;NETWORK&quot; |
| POWER | &quot;POWER&quot; |
| SPACE | &quot;SPACE&quot; |
| SMART_HANDS | &quot;SMART_HANDS&quot; |
| SERVICES | &quot;SERVICES&quot; |



