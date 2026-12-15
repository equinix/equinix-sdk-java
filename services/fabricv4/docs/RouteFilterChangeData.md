

# RouteFilterChangeData


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**uuid** | **String** | Uniquely identifies a change |  |
|**type** | [**TypeEnum**](#TypeEnum) | Type of change |  |
|**href** | **URI** | Route filter change URI |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Current outcome of the change flow |  [optional] |
|**createdBy** | **String** | Created by user key |  [optional] |
|**createdDateTime** | **OffsetDateTime** | Set when change flow starts |  [optional] |
|**updatedBy** | **String** | Updated by user key |  [optional] |
|**updatedDateTime** | **OffsetDateTime** | Set when change object is updated |  [optional] |
|**information** | **String** | Additional information |  [optional] |
|**data** | [**RouteFiltersChangeOperation**](RouteFiltersChangeOperation.md) |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| IPV4_PREFIX_FILTER_UPDATE | &quot;BGP_IPv4_PREFIX_FILTER_UPDATE&quot; |
| IPV4_PREFIX_FILTER_CREATION | &quot;BGP_IPv4_PREFIX_FILTER_CREATION&quot; |
| IPV4_PREFIX_FILTER_DELETION | &quot;BGP_IPv4_PREFIX_FILTER_DELETION&quot; |
| IPV6_PREFIX_FILTER_UPDATE | &quot;BGP_IPv6_PREFIX_FILTER_UPDATE&quot; |
| IPV6_PREFIX_FILTER_CREATION | &quot;BGP_IPv6_PREFIX_FILTER_CREATION&quot; |
| IPV6_PREFIX_FILTER_DELETION | &quot;BGP_IPv6_PREFIX_FILTER_DELETION&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| COMPLETED | &quot;COMPLETED&quot; |
| FAILED | &quot;FAILED&quot; |
| REQUESTED | &quot;REQUESTED&quot; |



