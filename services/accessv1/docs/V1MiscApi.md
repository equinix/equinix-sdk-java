# V1MiscApi

All URIs are relative to *https://access.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getEffectivePermissions**](V1MiscApi.md#getEffectivePermissions) | **GET** /v1/projects/{projectId}/effectivePermissions | Get Effective Permissions |
| [**getServicePolicySchema**](V1MiscApi.md#getServicePolicySchema) | **GET** /v1/projects/{projectId}/servicePolicySchemas | Get Service Policy Schema |
| [**listActionSets**](V1MiscApi.md#listActionSets) | **GET** /v1/projects/{projectId}/actionSets | List Action Sets |
| [**listActions**](V1MiscApi.md#listActions) | **GET** /v1/projects/{projectId}/actions | List Actions |
| [**listResourceTypes**](V1MiscApi.md#listResourceTypes) | **GET** /v1/projects/{projectId}/resourceTypes | List Resource Types |
| [**pageResourceTypeActions**](V1MiscApi.md#pageResourceTypeActions) | **GET** /v1/projects/{projectId}/resourceTypeActions | Page Resource Type Actions |


<a id="getEffectivePermissions"></a>
# **getEffectivePermissions**
> EffectivePermissions getEffectivePermissions(projectId, serviceId, projectErn)

Get Effective Permissions

Returns a unified representation of the caller&#39;s permissions for a given service,    based on the supplied access token.    A user in possession of a valid access token is always authorized to perform this operation.    There is no corresponding action id, because permission to perform the operation does not depend    on the role assignments or access policy of the caller.     Permissions are always returned in the context of a specific project.    When a project id is not supplied, permissions are returned for the project containing access    policy in the access token&#39;s scope. When the access token is not associated with an access policy,    a project id must be specified.  The auth token&#39;s access policy must allow &#x60;action:use/getEffectivePermissions&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1MiscApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1MiscApi apiInstance = new V1MiscApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String serviceId = "serviceId_example"; // String | Fully qualified, universally unique id of a service.
    String projectErn = "projectErn_example"; // String | Equinix Resource Name of a project. Mutually exclusive with projectId.
    try {
      EffectivePermissions result = apiInstance.getEffectivePermissions(projectId, serviceId, projectErn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1MiscApi#getEffectivePermissions");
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
| **serviceId** | **String**| Fully qualified, universally unique id of a service. | |
| **projectErn** | **String**| Equinix Resource Name of a project. Mutually exclusive with projectId. | [optional] |

### Return type

[**EffectivePermissions**](EffectivePermissions.md)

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

<a id="getServicePolicySchema"></a>
# **getServicePolicySchema**
> ServicePolicySchema getServicePolicySchema(projectId, serviceId)

Get Service Policy Schema

Allows a user to retrieve the Cedar schema for the given service, in JSON representation. The Cedar schema describes   the attributes and resource types that can be referenced in access policy conditions for each action of the   service. Access is controlled based on the project identified by &#x60;projectId&#x60;.  The auth token&#39;s access policy must allow &#x60;action:use/getServicePolicySchema&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1MiscApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1MiscApi apiInstance = new V1MiscApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String serviceId = "serviceId_example"; // String | Fully qualified, universally unique id of a service.
    try {
      ServicePolicySchema result = apiInstance.getServicePolicySchema(projectId, serviceId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1MiscApi#getServicePolicySchema");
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
| **serviceId** | **String**| Fully qualified, universally unique id of a service. | |

### Return type

[**ServicePolicySchema**](ServicePolicySchema.md)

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

<a id="listActionSets"></a>
# **listActionSets**
> ServiceActionSetNoErnList listActionSets(projectId, serviceId, pageToken, pageSize, projectErn)

List Action Sets

Allows a user to page through the action sets defined for a given &#x60;serviceId&#x60;. This allows users to discover what   action sets are available to be used when defining access policies. Access to this is operation is controlled by   the project specified by &#x60;projectId&#x60;.  The results are filtered according to the service mask of that same project.  The auth token&#39;s access policy must allow &#x60;action:use/listActionSets&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1MiscApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1MiscApi apiInstance = new V1MiscApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String serviceId = "serviceId_example"; // String | Fully qualified, universally unique id of a service.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    String projectErn = "projectErn_example"; // String | Equinix Resource Name of a project. Mutually exclusive with projectId.
    try {
      ServiceActionSetNoErnList result = apiInstance.listActionSets(projectId, serviceId, pageToken, pageSize, projectErn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1MiscApi#listActionSets");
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
| **serviceId** | **String**| Fully qualified, universally unique id of a service. | |
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |
| **projectErn** | **String**| Equinix Resource Name of a project. Mutually exclusive with projectId. | [optional] |

### Return type

[**ServiceActionSetNoErnList**](ServiceActionSetNoErnList.md)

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

<a id="listActions"></a>
# **listActions**
> ActionList listActions(projectId, serviceId, pageToken, pageSize, projectErn)

List Actions

Allows a user to page through the actions defined for a given &#x60;serviceId&#x60;. This allows users to discover what actions   are available to be used when defining access policies.  Access to this is operation is controlled by   the project specified by &#x60;projectId&#x60;.  The results are filtered   according to the service mask of that same project. The results will include actions from all of the   aspects which are accessible based on the service mask. When the service mask does not allow any access to the   service an exception is thrown.  The auth token&#39;s access policy must allow &#x60;action:use/listActions&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1MiscApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1MiscApi apiInstance = new V1MiscApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String serviceId = "serviceId_example"; // String | Fully qualified, universally unique id of a service.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    String projectErn = "projectErn_example"; // String | Equinix Resource Name of a project. Mutually exclusive with projectId.
    try {
      ActionList result = apiInstance.listActions(projectId, serviceId, pageToken, pageSize, projectErn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1MiscApi#listActions");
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
| **serviceId** | **String**| Fully qualified, universally unique id of a service. | |
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |
| **projectErn** | **String**| Equinix Resource Name of a project. Mutually exclusive with projectId. | [optional] |

### Return type

[**ActionList**](ActionList.md)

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

<a id="listResourceTypes"></a>
# **listResourceTypes**
> ResourceTypeList listResourceTypes(projectId, serviceId, pageToken, pageSize, projectErn)

List Resource Types

Allows a user to page through the resource types defined for a given &#x60;serviceId&#x60;. This allows users to discover what   resource types are available to be used when defining access policies. Access to this is operation is controlled by   the project specified by &#x60;projectId&#x60;. When the service mask that   applies to the project does not allow any access to the service an exception is thrown.  The auth token&#39;s access policy must allow &#x60;action:use/listResourceTypes&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1MiscApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1MiscApi apiInstance = new V1MiscApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String serviceId = "serviceId_example"; // String | Fully qualified, universally unique id of a service.
    String pageToken = "pageToken_example"; // String | Opaque token identifying the page of results to retrieve.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    String projectErn = "projectErn_example"; // String | Equinix Resource Name of a project. Mutually exclusive with projectId.
    try {
      ResourceTypeList result = apiInstance.listResourceTypes(projectId, serviceId, pageToken, pageSize, projectErn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1MiscApi#listResourceTypes");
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
| **serviceId** | **String**| Fully qualified, universally unique id of a service. | |
| **pageToken** | **String**| Opaque token identifying the page of results to retrieve. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |
| **projectErn** | **String**| Equinix Resource Name of a project. Mutually exclusive with projectId. | [optional] |

### Return type

[**ResourceTypeList**](ResourceTypeList.md)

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

<a id="pageResourceTypeActions"></a>
# **pageResourceTypeActions**
> ResourceTypeActionPage pageResourceTypeActions(projectId, serviceId, resourceType, resourceTypeServiceId, lastAction, pageSize, projectErn)

Page Resource Type Actions

Allows a user to page through the actions which can be invoked for a given &#x60;serviceId&#x60; and &#x60;resourceType&#x60;. This   allows users to discover what actions apply to what resource types when defining access policies.   Access to this is operation is controlled by the project specified by &#x60;projectId&#x60;. When the service mask that   applies to the project does not allow any access to the service an exception is thrown.  The auth token&#39;s access policy must allow &#x60;action:use/listResourceTypeActions&#x60;.

### Example
```java
// Import classes:
import com.equinix.sdk.accessv1.ApiClient;
import com.equinix.sdk.accessv1.ApiException;
import com.equinix.sdk.accessv1.Configuration;
import com.equinix.sdk.accessv1.auth.*;
import com.equinix.sdk.accessv1.models.*;
import com.equinix.sdk.accessv1.api.V1MiscApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://access.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1MiscApi apiInstance = new V1MiscApi(defaultClient);
    String projectId = "projectId_example"; // String | Globally unique identifier of a project. Callers may URL encode this value.
    String serviceId = "serviceId_example"; // String | Fully qualified, universally unique id of the service owning the resource type.
    String resourceType = "resourceType_example"; // String | Identifies the resource type within the service.
    String resourceTypeServiceId = "resourceTypeServiceId_example"; // String | Service id of the resource type, if different from serviceId.
    String lastAction = "lastAction_example"; // String | Id of the last action received; used for cursor-based pagination.
    Integer pageSize = 100; // Integer | Maximum number of results to return per page.
    String projectErn = "projectErn_example"; // String | Equinix Resource Name of a project. Mutually exclusive with projectId.
    try {
      ResourceTypeActionPage result = apiInstance.pageResourceTypeActions(projectId, serviceId, resourceType, resourceTypeServiceId, lastAction, pageSize, projectErn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1MiscApi#pageResourceTypeActions");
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
| **serviceId** | **String**| Fully qualified, universally unique id of the service owning the resource type. | |
| **resourceType** | **String**| Identifies the resource type within the service. | |
| **resourceTypeServiceId** | **String**| Service id of the resource type, if different from serviceId. | [optional] |
| **lastAction** | **String**| Id of the last action received; used for cursor-based pagination. | [optional] |
| **pageSize** | [**Integer**](.md)| Maximum number of results to return per page. | [optional] [default to 100] |
| **projectErn** | **String**| Equinix Resource Name of a project. Mutually exclusive with projectId. | [optional] |

### Return type

[**ResourceTypeActionPage**](ResourceTypeActionPage.md)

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

