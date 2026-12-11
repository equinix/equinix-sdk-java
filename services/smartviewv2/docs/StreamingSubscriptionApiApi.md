# StreamingSubscriptionApiApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createSubscription**](StreamingSubscriptionApiApi.md#createSubscription) | **POST** /smartview/v2/streaming/subscriptions | Create subscription endpoint |
| [**deleteSubscriptionById**](StreamingSubscriptionApiApi.md#deleteSubscriptionById) | **DELETE** /smartview/v2/streaming/subscriptions/{id} | Delete subscription |
| [**getAllSubscriptions**](StreamingSubscriptionApiApi.md#getAllSubscriptions) | **GET** /smartview/v2/streaming/subscriptions | Retrieve all subscriptions |
| [**getCertificate**](StreamingSubscriptionApiApi.md#getCertificate) | **GET** /smartview/v2/streaming/subscriptions/certificate | Get subscription certificate endpoint |
| [**getSubscriptionById**](StreamingSubscriptionApiApi.md#getSubscriptionById) | **GET** /smartview/v2/streaming/subscriptions/{id} | Retrieve subscription by ID |
| [**getSubscriptionData**](StreamingSubscriptionApiApi.md#getSubscriptionData) | **GET** /smartview/v2/streaming/subscriptionData/{subscriptionId} | Retrieve subscription data via REST |
| [**updateSubscription**](StreamingSubscriptionApiApi.md#updateSubscription) | **PUT** /smartview/v2/streaming/subscriptions/{id} | Update subscription |


<a id="createSubscription"></a>
# **createSubscription**
> createSubscription(subscriptionRequest)

Create subscription endpoint

The endpoint allows users to define and create a new streaming subscription for a given organization.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.StreamingSubscriptionApiApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    StreamingSubscriptionApiApi apiInstance = new StreamingSubscriptionApiApi(defaultClient);
    SubscriptionRequest subscriptionRequest = new SubscriptionRequest(); // SubscriptionRequest | 
    try {
      apiInstance.createSubscription(subscriptionRequest);
    } catch (ApiException e) {
      System.err.println("Exception when calling StreamingSubscriptionApiApi#createSubscription");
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
| **subscriptionRequest** | [**SubscriptionRequest**](SubscriptionRequest.md)|  | [optional] |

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
| **201** | Created |  * Location - Location of created subscription. For Example - /smartview/v2/streaming/subscriptions/607460b4e4a78360425bca56 <br>  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **422** | Unprocessable entity |  -  |
| **500** | Internal server error |  -  |

<a id="deleteSubscriptionById"></a>
# **deleteSubscriptionById**
> deleteSubscriptionById(id)

Delete subscription

This endpoint allows users to delete and remove an existing streaming subscription for a given organization.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.StreamingSubscriptionApiApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    StreamingSubscriptionApiApi apiInstance = new StreamingSubscriptionApiApi(defaultClient);
    String id = "id_example"; // String | 
    try {
      apiInstance.deleteSubscriptionById(id);
    } catch (ApiException e) {
      System.err.println("Exception when calling StreamingSubscriptionApiApi#deleteSubscriptionById");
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
| **id** | **String**|  | |

### Return type

null (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | No Content |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal server error |  -  |

<a id="getAllSubscriptions"></a>
# **getAllSubscriptions**
> List&lt;SubscriptionResponse&gt; getAllSubscriptions()

Retrieve all subscriptions

This endpoint allows users to fetch details for all streaming subscriptions for a given organization.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.StreamingSubscriptionApiApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    StreamingSubscriptionApiApi apiInstance = new StreamingSubscriptionApiApi(defaultClient);
    try {
      List<SubscriptionResponse> result = apiInstance.getAllSubscriptions();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling StreamingSubscriptionApiApi#getAllSubscriptions");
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

[**List&lt;SubscriptionResponse&gt;**](SubscriptionResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal server error |  -  |

<a id="getCertificate"></a>
# **getCertificate**
> SubscriptionCertificateResponse getCertificate(channelType)

Get subscription certificate endpoint

The Certificate endpoint allows users to retrieve certificates based on the specified channelType (AWS_IOT_CORE and WEBHOOK)

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.StreamingSubscriptionApiApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    StreamingSubscriptionApiApi apiInstance = new StreamingSubscriptionApiApi(defaultClient);
    String channelType = "AWS_IOT_CORE"; // String | 
    try {
      SubscriptionCertificateResponse result = apiInstance.getCertificate(channelType);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling StreamingSubscriptionApiApi#getCertificate");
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
| **channelType** | **String**|  | [enum: AWS_IOT_CORE, WEBHOOK] |

### Return type

[**SubscriptionCertificateResponse**](SubscriptionCertificateResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal server error |  -  |

<a id="getSubscriptionById"></a>
# **getSubscriptionById**
> SubscriptionResponse getSubscriptionById(id)

Retrieve subscription by ID

This endpoint allows users to fetch details for a given streaming subscription for a given organization.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.StreamingSubscriptionApiApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    StreamingSubscriptionApiApi apiInstance = new StreamingSubscriptionApiApi(defaultClient);
    String id = "id_example"; // String | 
    try {
      SubscriptionResponse result = apiInstance.getSubscriptionById(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling StreamingSubscriptionApiApi#getSubscriptionById");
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
| **id** | **String**|  | |

### Return type

[**SubscriptionResponse**](SubscriptionResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal server error |  -  |

<a id="getSubscriptionData"></a>
# **getSubscriptionData**
> SubscriptionData getSubscriptionData(subscriptionId, ibxs, messageTypes, streamIds, offset, limit)

Retrieve subscription data via REST

This endpoint allows users to obtain API+ near real time data via a simple REST endpoint by employing subscription ID alongside other specified criteria, enabling a comprehensive and targeted approach to data retrieval. Subscription data endpoint works for the REST Channel only.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.StreamingSubscriptionApiApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    StreamingSubscriptionApiApi apiInstance = new StreamingSubscriptionApiApi(defaultClient);
    String subscriptionId = "subscriptionId_example"; // String | Subscription ID
    List<String> ibxs = Arrays.asList(); // List<String> | Filter, set of IBXs
    List<String> messageTypes = Arrays.asList(); // List<String> | Filter, set of message types
    List<String> streamIds = Arrays.asList(); // List<String> | Filter, set of stream IDs
    Integer offset = 0; // Integer | Pagination, offset of the first item
    Integer limit = 250; // Integer | Pagination, limit of items returned
    try {
      SubscriptionData result = apiInstance.getSubscriptionData(subscriptionId, ibxs, messageTypes, streamIds, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling StreamingSubscriptionApiApi#getSubscriptionData");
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
| **subscriptionId** | **String**| Subscription ID | |
| **ibxs** | [**List&lt;String&gt;**](String.md)| Filter, set of IBXs | [optional] |
| **messageTypes** | [**List&lt;String&gt;**](String.md)| Filter, set of message types | [optional] [enum: ALARM, ALERT, ENVIRONMENTAL, METERED_POWER, POWER, TAG_POINT] |
| **streamIds** | [**List&lt;String&gt;**](String.md)| Filter, set of stream IDs | [optional] |
| **offset** | **Integer**| Pagination, offset of the first item | [optional] [default to 0] |
| **limit** | **Integer**| Pagination, limit of items returned | [optional] [default to 250] |

### Return type

[**SubscriptionData**](SubscriptionData.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal server error |  -  |

<a id="updateSubscription"></a>
# **updateSubscription**
> updateSubscription(id, subscriptionRequest)

Update subscription

This endpoint allows users to modify and update an existing streaming subscription for a given organization. Request payload replaces current subscription.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.StreamingSubscriptionApiApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    StreamingSubscriptionApiApi apiInstance = new StreamingSubscriptionApiApi(defaultClient);
    String id = "id_example"; // String | 
    SubscriptionRequest subscriptionRequest = new SubscriptionRequest(); // SubscriptionRequest | 
    try {
      apiInstance.updateSubscription(id, subscriptionRequest);
    } catch (ApiException e) {
      System.err.println("Exception when calling StreamingSubscriptionApiApi#updateSubscription");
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
| **id** | **String**|  | |
| **subscriptionRequest** | [**SubscriptionRequest**](SubscriptionRequest.md)|  | [optional] |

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
| **204** | No Content |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **422** | Unprocessable entity |  -  |
| **500** | Internal server error |  -  |

