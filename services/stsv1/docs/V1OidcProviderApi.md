# V1OidcProviderApi

All URIs are relative to *https://sts.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createOidcProvider**](V1OidcProviderApi.md#createOidcProvider) | **POST** /v1/projects/{projectId}/oidcProviders | Create OIDC Provider |
| [**deleteOidcProvider**](V1OidcProviderApi.md#deleteOidcProvider) | **DELETE** /v1/projects/{projectId}/oidcProviders/{idpId} | Delete OIDC Provider |
| [**pageOidcProviders**](V1OidcProviderApi.md#pageOidcProviders) | **GET** /v1/projects/{projectId}/oidcProviders | List OIDC Providers |
| [**patchOidcProvider**](V1OidcProviderApi.md#patchOidcProvider) | **PATCH** /v1/projects/{projectId}/oidcProviders/{idpId} | Patch OIDC Provider |
| [**resumeOidcProvider**](V1OidcProviderApi.md#resumeOidcProvider) | **POST** /v1/projects/{projectId}/oidcProviders/{idpId}/resume | Resume OIDC Provider |
| [**suspendOidcProvider**](V1OidcProviderApi.md#suspendOidcProvider) | **POST** /v1/projects/{projectId}/oidcProviders/{idpId}/suspend | Suspend OIDC Provider |


<a id="createOidcProvider"></a>
# **createOidcProvider**
> OIDCProvider createOidcProvider(projectId, createOidcProviderBody)

Create OIDC Provider

Allows a user to register a new OIDC provider for a root project. The OIDC provider is registered in the project   which owns the access policy being used. The &#x60;idpPrefix&#x60; is used to create a unique &#x60;idpId&#x60; for this usage of the OIDC   provider within the root project. The &#x60;idpPrefix&#x60; cannot be the same as any existing, suspended or non-suspended, OIDC   provider records for this root project. This operation creates a trust relationship between the root project and the   OIDC provider such that identity tokens from the OIDC provider will be accepted for token exchange. Access control is   fine-grained, based on the project in which an OIDC provider is being created.  The auth token&#39;s access policy must allow &#x60;action:use/createOidcProvider&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1OidcProviderApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1OidcProviderApi apiInstance = new V1OidcProviderApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    CreateOidcProviderBody createOidcProviderBody = new CreateOidcProviderBody(); // CreateOidcProviderBody | 
    try {
      OIDCProvider result = apiInstance.createOidcProvider(projectId, createOidcProviderBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1OidcProviderApi#createOidcProvider");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **projectId** | **String**| Globally unique identifier of a project. Callers may URL encode this value. | |
| **createOidcProviderBody** | [**CreateOidcProviderBody**](CreateOidcProviderBody.md)|  | |

### Return type

[**OIDCProvider**](OIDCProvider.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |
| **404** | Not found |  -  |

<a id="deleteOidcProvider"></a>
# **deleteOidcProvider**
> deleteOidcProvider(projectId, idpId)

Delete OIDC Provider

Allows a user to permanently remove the trust relationship for an OIDC provider in a root project. This operation   cannot be reversed. This operation causes the &#x60;idpId&#x60; of the OIDC provider to be permanently disabled for this root   project. Even if &#x60;createOidcProvider&#x60; is used to register the same OIDC provider again it will be assigned a unique   &#x60;idpId&#x60; within the root project. This operation applies for the project which owns the access policy being   used. Access control is fine-grained based on the project which contains the OIDC provider.  The auth token&#39;s access policy must allow &#x60;action:use/deleteOidcProvider&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1OidcProviderApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1OidcProviderApi apiInstance = new V1OidcProviderApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String idpId = "idpId_example"; // String | Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value.
    try {
      apiInstance.deleteOidcProvider(projectId, idpId);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1OidcProviderApi#deleteOidcProvider");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **projectId** | **String**| Globally unique identifier of a project. Callers may URL encode this value. | |
| **idpId** | **String**| Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value. | |

### Return type

null (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |
| **404** | Not found |  -  |

<a id="pageOidcProviders"></a>
# **pageOidcProviders**
> OIDCProviderPage pageOidcProviders(projectId, includeSuspended, pageToken, pageSize)

List OIDC Providers

Allows a user to page through all of the OIDC providers which are defined for a root project.   The project is identified by the project id or ern provided.   Access control is fine-grained, based on the project whose OIDC providers are being listed.  The auth token&#39;s access policy must allow &#x60;action:use/pageOidcProviders&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1OidcProviderApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1OidcProviderApi apiInstance = new V1OidcProviderApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    Boolean includeSuspended = false; // Boolean | When true, include suspended OIDC providers in the results.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    try {
      OIDCProviderPage result = apiInstance.pageOidcProviders(projectId, includeSuspended, pageToken, pageSize);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1OidcProviderApi#pageOidcProviders");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **projectId** | **String**| Globally unique identifier of a project. Callers may URL encode this value. | |
| **includeSuspended** | **Boolean**| When true, include suspended OIDC providers in the results. | [optional] |
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |

### Return type

[**OIDCProviderPage**](OIDCProviderPage.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |
| **404** | Not found |  -  |

<a id="patchOidcProvider"></a>
# **patchOidcProvider**
> OIDCProvider patchOidcProvider(projectId, idpId, patchOidcProviderBody)

Patch OIDC Provider

Modify specific property values of an OIDCProvider, leaving the rest with their current values.   Optional properties (e.g. groupMembershipClaims) may be unset by assigning them the value &#x60;{\&quot;$unset\&quot;: true}&#x60;. Access   control is fine-grained, based on the project containing the OIDC provider being updated.  The auth token&#39;s access policy must allow &#x60;action:use/patchOidcProvider&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1OidcProviderApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1OidcProviderApi apiInstance = new V1OidcProviderApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String idpId = "idpId_example"; // String | Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value.
    PatchOidcProviderBody patchOidcProviderBody = new PatchOidcProviderBody(); // PatchOidcProviderBody | 
    try {
      OIDCProvider result = apiInstance.patchOidcProvider(projectId, idpId, patchOidcProviderBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1OidcProviderApi#patchOidcProvider");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **projectId** | **String**| Globally unique identifier of a project. Callers may URL encode this value. | |
| **idpId** | **String**| Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value. | |
| **patchOidcProviderBody** | [**PatchOidcProviderBody**](PatchOidcProviderBody.md)|  | |

### Return type

[**OIDCProvider**](OIDCProvider.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |
| **404** | Not found |  -  |

<a id="resumeOidcProvider"></a>
# **resumeOidcProvider**
> resumeOidcProvider(projectId, idpId)

Resume OIDC Provider

Allows a user to restore the trust relationship for an OIDC provider in a root project. This operation applies for   the project which owns the access policy being used. Access control is fine-grained based on the project which   contains the OIDC provider.  The auth token&#39;s access policy must allow &#x60;action:use/resumeOidcProvider&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1OidcProviderApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1OidcProviderApi apiInstance = new V1OidcProviderApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String idpId = "idpId_example"; // String | Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value.
    try {
      apiInstance.resumeOidcProvider(projectId, idpId);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1OidcProviderApi#resumeOidcProvider");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **projectId** | **String**| Globally unique identifier of a project. Callers may URL encode this value. | |
| **idpId** | **String**| Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value. | |

### Return type

null (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |
| **404** | Not found |  -  |

<a id="suspendOidcProvider"></a>
# **suspendOidcProvider**
> suspendOidcProvider(projectId, idpId)

Suspend OIDC Provider

Allows a user to indicate that an OIDC provider is no longer trusted in a root project. This operation applies for   the project which owns the access policy being used. This operation can be reversed via &#x60;resumeOidcProvider&#x60;. This   operation provides a reversible way to turn off token exchange for identity tokens from an OIDC provider. Access   control is fine-grained based on the project which contains the OIDC provider.  The auth token&#39;s access policy must allow &#x60;action:use/suspendOidcProvider&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1OidcProviderApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1OidcProviderApi apiInstance = new V1OidcProviderApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String idpId = "idpId_example"; // String | Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value.
    try {
      apiInstance.suspendOidcProvider(projectId, idpId);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1OidcProviderApi#suspendOidcProvider");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters

| Name | Type | Description  | Notes |
|------------- | ------------- | ------------- | -------------|
| **projectId** | **String**| Globally unique identifier of a project. Callers may URL encode this value. | |
| **idpId** | **String**| Uniquely identifies a trusted Identity Provider within a root project. Callers may URL encode this value. | |

### Return type

null (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |
| **404** | Not found |  -  |

