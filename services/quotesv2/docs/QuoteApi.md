# QuoteApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**retrieveAQuote**](QuoteApi.md#retrieveAQuote) | **GET** /v2/quotes/{quoteId} | Retrieve a quote |


<a id="retrieveAQuote"></a>
# **retrieveAQuote**
> QuoteResponse retrieveAQuote(quoteId, ibxs)

Retrieve a quote

This method retrieves a specific quote by its ID for a user with appropriate viewing permission.

### Example
```java
// Import classes:
import com.equinix.sdk.quotesv2.ApiClient;
import com.equinix.sdk.quotesv2.ApiException;
import com.equinix.sdk.quotesv2.Configuration;
import com.equinix.sdk.quotesv2.auth.*;
import com.equinix.sdk.quotesv2.models.*;
import com.equinix.sdk.quotesv2.api.QuoteApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    QuoteApi apiInstance = new QuoteApi(defaultClient);
    String quoteId = "quoteId_example"; // String | Identifier of the quote
    List<String> ibxs = Arrays.asList(); // List<String> | List of IBXs to be filtered
    try {
      QuoteResponse result = apiInstance.retrieveAQuote(quoteId, ibxs);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling QuoteApi#retrieveAQuote");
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
| **quoteId** | **String**| Identifier of the quote | |
| **ibxs** | [**List&lt;String&gt;**](String.md)| List of IBXs to be filtered | [optional] |

### Return type

[**QuoteResponse**](QuoteResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ok |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

