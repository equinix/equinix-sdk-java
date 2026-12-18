

# RoleDetails

A named set of Role Actions that can be granted to a principal.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**roleId** | **String** | Uniquely identifies an access policy within a project. |  |
|**name** | **String** |  |  |
|**description** | **String** |  |  |
|**assignmentScopeTypes** | **Set&lt;String&gt;** | This Role may be assigned to a scope of any of these types. |  |
|**permissions** | [**Set&lt;RoleDetailsPermissionsInner&gt;**](RoleDetailsPermissionsInner.md) | List of permissions assigned to this role |  |



