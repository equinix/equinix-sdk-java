# V1RoleApi

All URIs are relative to *https://access.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**listRoles**](V1RoleApi.md#listRoles) | **GET** /v1/roles | List Roles |
| [**listRolesByProjectId**](V1RoleApi.md#listRolesByProjectId) | **GET** /v1/projects/{projectId}/roles | list roles useable by project |


<a id="listRoles"></a>
# **listRoles**
> RoleList listRoles(pageToken, pageSize, projectId, projectErn)

List Roles

Get a page of all the Roles visible. All System and Product roles are visibile,   but visibility of Custom Roles depend on the claims in the token. For an   Access Policy token, all Custom Roles usable by the project are visible (if   given, otherwise the project that owns the Access Policy). For a Role   Assignment token, all Custom Roles usable by the token&#39;s Organization are   visible and the project args are unsupported.  The auth token&#39;s access policy must allow &#x60;action:use/listRoles&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1RoleApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1RoleApi apiInstance = new V1RoleApi(defaultClient);
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Mutually exclusive with projectErn.
    String projectErn = "projectErn_example"; // String | Equinix Resource Name of a project. Mutually exclusive with projectId.
    try {
      RoleList result = apiInstance.listRoles(pageToken, pageSize, projectId, projectErn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1RoleApi#listRoles");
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
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |
| **projectId** | **String**| Globally unique identifier of a project. Mutually exclusive with projectErn. | [optional] |
| **projectErn** | **String**| Equinix Resource Name of a project. Mutually exclusive with projectId. | [optional] |

### Return type

[**RoleList**](RoleList.md)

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

<a id="listRolesByProjectId"></a>
# **listRolesByProjectId**
> RoleList listRolesByProjectId(projectId, pageToken, pageSize, projectErn)

list roles useable by project

Get a page of all the Roles visible. All System and Product roles are visibile,   but visibility of Custom Roles depend on the claims in the token. For an   Access Policy token, all Custom Roles usable by the project are visible (if   given, otherwise the project that owns the Access Policy). For a Role   Assignment token, all Custom Roles usable by the token&#39;s Organization are   visible and the project args are unsupported.  The auth token&#39;s access policy must allow &#x60;action:use/listRoles&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1RoleApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1RoleApi apiInstance = new V1RoleApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    String projectErn = "projectErn_example"; // String | Equinix Resource Name of a project. Mutually exclusive with projectId.
    try {
      RoleList result = apiInstance.listRolesByProjectId(projectId, pageToken, pageSize, projectErn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1RoleApi#listRolesByProjectId");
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
| **projectErn** | **String**| Equinix Resource Name of a project. Mutually exclusive with projectId. | [optional] |

### Return type

[**RoleList**](RoleList.md)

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

