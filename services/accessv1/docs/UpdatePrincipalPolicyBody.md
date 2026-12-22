

# UpdatePrincipalPolicyBody

Request body for updating a principal policy.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**permissions** | [**Set&lt;ManagedPermissionSetRef&gt;**](ManagedPermissionSetRef.md) |  |  |
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**description** | **String** |  |  [optional] |
|**allowBadRefs** | [**AllowBadRefsEnum**](#AllowBadRefsEnum) | Indicates that the principal policy should be                      updated even if it includes invalid references to permission                      objects. Setting to \&quot;existing\&quot; will allow existing invalid                      references to remain, but will complain if new invalid                      references are introduced. Setting to \&quot;additional\&quot; will                      allow both existing and new invalid references to be                      accepted without complaint. |  [optional] |
|**lastRev** | **String** | An opaque string that represents the expected revision of a given resource. This is provided when a resource is   updated so that if a concurrent update has occurred since the resource was read, then the collision will be detected. |  |



## Enum: AllowBadRefsEnum

| Name | Value |
|---- | -----|
| EXISTING | &quot;existing&quot; |
| ADDITIONAL | &quot;additional&quot; |



