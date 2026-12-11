# CabinetsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getCabinets**](CabinetsApi.md#getCabinets) | **GET** /internetAccess/v1/cabinets | Get list of available Cabinets |


<a id="getCabinets"></a>
# **getCabinets**
> CabinetsPage getCabinets(cageSpaceId, locationIbx, accountAccountNumber, offset, limit)

Get list of available Cabinets

Only Cabinets available for EIA should be returned 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.CabinetsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CabinetsApi apiInstance = new CabinetsApi(defaultClient);
    String cageSpaceId = "CH2:03:00603"; // String | Cage space ID
    String locationIbx = "CH2"; // String | IBX code for given location
    String accountAccountNumber = "123111232"; // String | Account number
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      CabinetsPage result = apiInstance.getCabinets(cageSpaceId, locationIbx, accountAccountNumber, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CabinetsApi#getCabinets");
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
| **cageSpaceId** | **String**| Cage space ID | [optional] |
| **locationIbx** | **String**| IBX code for given location | [optional] |
| **accountAccountNumber** | **String**| Account number | [optional] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**CabinetsPage**](CabinetsPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Cabinets |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

