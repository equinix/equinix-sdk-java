# PricesApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**searchPrices**](PricesApi.md#searchPrices) | **POST** /internetAccess/v1/prices/search | Search EIA prices |


<a id="searchPrices"></a>
# **searchPrices**
> PriceSearchResponse searchPrices(filterBody, offset, limit)

Search EIA prices

Search Equinix Internet Access prices by criteria. Currency depends on the billing account. Internally prices are processed according to ISO 4217 standard. Prices are returned as numbers. If for any reason a product or its part is provided for free, then it will be listed in the response with a price of 0.

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.PricesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PricesApi apiInstance = new PricesApi(defaultClient);
    FilterBody filterBody = new FilterBody(); // FilterBody | 
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      PriceSearchResponse result = apiInstance.searchPrices(filterBody, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PricesApi#searchPrices");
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
| **filterBody** | [**FilterBody**](FilterBody.md)|  | |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**PriceSearchResponse**](PriceSearchResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Bad Request |  -  |
| **500** | Internal Server Error |  -  |

