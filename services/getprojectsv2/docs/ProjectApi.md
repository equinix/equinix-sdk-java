# ProjectApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getAllProjects**](ProjectApi.md#getAllProjects) | **GET** /resourceManager/v2/projects | To retrieve projects of a root organization |


<a id="getAllProjects"></a>
# **getAllProjects**
> ProjectV2PaginatedResponse getAllProjects(includePermissions, includeInbox, limit, offset)

To retrieve projects of a root organization

To get projects associated to a root organization based on the user permissions

### Example
```java
// Import classes:
import com.equinix.sdk.getprojectsv2.ApiClient;
import com.equinix.sdk.getprojectsv2.ApiException;
import com.equinix.sdk.getprojectsv2.Configuration;
import com.equinix.sdk.getprojectsv2.auth.*;
import com.equinix.sdk.getprojectsv2.models.*;
import com.equinix.sdk.getprojectsv2.api.ProjectApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ProjectApi apiInstance = new ProjectApi(defaultClient);
    Boolean includePermissions = false; // Boolean | whether to include the user permissions on the project resource
    Boolean includeInbox = false; // Boolean | Whether to include the projects with inbox classification or not
    Integer limit = 20; // Integer | Limits the number of returned results
    Integer offset = 0; // Integer | Offset from which start returned results
    try {
      ProjectV2PaginatedResponse result = apiInstance.getAllProjects(includePermissions, includeInbox, limit, offset);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ProjectApi#getAllProjects");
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
| **includePermissions** | **Boolean**| whether to include the user permissions on the project resource | [optional] [default to false] |
| **includeInbox** | **Boolean**| Whether to include the projects with inbox classification or not | [optional] [default to false] |
| **limit** | **Integer**| Limits the number of returned results | [optional] [default to 20] |
| **offset** | **Integer**| Offset from which start returned results | [optional] [default to 0] |

### Return type

[**ProjectV2PaginatedResponse**](ProjectV2PaginatedResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of projects |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

