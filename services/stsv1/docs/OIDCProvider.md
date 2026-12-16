

# OIDCProvider

Represents a trust relationship with an OpenID Connect Identity Provider.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**jwks** | [**OIDCProviderJwks**](OIDCProviderJwks.md) |  |  |
|**idpId** | **String** | Uniquely identifies a trusted Identity Provider within a root project. |  |
|**updatedAt** | **String** | A string timestamp indicating when the resource was last updated. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  [optional] |
|**createdBy** | **String** | A string indicating the principal who invoked an operation to create the resource. |  |
|**issuerLocation** | **String** | The OIDC issuer location URL. |  |
|**name** | **String** | A human-friendly name for the identity provider. |  |
|**createdAt** | **String** | A string timestamp indicating when the resource was created. Formatted like: \&quot;2025-02-12T17:24:19.033772087Z\&quot; |  |
|**issuerUri** | **String** | The value of the &#x60;iss&#x60; claim as returned by this provider. Must be unique within the root project. |  |
|**rev** | **String** | An opaque string that represents the revision of a given resource. Each time the resource is updated, this value   changes. |  |
|**updatedBy** | **String** | A string indicating the principal who last invoked an operation to update the resource. |  [optional] |
|**status** | **ProviderStatus** |  |  |
|**groupMembershipClaim** | **String** | Name of the claim in the ID tokens provided by this OIDC issuer whose value the STS should interpret as containing a user&#39;s group memberships, for authorization purposes. The value of the group membership claim in an ID token must be an array of strings, where each string is a unique, non-reassignable identifier for a group. When this property is not set, the STS does not interpret any claim from this provider as a group membership claim. |  [optional] |
|**trustedClientIds** | **List&lt;String&gt;** | List of OAuth 2.0 client ids for this provider that are permitted to exchange ID tokens for access tokens. The value of the &#x60;aud&#x60; claim in an ID token is checked against this list during token exchange. |  |
|**jwksRetrievedAt** | **String** | Timestamp string formatted like: \&quot;2025-02-13T17:10:00.864707507Z\&quot;. |  |



