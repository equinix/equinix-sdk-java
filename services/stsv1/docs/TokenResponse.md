

# TokenResponse

A successful OAuth 2.0 token response.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**accessToken** | **String** | The issued access token. |  |
|**issuedTokenType** | [**IssuedTokenTypeEnum**](#IssuedTokenTypeEnum) | The type of the issued token. |  |
|**tokenType** | [**TokenTypeEnum**](#TokenTypeEnum) | The token type, e.g. Bearer. |  |
|**expiresIn** | **Integer** | Lifetime of the token in seconds. |  |



## Enum: IssuedTokenTypeEnum

| Name | Value |
|---- | -----|
| URN_IETF_PARAMS_OAUTH_TOKEN_TYPE_ACCESS_TOKEN | &quot;urn:ietf:params:oauth:token-type:access_token&quot; |



## Enum: TokenTypeEnum

| Name | Value |
|---- | -----|
| BEARER | &quot;Bearer&quot; |
| DPOP | &quot;DPoP&quot; |



