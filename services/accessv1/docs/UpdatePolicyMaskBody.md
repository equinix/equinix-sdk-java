

# UpdatePolicyMaskBody

Request body for updating a policy mask.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**managedPolicies** | [**PolicyMaskAllOfManagedPolicies**](PolicyMaskAllOfManagedPolicies.md) |  |  [optional] |
|**managedPermissionSets** | [**PolicyMaskAllOfManagedPermissionSets**](PolicyMaskAllOfManagedPermissionSets.md) |  |  [optional] |
|**subtract** | [**CreatePolicyMaskBodySubtract**](CreatePolicyMaskBodySubtract.md) |  |  [optional] |
|**tags** | **Map&lt;String, String&gt;** | Additional user-controlled data about this resource. |  |
|**description** | **String** |  |  [optional] |
|**lastRev** | **String** | An opaque string that represents the expected revision of a given resource. This is provided when a resource is   updated so that if a concurrent update has occurred since the resource was read, then the collision will be detected. |  |



