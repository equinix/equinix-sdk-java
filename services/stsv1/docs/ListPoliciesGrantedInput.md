

# ListPoliciesGrantedInput

Input for listing the access policies granted to a subject token within a project.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**projectId** | **String** | Globally unique identifier of a project. |  |
|**subjectToken** | **String** | An ID or access token indicating the subject to list granted access policies for |  |
|**subjectTokenType** | [**SubjectTokenTypeEnum**](#SubjectTokenTypeEnum) | Indicates whether the subject token is an ID token or access token |  |
|**pageSize** | **Integer** | When paging through results, this is an integer indicating the maximum number of results to return. Note, it is   possible for fewer results to be returned even when the end of the result set has not been reached. |  [optional] |
|**pageToken** | **String** | When paging through results, the PageToken is an opaque indicator that identifies a page. |  [optional] |



## Enum: SubjectTokenTypeEnum

| Name | Value |
|---- | -----|
| URN_IETF_PARAMS_OAUTH_TOKEN_TYPE_ID_TOKEN | &quot;urn:ietf:params:oauth:token-type:id_token&quot; |



