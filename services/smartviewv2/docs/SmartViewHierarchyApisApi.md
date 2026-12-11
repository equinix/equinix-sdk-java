# SmartViewHierarchyApisApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getLocationHierarchy**](SmartViewHierarchyApisApi.md#getLocationHierarchy) | **GET** /smartview/v1/hierarchy/location | Retrieve the Location Hierarchy |
| [**getPowerHierarchy**](SmartViewHierarchyApisApi.md#getPowerHierarchy) | **GET** /smartview/v1/hierarchy/power | Retrieve the Power Hierarchy |


<a id="getLocationHierarchy"></a>
# **getLocationHierarchy**
> List&lt;HierarchyNode&gt; getLocationHierarchy(accountNo, ibx)

Retrieve the Location Hierarchy

This endpoint returns the location hierarchy and provides data for invoking other APIs such as Environmental APIs that require location hierarchy information. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewHierarchyApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewHierarchyApisApi apiInstance = new SmartViewHierarchyApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    try {
      List<HierarchyNode> result = apiInstance.getLocationHierarchy(accountNo, ibx);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewHierarchyApisApi#getLocationHierarchy");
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
| **accountNo** | **String**| Customer Account Number | |
| **ibx** | **String**| IBX Code | [optional] |

### Return type

[**List&lt;HierarchyNode&gt;**](HierarchyNode.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Location Hierarchy Details |  -  |
| **0** | Unexpected error |  -  |

<a id="getPowerHierarchy"></a>
# **getPowerHierarchy**
> List&lt;PowerHierarchyNode&gt; getPowerHierarchy(accountNo, ibx)

Retrieve the Power Hierarchy

This endpoint returns the power hierarchy and provides data for invoking other APIs such as Power APIs that require power hierarchy information. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewHierarchyApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewHierarchyApisApi apiInstance = new SmartViewHierarchyApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    try {
      List<PowerHierarchyNode> result = apiInstance.getPowerHierarchy(accountNo, ibx);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewHierarchyApisApi#getPowerHierarchy");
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
| **accountNo** | **String**| Customer Account Number | |
| **ibx** | **String**| IBX Code | [optional] |

### Return type

[**List&lt;PowerHierarchyNode&gt;**](PowerHierarchyNode.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Power Hierarchy Details |  -  |
| **0** | Unexpected error |  -  |

