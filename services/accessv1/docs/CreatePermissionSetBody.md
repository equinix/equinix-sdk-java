

# CreatePermissionSetBody

Request body for creating a permission set.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**description** | **String** |  |  [optional] |
|**permissions** | [**Set&lt;UserRectSetInner&gt;**](UserRectSetInner.md) | A set of permissions, each of which may be an inline permission, a permission set reference,   or a foreign access policy reference. |  |
|**intersect** | [**Set&lt;UserRectSetInner&gt;**](UserRectSetInner.md) | Entries must appear in both the &#x60;intersect&#x60; field and the &#x60;permissions&#x60; to be in the                 results from this permission object. |  [optional] |
|**subtract** | [**Set&lt;InlinePermission&gt;**](InlinePermission.md) | Entries in the &#x60;subtract&#x60; field are not included in the results from this permission                object. |  [optional] |
|**permissionSetId** | **String** | Uniquely identifies a PermissionSet within a project. |  |
|**allowBadRefs** | [**AllowBadRefsEnum**](#AllowBadRefsEnum) | Indicates that the permission set should be created even if it includes   invalid references to permission objects. |  [optional] |



## Enum: AllowBadRefsEnum

| Name | Value |
|---- | -----|
| ADDITIONAL | &quot;additional&quot; |



