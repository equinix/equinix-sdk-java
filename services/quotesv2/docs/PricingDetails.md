

# PricingDetails

Pricing details for a particular service or product. This can be of recurring and non-recurring charges. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**value** | **BigDecimal** | To be used with &#x60;valueType&#x60; and &#x60;type&#x60;. Can be used to denote price or discount for an order or service |  [optional] |
|**valueType** | [**ValueTypeEnum**](#ValueTypeEnum) | To indicate if &#x60;value&#x60; is of absolute or percentage value. i.e Use &#x60;ABSOLUTE&#x60; for $50 or &#x60;PERCENTAGE&#x60; for 50% |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) | To indicate the type of &#x60;value&#x60; and &#x60;valueType. |  [optional] |



## Enum: ValueTypeEnum

| Name | Value |
|---- | -----|
| ABSOLUTE | &quot;ABSOLUTE&quot; |
| PERCENTAGE | &quot;PERCENTAGE&quot; |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| ONE_TIME_CHARGE | &quot;ONE_TIME_CHARGE&quot; |
| MONTHLY_CHARGE | &quot;MONTHLY_CHARGE&quot; |
| MONTHLY_DISCOUNT | &quot;MONTHLY_DISCOUNT&quot; |
| ONE_TIME_DISCOUNT | &quot;ONE_TIME_DISCOUNT&quot; |
| NET_MONTHLY_CHARGE | &quot;NET_MONTHLY_CHARGE&quot; |
| NET_ONE_TIME_CHARGE | &quot;NET_ONE_TIME_CHARGE&quot; |
| TAX | &quot;TAX&quot; |



