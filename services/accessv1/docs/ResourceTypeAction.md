

# ResourceTypeAction

A named action defined on a resource type within a service.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**createdBy** | **String** | A string indicating the principal who invoked an operation to create the resource. |  [optional] |
|**createdAt** | **String** | A string timestamp indicating when the resource was created. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**resourceType** | **String** | Identifies a resource type within a service, formatted as \&quot;resourcetype:&lt;typeName&gt;\&quot;. |  [optional] |
|**resourceTypeErn** | **String** | Equinix resource name, a universally unique identifier for a resource across all clouds, regions, and   services. Formatted as   \&quot;ern:&amp;lt;cloudId&amp;gt;:&amp;lt;serviceId&amp;gt;:&amp;lt;regionId&amp;gt;:&amp;lt;projectId&amp;gt;:&amp;lt;resourceType&amp;gt;:&amp;lt;resourceId&amp;gt;\&quot;. |  |
|**action** | **String** | Id of an action, unique across all aspects of its service |  |
|**rev** | **String** | An opaque string that represents the revision of a given resource. Each time the resource is updated, this value   changes. |  |



