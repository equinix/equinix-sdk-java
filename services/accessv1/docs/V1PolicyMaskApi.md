# V1PolicyMaskApi

All URIs are relative to *https://access.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createPolicyMask**](V1PolicyMaskApi.md#createPolicyMask) | **POST** /v1/projects/{projectId}/policyMasks | Create Policy Mask |
| [**deletePolicyMask**](V1PolicyMaskApi.md#deletePolicyMask) | **DELETE** /v1/projects/{projectId}/policyMasks/{policyMaskId} | Delete Policy Mask |
| [**disablePolicyMask**](V1PolicyMaskApi.md#disablePolicyMask) | **POST** /v1/projects/{projectId}/policyMasks/{policyMaskId}/disable | Disable Policy Mask |
| [**enablePolicyMask**](V1PolicyMaskApi.md#enablePolicyMask) | **POST** /v1/projects/{projectId}/policyMasks/{policyMaskId}/enable | Enable Policy Mask |
| [**getPolicyMask**](V1PolicyMaskApi.md#getPolicyMask) | **GET** /v1/projects/{projectId}/policyMasks/{policyMaskId} | Get Policy Mask |
| [**listPolicyMasks**](V1PolicyMaskApi.md#listPolicyMasks) | **GET** /v1/projects/{projectId}/policyMasks | List Policy Masks |
| [**updatePolicyMask**](V1PolicyMaskApi.md#updatePolicyMask) | **PATCH** /v1/projects/{projectId}/policyMasks/{policyMaskId} | Update Policy Mask |


<a id="createPolicyMask"></a>
# **createPolicyMask**
> PolicyMask createPolicyMask(projectId, createPolicyMaskBody)

Create Policy Mask

Allows a project admin to create a project-scoped policy mask. The mask controls which    managed policies and managed permission sets are available within this project.    Access is controlled by the project.  The auth token&#39;s access policy must allow &#x60;action:use/createPolicyMask&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PolicyMaskApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PolicyMaskApi apiInstance = new V1PolicyMaskApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    CreatePolicyMaskBody createPolicyMaskBody = new CreatePolicyMaskBody(); // CreatePolicyMaskBody | 
    try {
      PolicyMask result = apiInstance.createPolicyMask(projectId, createPolicyMaskBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PolicyMaskApi#createPolicyMask");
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
| **createPolicyMaskBody** | [**CreatePolicyMaskBody**](CreatePolicyMaskBody.md)|  | |

### Return type

[**PolicyMask**](PolicyMask.md)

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

<a id="deletePolicyMask"></a>
# **deletePolicyMask**
> deletePolicyMask(projectId, policyMaskId, lastRevBody)

Delete Policy Mask

Allows a user to delete a project-scoped policy mask. The mask must be disabled first.    Access is controlled by the mask.  The auth token&#39;s access policy must allow &#x60;action:use/deletePolicyMask&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PolicyMaskApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PolicyMaskApi apiInstance = new V1PolicyMaskApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that policyMaskId is an ERN.
    DisablePolicyMaskPolicyMaskIdParameter policyMaskId = new DisablePolicyMaskPolicyMaskIdParameter(); // DisablePolicyMaskPolicyMaskIdParameter | Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      apiInstance.deletePolicyMask(projectId, policyMaskId, lastRevBody);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PolicyMaskApi#deletePolicyMask");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that policyMaskId is an ERN. | |
| **policyMaskId** | [**DisablePolicyMaskPolicyMaskIdParameter**](.md)| Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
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

<a id="disablePolicyMask"></a>
# **disablePolicyMask**
> PolicyMask disablePolicyMask(projectId, policyMaskId, lastRevBody)

Disable Policy Mask

Allows a user to disable a project-scoped policy mask. A disabled mask is treated as absent    during policy mask resolution. Access is controlled by the mask.  The auth token&#39;s access policy must allow &#x60;action:use/disablePolicyMask&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PolicyMaskApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PolicyMaskApi apiInstance = new V1PolicyMaskApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that policyMaskId is an ERN.
    DisablePolicyMaskPolicyMaskIdParameter policyMaskId = new DisablePolicyMaskPolicyMaskIdParameter(); // DisablePolicyMaskPolicyMaskIdParameter | Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      PolicyMask result = apiInstance.disablePolicyMask(projectId, policyMaskId, lastRevBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PolicyMaskApi#disablePolicyMask");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that policyMaskId is an ERN. | |
| **policyMaskId** | [**DisablePolicyMaskPolicyMaskIdParameter**](.md)| Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **lastRevBody** | [**LastRevBody**](LastRevBody.md)|  | |

### Return type

[**PolicyMask**](PolicyMask.md)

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

<a id="enablePolicyMask"></a>
# **enablePolicyMask**
> PolicyMask enablePolicyMask(projectId, policyMaskId, lastRevBody)

Enable Policy Mask

Allows a user to re-enable a disabled project-scoped policy mask.    Access is controlled by the mask.  The auth token&#39;s access policy must allow &#x60;action:use/enablePolicyMask&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PolicyMaskApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PolicyMaskApi apiInstance = new V1PolicyMaskApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that policyMaskId is an ERN.
    DisablePolicyMaskPolicyMaskIdParameter policyMaskId = new DisablePolicyMaskPolicyMaskIdParameter(); // DisablePolicyMaskPolicyMaskIdParameter | Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      PolicyMask result = apiInstance.enablePolicyMask(projectId, policyMaskId, lastRevBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PolicyMaskApi#enablePolicyMask");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that policyMaskId is an ERN. | |
| **policyMaskId** | [**DisablePolicyMaskPolicyMaskIdParameter**](.md)| Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **lastRevBody** | [**LastRevBody**](LastRevBody.md)|  | |

### Return type

[**PolicyMask**](PolicyMask.md)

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

<a id="getPolicyMask"></a>
# **getPolicyMask**
> PolicyMask getPolicyMask(projectId, policyMaskId)

Get Policy Mask

Allows a user to retrieve a project-scoped policy mask. Access is controlled by the mask.  The auth token&#39;s access policy must allow &#x60;action:use/getPolicyMask&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PolicyMaskApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PolicyMaskApi apiInstance = new V1PolicyMaskApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that policyMaskId is an ERN.
    DisablePolicyMaskPolicyMaskIdParameter policyMaskId = new DisablePolicyMaskPolicyMaskIdParameter(); // DisablePolicyMaskPolicyMaskIdParameter | Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    try {
      PolicyMask result = apiInstance.getPolicyMask(projectId, policyMaskId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PolicyMaskApi#getPolicyMask");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that policyMaskId is an ERN. | |
| **policyMaskId** | [**DisablePolicyMaskPolicyMaskIdParameter**](.md)| Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |

### Return type

[**PolicyMask**](PolicyMask.md)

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

<a id="listPolicyMasks"></a>
# **listPolicyMasks**
> PolicyMaskList listPolicyMasks(projectId, pageToken, pageSize)

List Policy Masks

Allows a user to list project-scoped policy masks with pagination.    Authorization is checked against the project.  The auth token&#39;s access policy must allow &#x60;action:use/listPolicyMasks&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PolicyMaskApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PolicyMaskApi apiInstance = new V1PolicyMaskApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    try {
      PolicyMaskList result = apiInstance.listPolicyMasks(projectId, pageToken, pageSize);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PolicyMaskApi#listPolicyMasks");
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

[**PolicyMaskList**](PolicyMaskList.md)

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

<a id="updatePolicyMask"></a>
# **updatePolicyMask**
> PolicyMask updatePolicyMask(projectId, policyMaskId, updatePolicyMaskBody)

Update Policy Mask

Allows a user to update a project-scoped policy mask. Access is controlled by the mask.  The auth token&#39;s access policy must allow &#x60;action:use/updatePolicyMask&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PolicyMaskApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PolicyMaskApi apiInstance = new V1PolicyMaskApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that policyMaskId is an ERN.
    DisablePolicyMaskPolicyMaskIdParameter policyMaskId = new DisablePolicyMaskPolicyMaskIdParameter(); // DisablePolicyMaskPolicyMaskIdParameter | Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    UpdatePolicyMaskBody updatePolicyMaskBody = new UpdatePolicyMaskBody(); // UpdatePolicyMaskBody | 
    try {
      PolicyMask result = apiInstance.updatePolicyMask(projectId, policyMaskId, updatePolicyMaskBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PolicyMaskApi#updatePolicyMask");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that policyMaskId is an ERN. | |
| **policyMaskId** | [**DisablePolicyMaskPolicyMaskIdParameter**](.md)| Uniquely identifies a policy mask globally or within a governing project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **updatePolicyMaskBody** | [**UpdatePolicyMaskBody**](UpdatePolicyMaskBody.md)|  | |

### Return type

[**PolicyMask**](PolicyMask.md)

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

