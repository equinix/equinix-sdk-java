

# ServiceReadModel


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**href** | **URI** | Internet access URI |  |
|**uuid** | **UUID** | Equinix-assigned internet access identifier |  |
|**type** | **ServiceType** |  |  |
|**name** | **String** | Name of the service This name should only contain spaces, the characters \&quot;_\&quot;, \&quot;-\&quot;, letters or numbers. The name cannot start or end with a \&quot;-\&quot;. This name can have only maximum of 24 characters  |  |
|**description** | **String** | Description of the service |  [optional] |
|**bandwidth** | **Long** | Bandwidth of the service in Mbps |  |
|**billing** | **ServiceBilling** |  |  |
|**state** | **ServiceState** |  |  |
|**draft** | **Boolean** | Describes if the service is a draft |  |
|**useCase** | **ServiceUseCase** |  |  |
|**change** | [**Change**](Change.md) |  |  [optional] |
|**changeLog** | [**ChangeLog**](ChangeLog.md) |  |  |
|**connections** | [**List&lt;ConnectionReadModel&gt;**](ConnectionReadModel.md) |  |  |
|**routingProtocols** | [**List&lt;RoutingProtocolReadModel&gt;**](RoutingProtocolReadModel.md) |  |  |
|**account** | [**Account**](Account.md) |  |  |
|**project** | [**ProjectReadModel**](ProjectReadModel.md) |  |  |
|**order** | [**OrderReadModel**](OrderReadModel.md) |  |  [optional] |
|**tags** | **List&lt;String&gt;** |  |  [optional] |
|**links** | [**List&lt;Link&gt;**](Link.md) |  |  |



