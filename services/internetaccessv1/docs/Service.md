

# Service


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**tags** | **List&lt;String&gt;** |  |  [optional] |
|**type** | **ServiceType** |  |  |
|**useCase** | **UseCaseType** |  |  |
|**name** | **String** | Name of the service instance  |  |
|**description** | **String** | Description of the service instance  |  [optional] |
|**bandwidth** | **Integer** | Service bandwidth in Mbps  |  |
|**minBandwidthCommit** | **Integer** | Service min bandwidth commit in Mbps  |  [optional] |
|**uuid** | **UUID** |  |  |
|**account** | [**CustomerBillingAccount**](CustomerBillingAccount.md) |  |  [optional] |
|**billing** | **BillingType** |  |  |
|**changeLog** | [**ServiceChangeLog**](ServiceChangeLog.md) |  |  [optional] |
|**draft** | **Boolean** |  |  |
|**links** | [**List&lt;Link&gt;**](Link.md) |  |  [optional] |
|**order** | [**ServiceOrderReference**](ServiceOrderReference.md) |  |  [optional] |
|**project** | [**ProjectReference**](ProjectReference.md) |  |  [optional] |
|**state** | **ServiceState** |  |  |



