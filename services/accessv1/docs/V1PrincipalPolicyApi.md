# V1PrincipalPolicyApi

All URIs are relative to *https://access.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**disablePrincipalPolicy**](V1PrincipalPolicyApi.md#disablePrincipalPolicy) | **POST** /v1/projects/{projectId}/principalPolicies/{userPrincipal}/disable | Disable Principal Policy |
| [**enablePrincipalPolicy**](V1PrincipalPolicyApi.md#enablePrincipalPolicy) | **POST** /v1/projects/{projectId}/principalPolicies/{userPrincipal}/enable | Enable Principal Policy |
| [**getPrincipalPolicy**](V1PrincipalPolicyApi.md#getPrincipalPolicy) | **GET** /v1/projects/{projectId}/principalPolicies/{userPrincipal} | Get Principal Policy |
| [**listPrincipalPolicies**](V1PrincipalPolicyApi.md#listPrincipalPolicies) | **GET** /v1/projects/{projectId}/principalPolicies | List Principal Policies |
| [**updatePrincipalPolicy**](V1PrincipalPolicyApi.md#updatePrincipalPolicy) | **PATCH** /v1/projects/{projectId}/principalPolicies/{userPrincipal} | Update Principal Policy |


<a id="disablePrincipalPolicy"></a>
# **disablePrincipalPolicy**
> PrincipalPolicy disablePrincipalPolicy(projectId, userPrincipal, lastRevBody)

Disable Principal Policy

Disables a principal policy in a project by user principal. Disabling a principal policy means    it will not be available for use by the principal and will appear as if it does not exist via    access-use APIs. Access to this operation is controlled at the project level.  The auth token&#39;s access policy must allow &#x60;action:use/disablePrincipalPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PrincipalPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PrincipalPolicyApi apiInstance = new V1PrincipalPolicyApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String userPrincipal = "userPrincipal_example"; // String | Globally unique string identifier for a principal formatted like \"principal:...\". Callers may URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      PrincipalPolicy result = apiInstance.disablePrincipalPolicy(projectId, userPrincipal, lastRevBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PrincipalPolicyApi#disablePrincipalPolicy");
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
| **userPrincipal** | **String**| Globally unique string identifier for a principal formatted like \&quot;principal:...\&quot;. Callers may URL encode this value. | |
| **lastRevBody** | [**LastRevBody**](LastRevBody.md)|  | |

### Return type

[**PrincipalPolicy**](PrincipalPolicy.md)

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

<a id="enablePrincipalPolicy"></a>
# **enablePrincipalPolicy**
> PrincipalPolicy enablePrincipalPolicy(projectId, userPrincipal, lastRevBody)

Enable Principal Policy

Enables a principal policy in a project by user principal. This reverses the effect of    disabling a principal policy. Access to this operation is controlled at the project level.  The auth token&#39;s access policy must allow &#x60;action:use/enablePrincipalPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PrincipalPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PrincipalPolicyApi apiInstance = new V1PrincipalPolicyApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String userPrincipal = "userPrincipal_example"; // String | Globally unique string identifier for a principal formatted like \"principal:...\". Callers may URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      PrincipalPolicy result = apiInstance.enablePrincipalPolicy(projectId, userPrincipal, lastRevBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PrincipalPolicyApi#enablePrincipalPolicy");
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
| **userPrincipal** | **String**| Globally unique string identifier for a principal formatted like \&quot;principal:...\&quot;. Callers may URL encode this value. | |
| **lastRevBody** | [**LastRevBody**](LastRevBody.md)|  | |

### Return type

[**PrincipalPolicy**](PrincipalPolicy.md)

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

<a id="getPrincipalPolicy"></a>
# **getPrincipalPolicy**
> PrincipalPolicy getPrincipalPolicy(projectId, userPrincipal)

Get Principal Policy

Retrieves a principal policy in a project by user principal. Access to this operation    is controlled at the project level. Returns nil if the policy is disabled.  The auth token&#39;s access policy must allow &#x60;action:use/getPrincipalPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PrincipalPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PrincipalPolicyApi apiInstance = new V1PrincipalPolicyApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String userPrincipal = "userPrincipal_example"; // String | Globally unique string identifier for a principal formatted like \"principal:...\". Callers may URL encode this value.
    try {
      PrincipalPolicy result = apiInstance.getPrincipalPolicy(projectId, userPrincipal);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PrincipalPolicyApi#getPrincipalPolicy");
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
| **userPrincipal** | **String**| Globally unique string identifier for a principal formatted like \&quot;principal:...\&quot;. Callers may URL encode this value. | |

### Return type

[**PrincipalPolicy**](PrincipalPolicy.md)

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

<a id="listPrincipalPolicies"></a>
# **listPrincipalPolicies**
> PrincipalPolicyList listPrincipalPolicies(projectId, pageToken, pageSize)

List Principal Policies

Allows an admin to list principal policies in a project with pagination. Access to this    operation is controlled by the project. Includes disabled policies so admins can re-enable them.  The auth token&#39;s access policy must allow &#x60;action:use/listPrincipalPolicies&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PrincipalPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PrincipalPolicyApi apiInstance = new V1PrincipalPolicyApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    try {
      PrincipalPolicyList result = apiInstance.listPrincipalPolicies(projectId, pageToken, pageSize);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PrincipalPolicyApi#listPrincipalPolicies");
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
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |

### Return type

[**PrincipalPolicyList**](PrincipalPolicyList.md)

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

<a id="updatePrincipalPolicy"></a>
# **updatePrincipalPolicy**
> PrincipalPolicy updatePrincipalPolicy(projectId, userPrincipal, updatePrincipalPolicyBody)

Update Principal Policy

Updates a principal policy in a project by user principal. Access to this operation    is controlled at the project level. Fails if the policy is disabled.  The auth token&#39;s access policy must allow &#x60;action:use/updatePrincipalPolicy&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PrincipalPolicyApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PrincipalPolicyApi apiInstance = new V1PrincipalPolicyApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String userPrincipal = "userPrincipal_example"; // String | Globally unique string identifier for a principal formatted like \"principal:...\". Callers may URL encode this value.
    UpdatePrincipalPolicyBody updatePrincipalPolicyBody = new UpdatePrincipalPolicyBody(); // UpdatePrincipalPolicyBody | 
    try {
      PrincipalPolicy result = apiInstance.updatePrincipalPolicy(projectId, userPrincipal, updatePrincipalPolicyBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PrincipalPolicyApi#updatePrincipalPolicy");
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
| **userPrincipal** | **String**| Globally unique string identifier for a principal formatted like \&quot;principal:...\&quot;. Callers may URL encode this value. | |
| **updatePrincipalPolicyBody** | [**UpdatePrincipalPolicyBody**](UpdatePrincipalPolicyBody.md)|  | |

### Return type

[**PrincipalPolicy**](PrincipalPolicy.md)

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

