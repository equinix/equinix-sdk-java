# V1RoleAssignmentApi

All URIs are relative to *https://access.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createRoleAssignment**](V1RoleAssignmentApi.md#createRoleAssignment) | **POST** /v1/roleAssignments | Create Role Assignment |
| [**deleteRoleAssignment**](V1RoleAssignmentApi.md#deleteRoleAssignment) | **DELETE** /v1/roleAssignments/{roleAssignmentId} | Delete Role Assignment |
| [**getRoleAssignment**](V1RoleAssignmentApi.md#getRoleAssignment) | **GET** /v1/roleAssignments/{roleAssignmentId} | Get Role Assignment |
| [**listRoleAssignments**](V1RoleAssignmentApi.md#listRoleAssignments) | **GET** /v1/roleAssignments | List Role Assignments |


<a id="createRoleAssignment"></a>
# **createRoleAssignment**
> RoleAssignment createRoleAssignment(createRoleAssignmentInput)

Create Role Assignment

Create a new RoleAssignment, thereby granting the principal the permissions defined by the given Role.  The auth token&#39;s access policy must allow &#x60;action:use/createRoleAssignment&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1RoleAssignmentApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1RoleAssignmentApi apiInstance = new V1RoleAssignmentApi(defaultClient);
    CreateRoleAssignmentInput createRoleAssignmentInput = new CreateRoleAssignmentInput(); // CreateRoleAssignmentInput | 
    try {
      RoleAssignment result = apiInstance.createRoleAssignment(createRoleAssignmentInput);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1RoleAssignmentApi#createRoleAssignment");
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
| **createRoleAssignmentInput** | [**CreateRoleAssignmentInput**](CreateRoleAssignmentInput.md)|  | |

### Return type

[**RoleAssignment**](RoleAssignment.md)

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

<a id="deleteRoleAssignment"></a>
# **deleteRoleAssignment**
> deleteRoleAssignment(roleAssignmentId)

Delete Role Assignment

Delete an existing RoleAssignment, thereby removing the permissions granted to the principal by the given Role.  The auth token&#39;s access policy must allow &#x60;action:use/deleteRoleAssignment&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1RoleAssignmentApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1RoleAssignmentApi apiInstance = new V1RoleAssignmentApi(defaultClient);
    String roleAssignmentId = "roleAssignmentId_example"; // String | Uniquely identifies an access policy within a project. Callers may URL encode this value.
    try {
      apiInstance.deleteRoleAssignment(roleAssignmentId);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1RoleAssignmentApi#deleteRoleAssignment");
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
| **roleAssignmentId** | **String**| Uniquely identifies an access policy within a project. Callers may URL encode this value. | |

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

<a id="getRoleAssignment"></a>
# **getRoleAssignment**
> RoleAssignment getRoleAssignment(roleAssignmentId)

Get Role Assignment

Get a RoleAssignment by its id. For an Access Policy token, the   RoleAssignment&#39;s assignmentScope must be at or below the project (if   given, otherwise the project that owns the Access Policy) For a Role   Assignment token, the RoleAssignment must be visible by the user and the   project args are unsupported.  The auth token&#39;s access policy must allow &#x60;action:use/getRoleAssignment&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1RoleAssignmentApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1RoleAssignmentApi apiInstance = new V1RoleAssignmentApi(defaultClient);
    String roleAssignmentId = "roleAssignmentId_example"; // String | Uniquely identifies an access policy within a project. Callers may URL encode this value.
    try {
      RoleAssignment result = apiInstance.getRoleAssignment(roleAssignmentId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1RoleAssignmentApi#getRoleAssignment");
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
| **roleAssignmentId** | **String**| Uniquely identifies an access policy within a project. Callers may URL encode this value. | |

### Return type

[**RoleAssignment**](RoleAssignment.md)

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

<a id="listRoleAssignments"></a>
# **listRoleAssignments**
> RoleAssignmentList listRoleAssignments(assignmentScopeId, assignmentScopeType, pageToken, pageSize)

List Role Assignments

Get a page of all the RoleAssignments for the given assignment scope.  The auth token&#39;s access policy must allow &#x60;action:use/listRoleAssignments&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1RoleAssignmentApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1RoleAssignmentApi apiInstance = new V1RoleAssignmentApi(defaultClient);
    String assignmentScopeId = "07218c48-343d-43e2-9831-a2080445cd22"; // String | Id of the object this assignment scope refers to
    String assignmentScopeType = "PROJECT"; // String | Type of object that defines the scope of a role assignment (e.g. PROJECT, ORGANIZATION).
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    try {
      RoleAssignmentList result = apiInstance.listRoleAssignments(assignmentScopeId, assignmentScopeType, pageToken, pageSize);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1RoleAssignmentApi#listRoleAssignments");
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
| **assignmentScopeId** | **String**| Id of the object this assignment scope refers to | |
| **assignmentScopeType** | **String**| Type of object that defines the scope of a role assignment (e.g. PROJECT, ORGANIZATION). | |
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |

### Return type

[**RoleAssignmentList**](RoleAssignmentList.md)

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

