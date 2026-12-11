

# EffectivePermissions

The effective permissions granted to a principal within a project for a service.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**principalId** | **String** | Globally unique string identifier for a principal formatted like \&quot;principal:...\&quot;. |  |
|**projectId** | **String** | Globally unique identifier of a project. |  |
|**serviceId** | **String** | Fully qualified, universally unique id of a service. Starts with the NamespaceId. Formatted like   \&quot;service:&amp;lt;namespace&amp;gt;/&amp;lt;service&amp;gt;\&quot;. |  |
|**accessPolicyIds** | [**Set&lt;ListGrantsAccessPolicyIdParameterOneOf&gt;**](ListGrantsAccessPolicyIdParameterOneOf.md) |  |  [optional] |
|**permissions** | [**Set&lt;EffectivePermissionsPermissionsInner&gt;**](EffectivePermissionsPermissionsInner.md) |  |  |



