

# CreateOidcProviderBody

Request body for registering a new OIDC provider.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**name** | **String** | A human-friendly name for the identity provider. |  |
|**trustedClientIds** | **List&lt;String&gt;** | List of OAuth 2.0 client ids for this provider that are permitted to exchange ID tokens for access tokens. The value of the &#x60;aud&#x60; claim in an ID token is checked against this list during token exchange. |  |
|**groupMembershipClaim** | **String** | Name of the claim in the ID tokens provided by this OIDC issuer whose value the STS should interpret as containing a user&#39;s group memberships, for authorization purposes. The value of the group membership claim in an ID token must be an array of strings, where each string is a unique, non-reassignable identifier for a group. When this property is not set, the STS does not interpret any claim from this provider as a group membership claim. |  [optional] |
|**issuerLocation** | **String** | The OIDC issuer location URL. |  |
|**idpPrefix** | **String** |  |  |



