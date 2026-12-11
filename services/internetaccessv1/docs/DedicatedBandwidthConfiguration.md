

# DedicatedBandwidthConfiguration


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**useCase** | [**UseCaseEnum**](#UseCaseEnum) |  |  |
|**bandwidth** | **Integer** | in Mbps |  |
|**minBandwidthCommit** | **Integer** | in Mbps |  [optional] |
|**billing** | [**BillingEnum**](#BillingEnum) |  |  [optional] |
|**connection** | [**DedicatedBandwidthConfigurationConnection**](DedicatedBandwidthConfigurationConnection.md) |  |  |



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



