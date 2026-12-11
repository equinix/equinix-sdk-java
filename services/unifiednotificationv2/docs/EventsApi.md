# EventsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getNotifications**](EventsApi.md#getNotifications) | **POST** /notifications/v2/events/findAll | Search notification |


<a id="getNotifications"></a>
# **getNotifications**
> EventSearchResponse getNotifications(eventSearchRequest)

Search notification

Search events by search criteria

### Example
```java
// Import classes:
import com.equinix.sdk.unifiednotificationv2.ApiClient;
import com.equinix.sdk.unifiednotificationv2.ApiException;
import com.equinix.sdk.unifiednotificationv2.Configuration;
import com.equinix.sdk.unifiednotificationv2.auth.*;
import com.equinix.sdk.unifiednotificationv2.models.*;
import com.equinix.sdk.unifiednotificationv2.api.EventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    EventsApi apiInstance = new EventsApi(defaultClient);
    EventSearchRequest eventSearchRequest = new EventSearchRequest(); // EventSearchRequest | 
    try {
      EventSearchResponse result = apiInstance.getNotifications(eventSearchRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling EventsApi#getNotifications");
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
| **eventSearchRequest** | [**EventSearchRequest**](EventSearchRequest.md)|  | [optional] |

### Return type

[**EventSearchResponse**](EventSearchResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success response |  -  |
| **400** | Bad request |  -  |
| **403** | Authentication failed or user doesn&#39;t have permissions for requested operation. |  -  |
| **500** | Something went wrong. Please contact customer service. |  -  |

