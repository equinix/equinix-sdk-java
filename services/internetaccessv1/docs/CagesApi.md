# CagesApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getCages**](CagesApi.md#getCages) | **GET** /internetAccess/v1/cages | Get list of available Cages |


<a id="getCages"></a>
# **getCages**
> CagesPage getCages(locationIbx, accountAccountNumber, offset, limit)

Get list of available Cages

Only Cages available for EIA should be returned 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.CagesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CagesApi apiInstance = new CagesApi(defaultClient);
    String locationIbx = "CH2"; // String | IBX code for given location
    String accountAccountNumber = "123111232"; // String | Account number
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      CagesPage result = apiInstance.getCages(locationIbx, accountAccountNumber, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CagesApi#getCages");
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
| **locationIbx** | **String**| IBX code for given location | |
| **accountAccountNumber** | **String**| Account number | |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**CagesPage**](CagesPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Cages |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

