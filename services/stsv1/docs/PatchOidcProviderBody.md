

# PatchOidcProviderBody

Request body for updating an existing OIDC provider.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**name** | **String** | A human-friendly name for the identity provider. |  [optional] |
|**trustedClientIds** | **List&lt;String&gt;** | List of OAuth 2.0 client ids for this provider that are permitted to exchange ID tokens for access tokens. The value of the &#x60;aud&#x60; claim in an ID token is checked against this list during token exchange. |  [optional] |
|**groupMembershipClaim** | [**PatchOidcProviderBodyGroupMembershipClaim**](PatchOidcProviderBodyGroupMembershipClaim.md) |  |  [optional] |
|**lastRev** | **String** | An opaque string that represents the expected revision of a given resource. This is provided when a resource is   updated so that if a concurrent update has occurred since the resource was read, then the collision will be detected. |  |



