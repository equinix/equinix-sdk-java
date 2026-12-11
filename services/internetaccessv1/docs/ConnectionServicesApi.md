# ConnectionServicesApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getConnectionServices**](ConnectionServicesApi.md#getConnectionServices) | **GET** /internetAccess/v1/connectionServices | Get list of available connection services |


<a id="getConnectionServices"></a>
# **getConnectionServices**
> ConnectionServicesPage getConnectionServices(mediaTypesConnectorTypesLocationsIbx, offset, limit)

Get list of available connection services

Only Connection Services available for EIA should be returned 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.ConnectionServicesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ConnectionServicesApi apiInstance = new ConnectionServicesApi(defaultClient);
    String mediaTypesConnectorTypesLocationsIbx = "SG1"; // String | IBX Code
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      ConnectionServicesPage result = apiInstance.getConnectionServices(mediaTypesConnectorTypesLocationsIbx, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ConnectionServicesApi#getConnectionServices");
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
| **mediaTypesConnectorTypesLocationsIbx** | **String**| IBX Code | |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**ConnectionServicesPage**](ConnectionServicesPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Connection Services |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

