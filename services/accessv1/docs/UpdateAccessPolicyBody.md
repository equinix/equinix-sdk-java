

# UpdateAccessPolicyBody

Request body for updating an access policy.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**description** | **String** |  |  [optional] |
|**permissions** | [**Set&lt;UserRectSetInner&gt;**](UserRectSetInner.md) | A set of permissions, each of which may be an inline permission, a permission set reference,   or a foreign access policy reference. |  |
|**intersect** | [**Set&lt;UserRectSetInner&gt;**](UserRectSetInner.md) | Entries must appear in both the &#x60;intersect&#x60; field and the &#x60;permissions&#x60; to be in the                 results from this permission object. |  [optional] |
|**subtract** | [**Set&lt;InlinePermission&gt;**](InlinePermission.md) | Entries in the &#x60;subtract&#x60; field are not included in the results from this permission                object. |  [optional] |
|**allowBadRefs** | [**AllowBadRefsEnum**](#AllowBadRefsEnum) | Indicates that the access policy should be updated even if it includes                                 invalid references to permission objects. Setting to \&quot;existing\&quot; will allow existing                                 invalid references to remain, but will complain if new invalid references are                                 introduced. Setting to \&quot;additional\&quot; will allow both existing and new invalid                                 references to be accepted without complaint. |  [optional] |
|**lastRev** | **String** | An opaque string that represents the expected revision of a given resource. This is provided when a resource is   updated so that if a concurrent update has occurred since the resource was read, then the collision will be detected. |  |



## Enum: AllowBadRefsEnum

| Name | Value |
|---- | -----|
| EXISTING | &quot;existing&quot; |
| ADDITIONAL | &quot;additional&quot; |



