

# ServicePrice

Properties of this object can be used in search in form of JsonPointers unless speficied otherwise.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**uuid** | **UUID** | Unique identifier assigned to the service. Either the uuid or the remaining attributes must be supplied. |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) | Service type. SINGLE_PORT - internet access with single connection; DUAL_PORT - internet access with two redundant connections. |  [optional] |
|**bandwidth** | **Integer** | Connection bandwidth (Mbps). |  [optional] |
|**minBandwidthCommit** | **Integer** | Minimum bandwidth commit (Mbps). Used in case of Burst Based billing. |  [optional] |
|**billing** | [**BillingEnum**](#BillingEnum) | Billing type. |  [optional] |
|**useCase** | [**UseCaseEnum**](#UseCaseEnum) |  |  [optional] |
|**connection** | [**ConnectionPrice**](ConnectionPrice.md) |  |  [optional] |
|**routingProtocol** | [**RoutingProtocol**](RoutingProtocol.md) |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| SINGLE_PORT | &quot;SINGLE_PORT&quot; |
| DUAL_PORT | &quot;DUAL_PORT&quot; |



## Enum: BillingEnum

| Name | Value |
|---- | -----|
| FIXED | &quot;FIXED&quot; |
| USAGE_BASED | &quot;USAGE_BASED&quot; |
| BURST_BASED | &quot;BURST_BASED&quot; |



## Enum: UseCaseEnum

| Name | Value |
|---- | -----|
| MAIN | &quot;MAIN&quot; |
| BACKUP | &quot;BACKUP&quot; |
| MANAGEMENT_ACCESS | &quot;MANAGEMENT_ACCESS&quot; |



