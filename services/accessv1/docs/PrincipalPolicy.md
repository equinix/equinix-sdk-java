

# PrincipalPolicy

A policy specific to a principal within a governance domain.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**description** | **String** |  |  [optional] |
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**updatedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**userPrincipal** | **String** | Globally unique string identifier for a principal formatted like \&quot;principal:...\&quot;. |  |
|**permissions** | [**Set&lt;ManagedPermissionSetRef&gt;**](ManagedPermissionSetRef.md) |  |  |
|**createdBy** | **String** | A string indicating the principal who invoked an operation to create the resource. |  [optional] |
|**createdAt** | **String** | A string timestamp indicating when the resource was created. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**rev** | **String** | An opaque string that represents the revision of a given resource. Each time the resource is updated, this value   changes. |  |
|**approvedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**disabledPolicy** | [**DisabledPolicyEnum**](#DisabledPolicyEnum) |  |  [optional] |
|**updatedBy** | **String** | A string indicating the principal who last invoked an operation to update the resource. |  [optional] |
|**approvedBy** | **String** | A string indicating the principal who invoked an operation to approve the resource. |  [optional] |



## Enum: DisabledPolicyEnum

| Name | Value |
|---- | -----|
| TRUE | &quot;true&quot; |



