# TermsAndConditionsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getTermsAndConditions**](TermsAndConditionsApi.md#getTermsAndConditions) | **GET** /internetAccess/v1/terms | Retrieve terms and conditions |


<a id="getTermsAndConditions"></a>
# **getTermsAndConditions**
> TermsAndConditionsPage getTermsAndConditions(accountAccountNumber, locationIbx, connectivitySourceType, product, offset, limit, type, language)

Retrieve terms and conditions

Returns Terms And Conditions as HTML text 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.TermsAndConditionsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TermsAndConditionsApi apiInstance = new TermsAndConditionsApi(defaultClient);
    String accountAccountNumber = "123111232"; // String | Account number
    String locationIbx = "CH2"; // String | IBX code for given location
    String connectivitySourceType = "COLO"; // String | Connectivity source type
    String product = "IA_C"; // String | Product
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    String type = "TERMS_AND_CONDITIONS"; // String | Agreement type
    String language = "en"; // String | 2 letter ISO 639-1 language code
    try {
      TermsAndConditionsPage result = apiInstance.getTermsAndConditions(accountAccountNumber, locationIbx, connectivitySourceType, product, offset, limit, type, language);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling TermsAndConditionsApi#getTermsAndConditions");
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
| **accountAccountNumber** | **String**| Account number | |
| **locationIbx** | **String**| IBX code for given location | |
| **connectivitySourceType** | **String**| Connectivity source type | [enum: COLO] |
| **product** | **String**| Product | [enum: IA_C, IA_VC, MC_C] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |
| **type** | **String**| Agreement type | [optional] [enum: TERMS_AND_CONDITIONS, RENEWAL_TERMS, PRICE_INCREASE_TERMS] |
| **language** | **String**| 2 letter ISO 639-1 language code | [optional] [default to en] |

### Return type

[**TermsAndConditionsPage**](TermsAndConditionsPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Terms and conditions HTML string |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

