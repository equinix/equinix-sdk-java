# V1PermissionSetApi

All URIs are relative to *https://access.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createPermissionSet**](V1PermissionSetApi.md#createPermissionSet) | **POST** /v1/projects/{projectId}/permissionSets | Create Permission Set |
| [**deletePermissionSet**](V1PermissionSetApi.md#deletePermissionSet) | **DELETE** /v1/projects/{projectId}/permissionSets/{permissionSetId} | Delete Permission Set |
| [**getPermissionSet**](V1PermissionSetApi.md#getPermissionSet) | **GET** /v1/projects/{projectId}/permissionSets/{permissionSetId} | Get Permission Set |
| [**listPermissionSets**](V1PermissionSetApi.md#listPermissionSets) | **GET** /v1/projects/{projectId}/permissionSets | List Permission Sets |
| [**updatePermissionSet**](V1PermissionSetApi.md#updatePermissionSet) | **PATCH** /v1/projects/{projectId}/permissionSets/{permissionSetId} | Update Permission Set |


<a id="createPermissionSet"></a>
# **createPermissionSet**
> PermissionSet createPermissionSet(projectId, createPermissionSetBody)

Create Permission Set

Allows users to define a permission set object which can then be used as a reusable building block when defining    access policies.  The permission set is created in the project identified by the &#x60;projectId&#x60;. A    permission set is conceptually a set of action/resource tuples. The set is computed based on the &#x60;permissions&#x60;,    &#x60;intersect&#x60;, and &#x60;subtract&#x60; fields. Each of those fields is a unioned composite and are then combined by taking the    &#x60;permissions&#x60; tuples, intersected with the &#x60;intersect&#x60; tuples, and then from that the &#x60;subtract&#x60; tuples are    removed. Access to this operation is controlled by the project being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/createPermissionSet&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PermissionSetApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PermissionSetApi apiInstance = new V1PermissionSetApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    CreatePermissionSetBody createPermissionSetBody = new CreatePermissionSetBody(); // CreatePermissionSetBody | 
    try {
      PermissionSet result = apiInstance.createPermissionSet(projectId, createPermissionSetBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PermissionSetApi#createPermissionSet");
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
| **createPermissionSetBody** | [**CreatePermissionSetBody**](CreatePermissionSetBody.md)|  | |

### Return type

[**PermissionSet**](PermissionSet.md)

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

<a id="deletePermissionSet"></a>
# **deletePermissionSet**
> deletePermissionSet(projectId, permissionSetId, lastRevBody)

Delete Permission Set

Allows a user to delete a permission set identified by either the &#x60;permissionSetId&#x60; or the &#x60;permissionSetErn&#x60;    parameter. The permission set must not be referenced by any other permission sets or access policies in order    for it to be deleted. Access to this operation is controlled by the permission set being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/deletePermissionSet&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PermissionSetApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PermissionSetApi apiInstance = new V1PermissionSetApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that permissionSetId is an ERN.
    DeletePermissionSetPermissionSetIdParameter permissionSetId = new DeletePermissionSetPermissionSetIdParameter(); // DeletePermissionSetPermissionSetIdParameter | Uniquely identifies a PermissionSet within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    LastRevBody lastRevBody = new LastRevBody(); // LastRevBody | 
    try {
      apiInstance.deletePermissionSet(projectId, permissionSetId, lastRevBody);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PermissionSetApi#deletePermissionSet");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that permissionSetId is an ERN. | |
| **permissionSetId** | [**DeletePermissionSetPermissionSetIdParameter**](.md)| Uniquely identifies a PermissionSet within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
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

<a id="getPermissionSet"></a>
# **getPermissionSet**
> PermissionSet getPermissionSet(projectId, permissionSetId)

Get Permission Set

Allows a user to retrieve the definition of a permission set identified by &#x60;permissionSetId&#x60;.    The permission set is retrieved from the project identified by &#x60;projectId&#x60;.    Access to this operation is controlled by the permission set being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/getPermissionSet&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PermissionSetApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PermissionSetApi apiInstance = new V1PermissionSetApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that permissionSetId is an ERN.
    GetPermissionSetPermissionSetIdParameter permissionSetId = new GetPermissionSetPermissionSetIdParameter(); // GetPermissionSetPermissionSetIdParameter |  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    try {
      PermissionSet result = apiInstance.getPermissionSet(projectId, permissionSetId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PermissionSetApi#getPermissionSet");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that permissionSetId is an ERN. | |
| **permissionSetId** | [**GetPermissionSetPermissionSetIdParameter**](.md)|  Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |

### Return type

[**PermissionSet**](PermissionSet.md)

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

<a id="listPermissionSets"></a>
# **listPermissionSets**
> PermissionSetList listPermissionSets(projectId)

List Permission Sets

Allows a user to page through all of the permission sets within a project. The project is identifed by the    &#x60;projectId&#x60;. Access to this operation is controlled by the project being accessed.  The auth token&#39;s access policy must allow &#x60;action:use/listPermissionSets&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PermissionSetApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PermissionSetApi apiInstance = new V1PermissionSetApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    try {
      PermissionSetList result = apiInstance.listPermissionSets(projectId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PermissionSetApi#listPermissionSets");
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

[**PermissionSetList**](PermissionSetList.md)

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

<a id="updatePermissionSet"></a>
# **updatePermissionSet**
> PermissionSet updatePermissionSet(projectId, permissionSetId, updatePermissionSetBody)

Update Permission Set

Allows a user to update the definition of a permission set identified by the &#x60;permissionSetId&#x60;.    The permission set is updated in the project identified by &#x60;projectId&#x60;. It is possible that    some of the objects referenced by the updated permission set no longer exist or are no longer accessible. Such cases    will produce an error unless the &#x60;allowBadRefs&#x60; parameter is set to \&quot;existing\&quot;. Setting this parameter allows users    to update permission sets even if something unrelated to their update has changed since the permission set was    created. Using this flag allows urgent permission set changes to be made without requiring the caller to address    issues outside of their immediate concrent. Access to this operation is controlled by the permission set being    accessed.  The auth token&#39;s access policy must allow &#x60;action:use/updatePermissionSet&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1PermissionSetApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PermissionSetApi apiInstance = new V1PermissionSetApi(defaultClient);
    ListGrantsProjectIdParameter projectId = new ListGrantsProjectIdParameter(); // ListGrantsProjectIdParameter | Globally unique identifier of a project. Callers may URL encode this value. Use `*` here to indicate that permissionSetId is an ERN.
    DeletePermissionSetPermissionSetIdParameter permissionSetId = new DeletePermissionSetPermissionSetIdParameter(); // DeletePermissionSetPermissionSetIdParameter | Uniquely identifies a PermissionSet within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value.
    UpdatePermissionSetBody updatePermissionSetBody = new UpdatePermissionSetBody(); // UpdatePermissionSetBody | 
    try {
      PermissionSet result = apiInstance.updatePermissionSet(projectId, permissionSetId, updatePermissionSetBody);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PermissionSetApi#updatePermissionSet");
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
| **projectId** | [**ListGrantsProjectIdParameter**](.md)| Globally unique identifier of a project. Callers may URL encode this value. Use &#x60;*&#x60; here to indicate that permissionSetId is an ERN. | |
| **permissionSetId** | [**DeletePermissionSetPermissionSetIdParameter**](.md)| Uniquely identifies a PermissionSet within a project. Callers may URL encode this value. When passing an ERN, callers *must* URL encode this value. | |
| **updatePermissionSetBody** | [**UpdatePermissionSetBody**](UpdatePermissionSetBody.md)|  | |

### Return type

[**PermissionSet**](PermissionSet.md)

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

