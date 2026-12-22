# V1AccessPolicyApi

All URIs are relative to *https://access.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**addGrant**](V1AccessPolicyApi.md#addGrant) | **POST** /v1/projects/{projectId}/accessPolicies/{accessPolicyId}/grants | Add Grant |
| [**createAccessPolicy**](V1AccessPolicyApi.md#createAccessPolicy) | **POST** /v1/projects/{projectId}/accessPolicies | Create Access Policy |
| [**deleteAccessPolicy**](V1AccessPolicyApi.md#deleteAccessPolicy) | **DELETE** /v1/projects/{projectId}/accessPolicies/{accessPolicyId} | Delete Access Policy |
| [**disableAccessPolicy**](V1AccessPolicyApi.md#disableAccessPolicy) | **POST** /v1/projects/{projectId}/accessPolicies/{accessPolicyId}/disable | Disable Access Policy |
| [**enableAccessPolicy**](V1AccessPolicyApi.md#enableAccessPolicy) | **POST** /v1/projects/{projectId}/accessPolicies/{accessPolicyId}/enable | Enable Access Policy |
| [**getAccessPolicy**](V1AccessPolicyApi.md#getAccessPolicy) | **GET** /v1/projects/{projectId}/accessPolicies/{accessPolicyId} | Get Access Policy |
| [**listAccessPolicies**](V1AccessPolicyApi.md#listAccessPolicies) | **GET** /v1/projects/{projectId}/accessPolicies | List Access Policies |
| [**listGrants**](V1AccessPolicyApi.md#listGrants) | **GET** /v1/projects/{projectId}/accessPolicies/{accessPolicyId}/grants | List Grants |
| [**removeGrant**](V1AccessPolicyApi.md#removeGrant) | **DELETE** /v1/projects/{projectId}/accessPolicies/{accessPolicyId}/grants/{grantId} | Remove Grant |
| [**updateAccessPolicy**](V1AccessPolicyApi.md#updateAccessPolicy) | **PATCH** /v1/projects/{projectId}/accessPolicies/{accessPolicyId} | Update Access Policy |


<a id="addGrant"></a>
# **addGrant**
> AccessPolicyGrant addGrant(projectId, accessPolicyId, addGrantBody)

Add Grant

Allows a user to add an external grant to an access policy including a managed policy. Access to this operation is   controlled by the access policy being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/addGrant&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    ListGrantsAccessPolicyIdParameter accessPolicyId = new ListGrantsAccessPolicyIdParameter(); // ListGrantsAccessPolicyIdParameter |  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    AddGrantBody addGrantBody = new AddGrantBody(); // AddGrantBody | 
    try {
      AccessPolicyGrant result = apiInstance.addGrant(projectId, accessPolicyId, addGrantBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#addGrant");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**ListGrantsAccessPolicyIdParameter**](.md)|  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **addGrantBody** | [**AddGrantBody**](AddGrantBody.md)|  | |

### Return type

[**AccessPolicyGrant**](AccessPolicyGrant.md)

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

<a id="createAccessPolicy"></a>
# **createAccessPolicy**
> AccessPolicy createAccessPolicy(projectId, createAccessPolicyBody)

Create Access Policy

Allows a user to create a new access policy. The access policy is created in the project identified by the    &#x60;projectId&#x60;. An access policy contains that same data as a permission set but also includes the &#x60;grants&#x60;    field for indicating what principals can use the access policy. Access to this operation is controlled by the project    being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/createAccessPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    CreateAccessPolicyBody createAccessPolicyBody = new CreateAccessPolicyBody(); // CreateAccessPolicyBody | 
    try {
      AccessPolicy result = apiInstance.createAccessPolicy(projectId, createAccessPolicyBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#createAccessPolicy");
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
| **createAccessPolicyBody** | [**CreateAccessPolicyBody**](CreateAccessPolicyBody.md)|  | |

### Return type

[**AccessPolicy**](AccessPolicy.md)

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

<a id="deleteAccessPolicy"></a>
# **deleteAccessPolicy**
> deleteAccessPolicy(projectId, accessPolicyId, lastRevBody)

Delete Access Policy

Allows a user to delete an access policy identified by either the &#x60;accessPolicyId&#x60; or the &#x60;accessPolicyErn&#x60;    parameter. The access policy is deleted from the project identified by the &#x60;accessPolicyErn&#x60; if provided, else in the    project that owns the access policy being used to invoke the operation. The project must be disabled and not have any    grants in order for it to be deleted. Access to this operation is controlled by the access policy being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/deleteAccessPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    DeleteAccessPolicyAccessPolicyIdParameter accessPolicyId = new DeleteAccessPolicyAccessPolicyIdParameter(); // DeleteAccessPolicyAccessPolicyIdParameter | Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      apiInstance.deleteAccessPolicy(projectId, accessPolicyId, lastRevBody);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#deleteAccessPolicy");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**DeleteAccessPolicyAccessPolicyIdParameter**](.md)| Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **lastRevBody** | [**LastRevBody**](LastRevBody.md)|  | |

### Return type

null (empty response body)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |
| **404** | Not found |  -  |

<a id="disableAccessPolicy"></a>
# **disableAccessPolicy**
> AccessPolicy disableAccessPolicy(projectId, accessPolicyId, lastRevBody)

Disable Access Policy

Allows a user to disable an access policy identified by either the &#x60;accessPolicyId&#x60; or the &#x60;accessPolicyErn&#x60;    parameter. The access policy is updated in the project identified by the &#x60;accessPolicyErn&#x60; if provided, else in the    project that owns the access policy being used to invoke the operation. Disabling an access policy means that it is    not available for users to assume via token exchange and current tokens with this access policy as their scope will    eventually lose access. Access to this operation is controlled by the access policy being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/disableAccessPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    DeleteAccessPolicyAccessPolicyIdParameter accessPolicyId = new DeleteAccessPolicyAccessPolicyIdParameter(); // DeleteAccessPolicyAccessPolicyIdParameter | Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      AccessPolicy result = apiInstance.disableAccessPolicy(projectId, accessPolicyId, lastRevBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#disableAccessPolicy");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**DeleteAccessPolicyAccessPolicyIdParameter**](.md)| Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **lastRevBody** | [**LastRevBody**](LastRevBody.md)|  | |

### Return type

[**AccessPolicy**](AccessPolicy.md)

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

<a id="enableAccessPolicy"></a>
# **enableAccessPolicy**
> AccessPolicy enableAccessPolicy(projectId, accessPolicyId, lastRevBody)

Enable Access Policy

Allows a user to enable an access policy identified by either the &#x60;accessPolicyId&#x60; or the &#x60;accessPolicyErn&#x60;    parameter. The access policy is updated in the project identified by the &#x60;accessPolicyErn&#x60; if provided, else in the    project that owns the access policy being used to invoke the operation. This reverses the effect of disabling an    access policy. Access to this operation is controlled by the access policy being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/enableAccessPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    DeleteAccessPolicyAccessPolicyIdParameter accessPolicyId = new DeleteAccessPolicyAccessPolicyIdParameter(); // DeleteAccessPolicyAccessPolicyIdParameter | Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      AccessPolicy result = apiInstance.enableAccessPolicy(projectId, accessPolicyId, lastRevBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#enableAccessPolicy");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**DeleteAccessPolicyAccessPolicyIdParameter**](.md)| Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **lastRevBody** | [**LastRevBody**](LastRevBody.md)|  | |

### Return type

[**AccessPolicy**](AccessPolicy.md)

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

<a id="getAccessPolicy"></a>
# **getAccessPolicy**
> AccessPolicy getAccessPolicy(projectId, accessPolicyId)

Get Access Policy

Allows a user to retrieve the definition of an access policy identified by &#x60;accessPolicyId&#x60;.    The access policy is retrieved from the project identified by &#x60;projectId&#x60;.    Access to this operation is controlled by the access policy being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/getAccessPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    ListGrantsAccessPolicyIdParameter accessPolicyId = new ListGrantsAccessPolicyIdParameter(); // ListGrantsAccessPolicyIdParameter |  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    try {
      AccessPolicy result = apiInstance.getAccessPolicy(projectId, accessPolicyId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#getAccessPolicy");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**ListGrantsAccessPolicyIdParameter**](.md)|  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |

### Return type

[**AccessPolicy**](AccessPolicy.md)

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

<a id="listAccessPolicies"></a>
# **listAccessPolicies**
> AccessPolicyList listAccessPolicies(projectId)

List Access Policies

Allows a user to page through all of the access policies within a project. The project is identified by    &#x60;projectId&#x60;. Access to this operation is controlled by the project being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/listAccessPolicies&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    try {
      AccessPolicyList result = apiInstance.listAccessPolicies(projectId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#listAccessPolicies");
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

### Return type

[**AccessPolicyList**](AccessPolicyList.md)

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

<a id="listGrants"></a>
# **listGrants**
> AccessPolicyGrantList listGrants(projectId, accessPolicyId, pageToken, pageSize)

List Grants

Allows a user to page through the external grants of an access policy including a managed policy. Access to this   operation is controlled by the access policy being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/listGrants&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    ListGrantsAccessPolicyIdParameter accessPolicyId = new ListGrantsAccessPolicyIdParameter(); // ListGrantsAccessPolicyIdParameter |  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 500; // Integer | Maximum number of results to return per page.
    try {
      AccessPolicyGrantList result = apiInstance.listGrants(projectId, accessPolicyId, pageToken, pageSize);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#listGrants");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**ListGrantsAccessPolicyIdParameter**](.md)|  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 500] |

### Return type

[**AccessPolicyGrantList**](AccessPolicyGrantList.md)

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

<a id="removeGrant"></a>
# **removeGrant**
> removeGrant(grantId, projectId, accessPolicyId)

Remove Grant

Allows a user to remove an external grant from an access policy including a managed policy. Access to this operation   is controlled by the access policy being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/removeGrant&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    String grantId = "grantId_example"; // String | Uniquely identifies an access policy grant. Callers may URL encode this value.
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    ListGrantsAccessPolicyIdParameter accessPolicyId = new ListGrantsAccessPolicyIdParameter(); // ListGrantsAccessPolicyIdParameter |  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    try {
      apiInstance.removeGrant(grantId, projectId, accessPolicyId);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#removeGrant");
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
| **grantId** | **String**| Uniquely identifies an access policy grant. Callers may URL encode this value. | |
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**ListGrantsAccessPolicyIdParameter**](.md)|  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |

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

<a id="updateAccessPolicy"></a>
# **updateAccessPolicy**
> AccessPolicy updateAccessPolicy(projectId, accessPolicyId, updateAccessPolicyBody)

Update Access Policy

Allows a user to update the definition of an access policy identified by the &#x60;accessPolicyId&#x60;.    The access policy is updated in the project identified by the &#x60;projectId&#x60;. It is possible that    some of the objects referenced by the updated access policy no longer exist or are no longer accessible. Such cases    will produce an error unless the &#x60;allowBadRefs&#x60; parameter is set to \&quot;existing\&quot;. Setting this parameter allows users    to update access policies even if something unrelated to their update has changed since the access policy was    created. Using this flag allows urgent access policy changes to be made without requiring the caller to address    issues outside of their immediate concrent. Access to this operation is controlled by the access policy being    accessed.  The auth token&#39;s access policy must allow &#x60;action:use/updateAccessPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1AccessPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1AccessPolicyApi apiInstance = new V1AccessPolicyApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that accessPolicyId is an ERN.
    DeleteAccessPolicyAccessPolicyIdParameter accessPolicyId = new DeleteAccessPolicyAccessPolicyIdParameter(); // DeleteAccessPolicyAccessPolicyIdParameter | Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    UpdateAccessPolicyBody updateAccessPolicyBody = new UpdateAccessPolicyBody(); // UpdateAccessPolicyBody | 
    try {
      AccessPolicy result = apiInstance.updateAccessPolicy(projectId, accessPolicyId, updateAccessPolicyBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1AccessPolicyApi#updateAccessPolicy");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that accessPolicyId is an ERN. | |
| **accessPolicyId** | [**DeleteAccessPolicyAccessPolicyIdParameter**](.md)| Uniquely identifies an access policy within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **updateAccessPolicyBody** | [**UpdateAccessPolicyBody**](UpdateAccessPolicyBody.md)|  | |

### Return type

[**AccessPolicy**](AccessPolicy.md)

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

