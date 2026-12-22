

# AccessPolicy

A set of permissions that is granted to principals, groups, or other projects.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**description** | **String** |  |  [optional] |
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**updatedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**permissions** | [**Set&lt;UserRectSetInner&gt;**](UserRectSetInner.md) | A set of permissions, each of which may be an inline permission, a permission set reference,   or a foreign access policy reference. |  |
|**createdBy** | **String** | A string indicating the principal who invoked an operation to create the resource. |  [optional] |
|**createdAt** | **String** | A string timestamp indicating when the resource was created. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**rev** | **String** | An opaque string that represents the revision of a given resource. Each time the resource is updated, this value   changes. |  |
|**approvedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**ern** | **String** | Equinix resource name, a universally unique identifier for a resource across all clouds, regions, and   services. Formatted as   \&quot;ern:&amp;lt;cloudId&amp;gt;:&amp;lt;serviceId&amp;gt;:&amp;lt;regionId&amp;gt;:&amp;lt;projectId&amp;gt;:&amp;lt;resourceType&amp;gt;:&amp;lt;resourceId&amp;gt;\&quot;. |  |
|**disabledPolicy** | [**DisabledPolicyEnum**](#DisabledPolicyEnum) |  |  [optional] |
|**updatedBy** | **String** | A string indicating the principal who last invoked an operation to update the resource. |  [optional] |
|**managed** | [**ManagedEnum**](#ManagedEnum) |  |  [optional] |
|**intersect** | [**Set&lt;UserRectSetInner&gt;**](UserRectSetInner.md) | Entries must appear in both the &#x60;intersect&#x60; field and the &#x60;permissions&#x60; to be in the                 results from this permission object. |  [optional] |
|**subtract** | [**Set&lt;InlinePermission&gt;**](InlinePermission.md) | Entries in the &#x60;subtract&#x60; field are not included in the results from this permission                object. |  [optional] |
|**accessPolicyId** | [**ListGrantsAccessPolicyIdParameterOneOf**](ListGrantsAccessPolicyIdParameterOneOf.md) |  |  |
|**approvedBy** | **String** | A string indicating the principal who invoked an operation to approve the resource. |  [optional] |



## Enum: DisabledPolicyEnum

| Name | Value |
|---- | -----|
| TRUE | &quot;true&quot; |



## Enum: ManagedEnum

| Name | Value |
|---- | -----|
| TRUE | &quot;true&quot; |



