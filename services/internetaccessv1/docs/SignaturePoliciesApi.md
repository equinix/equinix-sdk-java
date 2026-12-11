# SignaturePoliciesApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getSignaturePolicies**](SignaturePoliciesApi.md#getSignaturePolicies) | **GET** /internetAccess/v1/signaturePolicies | List signature policies |


<a id="getSignaturePolicies"></a>
# **getSignaturePolicies**
> SignaturePoliciesPage getSignaturePolicies(offset, limit, locationCountryCode)

List signature policies

Returns list of signature policies as JSON object list 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.SignaturePoliciesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SignaturePoliciesApi apiInstance = new SignaturePoliciesApi(defaultClient);
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    String locationCountryCode = "US"; // String | Country code
    try {
      SignaturePoliciesPage result = apiInstance.getSignaturePolicies(offset, limit, locationCountryCode);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SignaturePoliciesApi#getSignaturePolicies");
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
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |
| **locationCountryCode** | **String**| Country code | [optional] |

### Return type

[**SignaturePoliciesPage**](SignaturePoliciesPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Signature policies list |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

