

# EffectivePermissionsPermissionsInner

The caller has permission to perform any of the given actions. The resources field, when present, indicates that the actions apply only to the referenced resources (or any *except* the referenced resources). The condition field, when present, indicates that the actions apply only when the condition is true.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**actions** | **Set&lt;String&gt;** | A set of actions the caller is permitted to perform. |  |
|**resources** | [**EffectivePermissionsPermissionsInnerResources**](EffectivePermissionsPermissionsInnerResources.md) |  |  [optional] |
|**metroCodes** | [**EffectivePermissionsPermissionsInnerMetroCodes**](EffectivePermissionsPermissionsInnerMetroCodes.md) |  |  [optional] |
|**ibxIds** | [**EffectivePermissionsPermissionsInnerIbxIds**](EffectivePermissionsPermissionsInnerIbxIds.md) |  |  [optional] |
|**cageIds** | [**EffectivePermissionsPermissionsInnerCageIds**](EffectivePermissionsPermissionsInnerCageIds.md) |  |  [optional] |
|**condition** | **String** | A Cedar policy language expression that must be true for the actions to be performed. |  [optional] |



