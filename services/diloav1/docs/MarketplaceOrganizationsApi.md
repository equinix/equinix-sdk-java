# MarketplaceOrganizationsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**findOrganizations**](MarketplaceOrganizationsApi.md#findOrganizations) | **GET** /diloa/v1/organizations | Marketplace organizations selection |


<a id="findOrganizations"></a>
# **findOrganizations**
> List&lt;CustomerOrganization&gt; findOrganizations(locationIbx, productType)

Marketplace organizations selection

Search organizations available in a given IBX data center.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.MarketplaceOrganizationsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    MarketplaceOrganizationsApi apiInstance = new MarketplaceOrganizationsApi(defaultClient);
    String locationIbx = "AM11"; // String | IBX data center identifier.
    List<String> productType = Arrays.asList(); // List<String> | Product types.
    try {
      List<CustomerOrganization> result = apiInstance.findOrganizations(locationIbx, productType);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling MarketplaceOrganizationsApi#findOrganizations");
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
| **locationIbx** | **String**| IBX data center identifier. | |
| **productType** | [**List&lt;String&gt;**](String.md)| Product types. | [optional] [enum: CROSS_CONNECT] |

### Return type

[**List&lt;CustomerOrganization&gt;**](CustomerOrganization.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of available organizations |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **500** | Internal Server Error |  -  |

