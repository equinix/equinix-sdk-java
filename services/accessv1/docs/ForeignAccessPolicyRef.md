

# ForeignAccessPolicyRef

A reference to a foreign access policy ERN, with optional conditions.    The :foreign-access-policy value must be an AccessPolicy ERN (not a    permission set ERN).

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**foreignAccessPolicy** | **String** | Equinix resource name, a universally unique identifier for a resource across all clouds, regions, and   services. Formatted as   \&quot;ern:&amp;lt;cloudId&amp;gt;:&amp;lt;serviceId&amp;gt;:&amp;lt;regionId&amp;gt;:&amp;lt;projectId&amp;gt;:&amp;lt;resourceType&amp;gt;:&amp;lt;resourceId&amp;gt;\&quot;. |  |
|**condition** | **String** |  |  [optional] |
|**ibxLocationCondition** | [**IbxLocationCondition**](IbxLocationCondition.md) |  |  [optional] |



