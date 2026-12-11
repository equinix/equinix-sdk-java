# EiaOrderApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getOrder**](EiaOrderApi.md#getOrder) | **GET** /internetAccess/v1/orders/{orderUUID} | Returns EIA Order details |


<a id="getOrder"></a>
# **getOrder**
> OrderDetails getOrder(orderUUID)

Returns EIA Order details

Returns Order details 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.EiaOrderApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    EiaOrderApi apiInstance = new EiaOrderApi(defaultClient);
    UUID orderUUID = UUID.fromString("d27c0f84-f1da-498e-95c0-f3d3ae02d16d"); // UUID | UUID of the checked order
    try {
      OrderDetails result = apiInstance.getOrder(orderUUID);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling EiaOrderApi#getOrder");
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
| **orderUUID** | **UUID**| UUID of the checked order | |

### Return type

[**OrderDetails**](OrderDetails.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Order details |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

