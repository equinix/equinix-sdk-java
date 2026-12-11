# PrivateBetaAccessApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createPrivateBetaAccessRequest**](PrivateBetaAccessApi.md#createPrivateBetaAccessRequest) | **POST** /diloa/v1/privateBetaAccess | Create private beta access request |
| [**isPrivateBetaAllowed**](PrivateBetaAccessApi.md#isPrivateBetaAllowed) | **GET** /diloa/v1/privateBetaAccess | Check private beta permission |


<a id="createPrivateBetaAccessRequest"></a>
# **createPrivateBetaAccessRequest**
> createPrivateBetaAccessRequest(privateBetaAccessRequest)

Create private beta access request

Creates a request for an access to private beta Digital LOA Manager.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.PrivateBetaAccessApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PrivateBetaAccessApi apiInstance = new PrivateBetaAccessApi(defaultClient);
    PrivateBetaAccessRequest privateBetaAccessRequest = new PrivateBetaAccessRequest(); // PrivateBetaAccessRequest | 
    try {
      apiInstance.createPrivateBetaAccessRequest(privateBetaAccessRequest);
    } catch (ApiException e) {
      System.err.println("Exception when calling PrivateBetaAccessApi#createPrivateBetaAccessRequest");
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
| **privateBetaAccessRequest** | [**PrivateBetaAccessRequest**](PrivateBetaAccessRequest.md)|  | |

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
| **202** | Private Beta Access Request Sent |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="isPrivateBetaAllowed"></a>
# **isPrivateBetaAllowed**
> PrivateBetaPermission isPrivateBetaAllowed()

Check private beta permission

Checks if the user is authorized to use Digital LOA Manager private beta.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.PrivateBetaAccessApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PrivateBetaAccessApi apiInstance = new PrivateBetaAccessApi(defaultClient);
    try {
      PrivateBetaPermission result = apiInstance.isPrivateBetaAllowed();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PrivateBetaAccessApi#isPrivateBetaAllowed");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**PrivateBetaPermission**](PrivateBetaPermission.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Returns private beta permission |  -  |
| **401** | Unauthorized |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

