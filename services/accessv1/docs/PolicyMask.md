

# PolicyMask

A project-scoped policy mask controlling which managed policies and permission sets    are available within a project.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**description** | **String** |  |  [optional] |
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**managedPermissionSets** | [**PolicyMaskAllOfManagedPermissionSets**](PolicyMaskAllOfManagedPermissionSets.md) |  |  [optional] |
|**updatedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**createdBy** | **String** | A string indicating the principal who invoked an operation to create the resource. |  [optional] |
|**createdAt** | **String** | A string timestamp indicating when the resource was created. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**rev** | **String** | An opaque string that represents the revision of a given resource. Each time the resource is updated, this value   changes. |  |
|**ern** | **String** | Equinix resource name, a universally unique identifier for a resource across all clouds, regions, and   services. Formatted as   \&quot;ern:&amp;lt;cloudId&amp;gt;:&amp;lt;serviceId&amp;gt;:&amp;lt;regionId&amp;gt;:&amp;lt;projectId&amp;gt;:&amp;lt;resourceType&amp;gt;:&amp;lt;resourceId&amp;gt;\&quot;. |  |
|**disabledPolicy** | [**DisabledPolicyEnum**](#DisabledPolicyEnum) |  |  [optional] |
|**updatedBy** | **String** | A string indicating the principal who last invoked an operation to update the resource. |  [optional] |
|**policyMaskId** | **String** | Uniquely identifies a policy mask globally or within a governing project. |  |
|**managedPolicies** | [**PolicyMaskAllOfManagedPolicies**](PolicyMaskAllOfManagedPolicies.md) |  |  [optional] |
|**subtract** | [**CreatePolicyMaskBodySubtract**](CreatePolicyMaskBodySubtract.md) |  |  [optional] |



## Enum: DisabledPolicyEnum

| Name | Value |
|---- | -----|
| TRUE | &quot;true&quot; |



