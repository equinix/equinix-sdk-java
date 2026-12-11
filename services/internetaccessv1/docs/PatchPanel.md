

# PatchPanel


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**number** | **String** |  |  |
|**customerRefNumber** | **String** |  |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) |  |  |
|**prewired** | **Boolean** |  |  |
|**availablePortsCount** | **Integer** |  |  [optional] |
|**availablePorts** | **List&lt;Integer&gt;** |  |  |
|**ownedPortsCount** | **Integer** |  |  [optional] |
|**ownedPorts** | [**List&lt;PatchPanelOwnedPorts&gt;**](PatchPanelOwnedPorts.md) |  |  |
|**mediaTypes** | **List&lt;String&gt;** |  |  |
|**dedicatedMediaType** | **String** |  |  |
|**cage** | [**CageRef**](CageRef.md) |  |  |
|**cabinet** | [**CabinetRef**](CabinetRef.md) |  |  |
|**location** | [**Location**](Location.md) |  |  |
|**account** | [**SecureCageAccount**](SecureCageAccount.md) |  |  |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| EQUINIX_PROVIDED | &quot;EQUINIX_PROVIDED&quot; |
| CUSTOMER_PROVIDED | &quot;CUSTOMER_PROVIDED&quot; |
| PREWIRE_PANEL_INFRASTRUCTURE | &quot;PREWIRE_PANEL_INFRASTRUCTURE&quot; |
| EQUINIX_INFRASTRUCTURE | &quot;EQUINIX_INFRASTRUCTURE&quot; |



