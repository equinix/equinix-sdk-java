# PatchPanelsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getPatchPanels**](PatchPanelsApi.md#getPatchPanels) | **GET** /internetAccess/v1/patchPanels | Get list of available Patch Panels |


<a id="getPatchPanels"></a>
# **getPatchPanels**
> PatchPanelsPage getPatchPanels(locationIbx, accountAccountNumber, cageSpaceId, cabinetSpaceId, mediaTypesName, offset, limit)

Get list of available Patch Panels

Only Cages available for EIA should be returned 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.PatchPanelsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PatchPanelsApi apiInstance = new PatchPanelsApi(defaultClient);
    String locationIbx = "CH2"; // String | IBX code for given location
    String accountAccountNumber = "123111232"; // String | Account number
    String cageSpaceId = "CH2:03:00603"; // String | Cage space ID
    String cabinetSpaceId = "CH1:01:011201:0204"; // String | Cabinet space ID
    String mediaTypesName = "SINGLE_MODE_FIBER"; // String | Media Type
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      PatchPanelsPage result = apiInstance.getPatchPanels(locationIbx, accountAccountNumber, cageSpaceId, cabinetSpaceId, mediaTypesName, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PatchPanelsApi#getPatchPanels");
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
| **cageSpaceId** | **String**| Cage space ID | |
| **cabinetSpaceId** | **String**| Cabinet space ID | |
| **mediaTypesName** | **String**| Media Type | [optional] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**PatchPanelsPage**](PatchPanelsPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Patch Panels |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

