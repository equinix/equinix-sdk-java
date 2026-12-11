

# AccessPolicyGrant

A grant associating a grantee with an access policy.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**grantId** | **String** | Uniquely identifies an access policy grant. |  |
|**accessPolicyId** | [**ListGrantsAccessPolicyIdParameterOneOf**](ListGrantsAccessPolicyIdParameterOneOf.md) |  |  |
|**accessPolicyErn** | **String** | Equinix resource name, a universally unique identifier for a resource across all clouds, regions, and   services. Formatted as   \&quot;ern:&amp;lt;cloudId&amp;gt;:&amp;lt;serviceId&amp;gt;:&amp;lt;regionId&amp;gt;:&amp;lt;projectId&amp;gt;:&amp;lt;resourceType&amp;gt;:&amp;lt;resourceId&amp;gt;\&quot;. |  |
|**grantee** | [**Grantee**](Grantee.md) |  |  |
|**createdBy** | **String** | A string indicating the principal who invoked an operation to create the resource. |  |
|**createdAt** | **String** | A string timestamp indicating when the resource was created. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  |



