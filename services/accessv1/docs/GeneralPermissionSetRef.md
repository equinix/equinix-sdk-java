

# GeneralPermissionSetRef

A reference to a permission set, with optional conditions.    Accepts a PermissionSetId (\"permissionset:...\"), ManagedPermissionSetId    (\"managedset:...\"), or a local permission-set ERN with resource-type    PermissionSet or ManagedPermissionSet. Foreign permission-set ERNs are    not supported; use ForeignAccessPolicyRef instead.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**permissionSet** | [**GeneralPermissionSetRefPermissionSet**](GeneralPermissionSetRefPermissionSet.md) |  |  |
|**condition** | **String** |  |  [optional] |
|**ibxLocationCondition** | [**IbxLocationCondition**](IbxLocationCondition.md) |  |  [optional] |



