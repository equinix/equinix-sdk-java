# LoaRequestsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createRequest**](LoaRequestsApi.md#createRequest) | **POST** /diloa/v1/digitalLoas/loaRequests | Create Digital LOA Request |


<a id="createRequest"></a>
# **createRequest**
> createRequest(createLoaRequest)

Create Digital LOA Request

Creates a Digital LOA request.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaRequestsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaRequestsApi apiInstance = new LoaRequestsApi(defaultClient);
    CreateLoaRequest createLoaRequest = new CreateLoaRequest(); // CreateLoaRequest | 
    try {
      apiInstance.createRequest(createLoaRequest);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaRequestsApi#createRequest");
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
| **createLoaRequest** | [**CreateLoaRequest**](CreateLoaRequest.md)|  | |

### Return type

null (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Digital LOA Request Submitted |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

