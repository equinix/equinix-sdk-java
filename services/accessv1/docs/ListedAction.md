

# ListedAction

A single action available on a service, including its identifier.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**serviceAspect** | **ServiceAspect** |  |  |
|**rbacPermission** | [**RBACPermission**](RBACPermission.md) |  |  [optional] |
|**permissionCodes** | [**Map&lt;String, ListedActionPermissionCodesValue&gt;**](ListedActionPermissionCodesValue.md) |  |  [optional] |
|**attributes** | [**AttributeSet**](AttributeSet.md) | Identify the attributes which are included on this action. |  [optional] |
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**actionId** | **String** | Id of an action, unique across all aspects of its service |  |



