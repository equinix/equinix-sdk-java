# EiaServiceApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createEquinixInternetAccess**](EiaServiceApi.md#createEquinixInternetAccess) | **POST** /internetAccess/v1/services | Creates Equinix Internet Access Service |
| [**deleteEquinixInternetAccess**](EiaServiceApi.md#deleteEquinixInternetAccess) | **DELETE** /internetAccess/v1/services/{serviceId} | Deletes Equinix Internet Access Service |
| [**getEquinixInternetAccessServiceDetails**](EiaServiceApi.md#getEquinixInternetAccessServiceDetails) | **GET** /internetAccess/v1/services/{serviceUuid} | Get Equinix Internet Access Service details |
| [**getEquinixInternetAccessServices**](EiaServiceApi.md#getEquinixInternetAccessServices) | **POST** /internetAccess/v1/services/search | Get Equinix Internet Access Services |


<a id="createEquinixInternetAccess"></a>
# **createEquinixInternetAccess**
> Service createEquinixInternetAccess(serviceRequest)

Creates Equinix Internet Access Service

By passing in the appropriate options, you can create Equinix Internet Access Service product. The entire request either succeeds or fails. In case of failure all the changes in the system are rolled back, so the system gets back to its stated before submitting the request 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.EiaServiceApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    EiaServiceApi apiInstance = new EiaServiceApi(defaultClient);
    ServiceRequest serviceRequest = new ServiceRequest(); // ServiceRequest | Options for creating Equinix Internet Access Service product 
    try {
      Service result = apiInstance.createEquinixInternetAccess(serviceRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling EiaServiceApi#createEquinixInternetAccess");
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
| **serviceRequest** | [**ServiceRequest**](ServiceRequest.md)| Options for creating Equinix Internet Access Service product  | |

### Return type

[**Service**](Service.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Equinix Internet Access Service Response  |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="deleteEquinixInternetAccess"></a>
# **deleteEquinixInternetAccess**
> Service deleteEquinixInternetAccess(serviceId, dryRun)

Deletes Equinix Internet Access Service

Delete Equinix Internet Access product by passing the id of the service.  The entire request either succeeds or fails. 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.EiaServiceApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    EiaServiceApi apiInstance = new EiaServiceApi(defaultClient);
    UUID serviceId = UUID.fromString("919ac898-a4b9-4f9d-b684-aa09ddc65b1b"); // UUID | Service identifier
    Boolean dryRun = true; // Boolean | Setting this parameter to true will perform only request validation without actually deleting the service
    try {
      Service result = apiInstance.deleteEquinixInternetAccess(serviceId, dryRun);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling EiaServiceApi#deleteEquinixInternetAccess");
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
| **serviceId** | **UUID**| Service identifier | |
| **dryRun** | **Boolean**| Setting this parameter to true will perform only request validation without actually deleting the service | [optional] |

### Return type

[**Service**](Service.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Equinix Internet Access Service Response  |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not found |  -  |
| **500** | Internal Server Error |  -  |

<a id="getEquinixInternetAccessServiceDetails"></a>
# **getEquinixInternetAccessServiceDetails**
> ServiceDetailsResponse getEquinixInternetAccessServiceDetails(serviceUuid)

Get Equinix Internet Access Service details

Get Equinix Internet Access Service details. 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.EiaServiceApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    EiaServiceApi apiInstance = new EiaServiceApi(defaultClient);
    UUID serviceUuid = UUID.fromString("919ac898-a4b9-4f9d-b684-aa09ddc65b1b"); // UUID | Service identifier
    try {
      ServiceDetailsResponse result = apiInstance.getEquinixInternetAccessServiceDetails(serviceUuid);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling EiaServiceApi#getEquinixInternetAccessServiceDetails");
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
| **serviceUuid** | **UUID**| Service identifier | |

### Return type

[**ServiceDetailsResponse**](ServiceDetailsResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Equinix Internet Access Service details response |  -  |
| **401** | Unauthenticated |  -  |
| **404** | Item not found |  -  |
| **500** | Internal server error |  -  |

<a id="getEquinixInternetAccessServices"></a>
# **getEquinixInternetAccessServices**
> SearchResponse getEquinixInternetAccessServices(offset, limit, sort, searchRequest)

Get Equinix Internet Access Services

Get Equinix Internet Access Services that match specified criteria. 

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.EiaServiceApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    EiaServiceApi apiInstance = new EiaServiceApi(defaultClient);
    BigDecimal offset = new BigDecimal("20"); // BigDecimal | Search result offset
    BigDecimal limit = new BigDecimal("35"); // BigDecimal | Search result limit
    String sort = "/name,-/type"; // String | Search result sorting
    SearchRequest searchRequest = new SearchRequest(); // SearchRequest | Search filters
    try {
      SearchResponse result = apiInstance.getEquinixInternetAccessServices(offset, limit, sort, searchRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling EiaServiceApi#getEquinixInternetAccessServices");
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
| **offset** | **BigDecimal**| Search result offset | [optional] |
| **limit** | **BigDecimal**| Search result limit | [optional] |
| **sort** | **String**| Search result sorting | [optional] |
| **searchRequest** | [**SearchRequest**](SearchRequest.md)| Search filters | [optional] |

### Return type

[**SearchResponse**](SearchResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Equinix Internet Access Viewer response |  -  |
| **400** | Invalid input parameter |  -  |
| **401** | Unauthenticated |  -  |
| **403** | Unathorized |  -  |
| **500** | Internal server error |  -  |

