

# SearchCondition


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**property** | **String** | Field name |  |
|**operator** | [**OperatorEnum**](#OperatorEnum) | Condition used to compare the property and the value(s). |  |
|**values** | **List&lt;String&gt;** | Array of values to be compared with the field. |  |



## Enum: OperatorEnum

| Name | Value |
|---- | -----|
| LESS_THAN_OR_EQUAL_TO | &quot;&lt;&#x3D;&quot; |
| GREATER_THAN_OR_EQUAL_TO | &quot;&gt;&#x3D;&quot; |
| LIKE | &quot;LIKE&quot; |
| IN | &quot;IN&quot; |
| EQUAL | &quot;&#x3D;&quot; |
| NOT_EQUAL | &quot;!&#x3D;&quot; |



