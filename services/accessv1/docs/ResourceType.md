

# ResourceType

A resource type definition registered within a project.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**updatedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**createdBy** | **String** | A string indicating the principal who invoked an operation to create the resource. |  [optional] |
|**createdAt** | **String** | A string timestamp indicating when the resource was created. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**resourceType** | **String** | Identifies a resource type within a service, formatted as \&quot;resourcetype:&lt;typeName&gt;\&quot;. |  |
|**rev** | **String** | An opaque string that represents the revision of a given resource. Each time the resource is updated, this value   changes. |  |
|**approvedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**ern** | **String** | Equinix resource name, a universally unique identifier for a resource across all clouds, regions, and   services. Formatted as   \&quot;ern:&amp;lt;cloudId&amp;gt;:&amp;lt;serviceId&amp;gt;:&amp;lt;regionId&amp;gt;:&amp;lt;projectId&amp;gt;:&amp;lt;resourceType&amp;gt;:&amp;lt;resourceId&amp;gt;\&quot;. |  |
|**updatedBy** | **String** | A string indicating the principal who last invoked an operation to update the resource. |  [optional] |
|**attributes** | [**AttributeSet**](AttributeSet.md) | Identify the attributes which are included on this resource                                          type. |  [optional] |
|**approvedBy** | **String** | A string indicating the principal who invoked an operation to approve the resource. |  [optional] |



