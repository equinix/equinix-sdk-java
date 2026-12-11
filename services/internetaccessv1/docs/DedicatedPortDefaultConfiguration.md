

# DedicatedPortDefaultConfiguration


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | **ProductCatalogRedundancy** |  |  [optional] |
|**useCase** | [**UseCaseEnum**](#UseCaseEnum) |  |  [optional] |
|**billing** | [**BillingEnum**](#BillingEnum) |  |  |
|**bandwidth** | **Integer** | in Mbps |  [optional] |
|**minBandwidthCommit** | **Integer** | in Mbps |  [optional] |
|**connection** | [**DedicatedPortDefaultConfigurationConnection**](DedicatedPortDefaultConfigurationConnection.md) |  |  |
|**routingProtocol** | [**DedicatedPortDefaultConfigurationRoutingProtocol**](DedicatedPortDefaultConfigurationRoutingProtocol.md) |  |  [optional] |



## Enum: UseCaseEnum

| Name | Value |
|---- | -----|
| MAIN | &quot;MAIN&quot; |
| BACKUP | &quot;BACKUP&quot; |
| MANAGEMENT_ACCESS | &quot;MANAGEMENT_ACCESS&quot; |



## Enum: BillingEnum

| Name | Value |
|---- | -----|
| FIXED | &quot;FIXED&quot; |
| USAGE_BASED | &quot;USAGE_BASED&quot; |
| BURST_BASED | &quot;BURST_BASED&quot; |



