

# LoaCriterion

Search criterion item

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**property** | [**PropertyEnum**](#PropertyEnum) | Search property name |  [optional] |
|**operator** | [**OperatorEnum**](#OperatorEnum) | Criterion operator |  [optional] |
|**values** | **List&lt;String&gt;** | Criterion values |  [optional] |



## Enum: PropertyEnum

| Name | Value |
|---- | -----|
| TOKEN | &quot;/token&quot; |
| PRODUCTS_ZSIDE_PATCHPANEL_LOCATION_IBX | &quot;/products/zSide/patchPanel/location/ibx&quot; |
| STATE | &quot;/state&quot; |
| PROVIDER_NAME | &quot;/provider/name&quot; |
| REQUESTOR_NAME | &quot;/requestor/name&quot; |
| PROVIDER_ORGIDS | &quot;/provider/orgIds&quot; |
| REQUESTOR_ORGIDS | &quot;/requestor/orgIds&quot; |



## Enum: OperatorEnum

| Name | Value |
|---- | -----|
| EQUAL | &quot;&#x3D;&quot; |
| IN | &quot;IN&quot; |
| LIKE | &quot;LIKE&quot; |
| CONTAINS | &quot;CONTAINS&quot; |



