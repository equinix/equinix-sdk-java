# LoaChangesApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**findChangeByUuid**](LoaChangesApi.md#findChangeByUuid) | **GET** /diloa/v1/digitalLoas/{uuid}/changes/{changeUuid} | Get specified Digital LOA change |
| [**findChangesByLoaUuid**](LoaChangesApi.md#findChangesByLoaUuid) | **GET** /diloa/v1/digitalLoas/{uuid}/changes | Get specified Digital LOA changes |


<a id="findChangeByUuid"></a>
# **findChangeByUuid**
> LoaChange findChangeByUuid(uuid, changeUuid)

Get specified Digital LOA change

Returns details of a specified Digital LOA change.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaChangesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaChangesApi apiInstance = new LoaChangesApi(defaultClient);
    String uuid = "079dc798-05e8-11ed-b939-0242ac120002"; // String | Digital LOA unique identifier.
    String changeUuid = "4c7d67e2-bbf2-4407-bcff-05a385ed0d4e"; // String | Digital LOA change unique identifier.
    try {
      LoaChange result = apiInstance.findChangeByUuid(uuid, changeUuid);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaChangesApi#findChangeByUuid");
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
| **uuid** | **String**| Digital LOA unique identifier. | |
| **changeUuid** | **String**| Digital LOA change unique identifier. | |

### Return type

[**LoaChange**](LoaChange.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Digital LOA change record |  -  |
| **401** | Unauthorized |  -  |
| **404** | Not Found |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="findChangesByLoaUuid"></a>
# **findChangesByLoaUuid**
> List&lt;LoaChange&gt; findChangesByLoaUuid(uuid)

Get specified Digital LOA changes

Returns a set of Digital LOA changes.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaChangesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaChangesApi apiInstance = new LoaChangesApi(defaultClient);
    String uuid = "079dc798-05e8-11ed-b939-0242ac120002"; // String | Digital LOA unique identifier.
    try {
      List<LoaChange> result = apiInstance.findChangesByLoaUuid(uuid);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaChangesApi#findChangesByLoaUuid");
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
| **uuid** | **String**| Digital LOA unique identifier. | |

### Return type

[**List&lt;LoaChange&gt;**](LoaChange.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Digital LOA changes |  -  |
| **401** | Unauthorized |  -  |
| **404** | Not Found |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

