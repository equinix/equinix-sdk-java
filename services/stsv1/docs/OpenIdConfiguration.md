

# OpenIdConfiguration

An OpenID Connect discovery document (RFC 8414).

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**issuer** | **String** | Issuer identifier URI. |  |
|**jwksUri** | **String** | URI of the JSON Web Key Set. |  |
|**tokenEndpoint** | **String** | URI of the token endpoint. |  |
|**claimsSupported** | **List&lt;String&gt;** | List of claim names the provider supports. |  |
|**responseTypesSupported** | **List&lt;String&gt;** | List of supported response types. |  |
|**subjectTypesSupported** | **List&lt;String&gt;** | List of supported subject identifier types. |  |
|**idTokenSigningAlgValuesSupported** | **List&lt;String&gt;** | List of JWS signing algorithms supported for the ID token. |  |



