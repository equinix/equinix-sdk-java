

# RouteAggregationChangeData


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**uuid** | **String** | Uniquely identifies a change |  |
|**type** | [**TypeEnum**](#TypeEnum) | Type of change |  |
|**href** | **URI** | Route AGGREGATION Change URI |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Current outcome of the change flow |  [optional] |
|**createdBy** | **String** | Created by User Key |  [optional] |
|**createdDateTime** | **OffsetDateTime** | Set when change flow starts |  [optional] |
|**updatedBy** | **String** | Updated by User Key |  [optional] |
|**updatedDateTime** | **OffsetDateTime** | Set when change object is updated |  [optional] |
|**information** | **String** | Additional information |  [optional] |
|**data** | [**RouteAggregationsChangeOperation**](RouteAggregationsChangeOperation.md) |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| IPV4_PREFIX_AGGREGATION_UPDATE | &quot;BGP_IPv4_PREFIX_AGGREGATION_UPDATE&quot; |
| IPV4_PREFIX_AGGREGATION_CREATION | &quot;BGP_IPv4_PREFIX_AGGREGATION_CREATION&quot; |
| IPV4_PREFIX_AGGREGATION_DELETION | &quot;BGP_IPv4_PREFIX_AGGREGATION_DELETION&quot; |
| IPV6_PREFIX_AGGREGATION_UPDATE | &quot;BGP_IPv6_PREFIX_AGGREGATION_UPDATE&quot; |
| IPV6_PREFIX_AGGREGATION_CREATION | &quot;BGP_IPv6_PREFIX_AGGREGATION_CREATION&quot; |
| IPV6_PREFIX_AGGREGATION_DELETION | &quot;BGP_IPv6_PREFIX_AGGREGATION_DELETION&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| COMPLETED | &quot;COMPLETED&quot; |
| FAILED | &quot;FAILED&quot; |
| REQUESTED | &quot;REQUESTED&quot; |



