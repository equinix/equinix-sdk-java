# ProductAvailabilityApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getIbx**](ProductAvailabilityApi.md#getIbx) | **GET** /internetAccess/v1/ibxs/{ibx} | Returns requested IBX where EIA is available |
| [**getIbxs**](ProductAvailabilityApi.md#getIbxs) | **GET** /internetAccess/v1/ibxs | Returns IBXs where EIA is available |


<a id="getIbx"></a>
# **getIbx**
> Ibx getIbx(ibx, serviceConnectionType, connectionAsideAccessPointType)

Returns requested IBX where EIA is available

Get IBX

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.ProductAvailabilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ProductAvailabilityApi apiInstance = new ProductAvailabilityApi(defaultClient);
    String ibx = "WA1"; // String | Ibx code
    String serviceConnectionType = "IA_C"; // String | Service connection type (physical, virtual)
    String connectionAsideAccessPointType = "COLO"; // String | Service connection access point type. When not provided, COLO type is used by default.
    try {
      Ibx result = apiInstance.getIbx(ibx, serviceConnectionType, connectionAsideAccessPointType);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ProductAvailabilityApi#getIbx");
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
| **ibx** | **String**| Ibx code | |
| **serviceConnectionType** | **String**| Service connection type (physical, virtual) | [optional] [enum: IA_C, IA_VC] |
| **connectionAsideAccessPointType** | **String**| Service connection access point type. When not provided, COLO type is used by default. | [optional] [enum: COLO, VD] |

### Return type

[**Ibx**](Ibx.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Metros and IBXs |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

<a id="getIbxs"></a>
# **getIbxs**
> IbxPage getIbxs(serviceConnectionType, offset, limit, connectionAsideAccessPointType)

Returns IBXs where EIA is available

Get IBXs

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.ProductAvailabilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ProductAvailabilityApi apiInstance = new ProductAvailabilityApi(defaultClient);
    String serviceConnectionType = "IA_C"; // String | Service connection type (physical, virtual)
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    String connectionAsideAccessPointType = "COLO"; // String | Service connection access point type. When not provided, COLO type is used by default.
    try {
      IbxPage result = apiInstance.getIbxs(serviceConnectionType, offset, limit, connectionAsideAccessPointType);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ProductAvailabilityApi#getIbxs");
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
| **serviceConnectionType** | **String**| Service connection type (physical, virtual) | [enum: IA_C, IA_VC] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |
| **connectionAsideAccessPointType** | **String**| Service connection access point type. When not provided, COLO type is used by default. | [optional] [enum: COLO, VD] |

### Return type

[**IbxPage**](IbxPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Metros and IBXs |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

