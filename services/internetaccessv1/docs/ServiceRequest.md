

# ServiceRequest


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
|**billing** | **BillingType** |  |  [optional] |
|**connections** | [**List&lt;Connection&gt;**](Connection.md) | Collection of service connections  |  |
|**draft** | **Boolean** |  |  [optional] |
|**routingProtocols** | [**List&lt;RoutingProtocolRequest&gt;**](RoutingProtocolRequest.md) | Collection of routing protocols  |  |
|**order** | [**ServiceOrderRequest**](ServiceOrderRequest.md) |  |  [optional] |
|**account** | [**CustomerBillingAccount**](CustomerBillingAccount.md) |  |  |
|**project** | [**Project**](Project.md) |  |  [optional] |



