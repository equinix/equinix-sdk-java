# PowerEventsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**createPowerAlertConfiguration**](PowerEventsApi.md#createPowerAlertConfiguration) | **POST** /dcim/v3/powerEvents/configurations | Create a power alert configuration |
| [**deleteAlertConfiguration**](PowerEventsApi.md#deleteAlertConfiguration) | **DELETE** /dcim/v3/powerEvents/configurations/{alertConfigurationUid} | Delete a power alert configuration |
| [**getPowerEvents**](PowerEventsApi.md#getPowerEvents) | **GET** /dcim/v3/powerEvents/search | Search power events |
| [**pauseAlertConfiguration**](PowerEventsApi.md#pauseAlertConfiguration) | **PUT** /dcim/v3/powerEvents/configurations/{alertConfigurationUid}/pause | Pause a power alert configuration |
| [**resumeAlertConfiguration**](PowerEventsApi.md#resumeAlertConfiguration) | **PUT** /dcim/v3/powerEvents/configurations/{alertConfigurationUid}/resume | Resume a power alert configuration |
| [**searchAlertConfigurations**](PowerEventsApi.md#searchAlertConfigurations) | **GET** /dcim/v3/powerEvents/configurations/search | Search power alert configurations |
| [**updatePowerAlertConfiguration**](PowerEventsApi.md#updatePowerAlertConfiguration) | **PUT** /dcim/v3/powerEvents/configurations | Update a power alert configuration |


<a id="createPowerAlertConfiguration"></a>
# **createPowerAlertConfiguration**
> CreateAlertConfigurationCommandResponse createPowerAlertConfiguration(createAlertConfigurationCommand)

Create a power alert configuration

Creates a new power alert configuration for the specified account and IBX. The configuration defines the condition (event type and threshold) that triggers an alert and the list of recipients to be notified via email, SMS or API Subscription.  Assets can be scoped at the CAGE, CABINET, or CIRCUIT level. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.PowerEventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PowerEventsApi apiInstance = new PowerEventsApi(defaultClient);
    CreateAlertConfigurationCommand createAlertConfigurationCommand = new CreateAlertConfigurationCommand(); // CreateAlertConfigurationCommand | Request body for creating a power alert configuration
    try {
      CreateAlertConfigurationCommandResponse result = apiInstance.createPowerAlertConfiguration(createAlertConfigurationCommand);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PowerEventsApi#createPowerAlertConfiguration");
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
| **createAlertConfigurationCommand** | [**CreateAlertConfigurationCommand**](CreateAlertConfigurationCommand.md)| Request body for creating a power alert configuration | |

### Return type

[**CreateAlertConfigurationCommandResponse**](CreateAlertConfigurationCommandResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **201** | Configuration created successfully |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal server error |  -  |

<a id="deleteAlertConfiguration"></a>
# **deleteAlertConfiguration**
> deleteAlertConfiguration(alertConfigurationUid)

Delete a power alert configuration

Permanently deletes a power alert configuration identified by its &#x60;alertConfigurationUid&#x60;. Deleted configurations cannot be recovered. Consider pausing a configuration instead if you want to temporarily stop alerts without losing the configuration. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.PowerEventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PowerEventsApi apiInstance = new PowerEventsApi(defaultClient);
    String alertConfigurationUid = "9756a585-c3c1-4648-b2e1-7d8804912098"; // String | Unique identifier (UUID) of the power alert configuration to delete
    try {
      apiInstance.deleteAlertConfiguration(alertConfigurationUid);
    } catch (ApiException e) {
      System.err.println("Exception when calling PowerEventsApi#deleteAlertConfiguration");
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
| **alertConfigurationUid** | **String**| Unique identifier (UUID) of the power alert configuration to delete | |

### Return type

null (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **204** | Configuration deleted successfully |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not found |  -  |
| **500** | Internal server error |  -  |

<a id="getPowerEvents"></a>
# **getPowerEvents**
> PowerEventsPaginatedResponse getPowerEvents(limit, offset, ibx, status, edgeCollectedOn)

Search power events

This endpoint returns all power events in a paginated way. Allows narrowing returned results by submitting additional query filters.  Results can be filtered by IBX, status, and collection date. Both &#x60;limit&#x60; and &#x60;offset&#x60; are required to control pagination. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.PowerEventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PowerEventsApi apiInstance = new PowerEventsApi(defaultClient);
    Integer limit = 100; // Integer | Number of records to retrieve per request
    Integer offset = 0; // Integer | Record number to start retrieval from (0..N)
    List<String> ibx = Arrays.asList(); // List<String> | List of IBX codes to filter power events (comma-separated)
    List<String> status = Arrays.asList(); // List<String> | List of statuses to filter power events (comma-separated). Possible values - ACTIVE, INACTIVE
    String edgeCollectedOn = "2024-01-01T00:00:00.000Z"; // String | Date filter to retrieve power events collected after a specific date (ISO 8601 format)
    try {
      PowerEventsPaginatedResponse result = apiInstance.getPowerEvents(limit, offset, ibx, status, edgeCollectedOn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PowerEventsApi#getPowerEvents");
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
| **limit** | **Integer**| Number of records to retrieve per request | |
| **offset** | **Integer**| Record number to start retrieval from (0..N) | |
| **ibx** | [**List&lt;String&gt;**](String.md)| List of IBX codes to filter power events (comma-separated) | [optional] |
| **status** | [**List&lt;String&gt;**](String.md)| List of statuses to filter power events (comma-separated). Possible values - ACTIVE, INACTIVE | [optional] [enum: ACTIVE, INACTIVE] |
| **edgeCollectedOn** | **String**| Date filter to retrieve power events collected after a specific date (ISO 8601 format) | [optional] |

### Return type

[**PowerEventsPaginatedResponse**](PowerEventsPaginatedResponse.md)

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
| **500** | Internal server error |  -  |

<a id="pauseAlertConfiguration"></a>
# **pauseAlertConfiguration**
> pauseAlertConfiguration(alertConfigurationUid)

Pause a power alert configuration

Pauses an active power alert configuration. When paused, the configuration will not trigger any new power event alerts until it is resumed. The configuration remains accessible and can be resumed at any time. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.PowerEventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PowerEventsApi apiInstance = new PowerEventsApi(defaultClient);
    String alertConfigurationUid = "9756a585-c3c1-4648-b2e1-7d8804912098"; // String | Unique identifier (UUID) of the power alert configuration to pause
    try {
      apiInstance.pauseAlertConfiguration(alertConfigurationUid);
    } catch (ApiException e) {
      System.err.println("Exception when calling PowerEventsApi#pauseAlertConfiguration");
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
| **alertConfigurationUid** | **String**| Unique identifier (UUID) of the power alert configuration to pause | |

### Return type

null (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Configuration paused successfully |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not found |  -  |
| **500** | Internal server error |  -  |

<a id="resumeAlertConfiguration"></a>
# **resumeAlertConfiguration**
> resumeAlertConfiguration(alertConfigurationUid)

Resume a power alert configuration

Resumes a previously paused power alert configuration, returning it to ACTIVE state. Once resumed, the configuration will begin triggering alerts again when its defined conditions are met. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.PowerEventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PowerEventsApi apiInstance = new PowerEventsApi(defaultClient);
    String alertConfigurationUid = "9756a585-c3c1-4648-b2e1-7d8804912098"; // String | Unique identifier (UUID) of the power alert configuration to resume
    try {
      apiInstance.resumeAlertConfiguration(alertConfigurationUid);
    } catch (ApiException e) {
      System.err.println("Exception when calling PowerEventsApi#resumeAlertConfiguration");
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
| **alertConfigurationUid** | **String**| Unique identifier (UUID) of the power alert configuration to resume | |

### Return type

null (empty response body)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Configuration resumed successfully |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not found |  -  |
| **500** | Internal server error |  -  |

<a id="searchAlertConfigurations"></a>
# **searchAlertConfigurations**
> AlertPaginatedResponse searchAlertConfigurations(limit, offset, ibx, state)

Search power alert configurations

Returns a paginated list of power alert configurations matching the specified filters. Results can be filtered by IBX and state. Both &#x60;limit&#x60; and &#x60;offset&#x60; are required to control pagination. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.PowerEventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PowerEventsApi apiInstance = new PowerEventsApi(defaultClient);
    Integer limit = 100; // Integer | Number of records to retrieve per request
    Integer offset = 0; // Integer | Record number to start retrieval from (0..N)
    List<String> ibx = Arrays.asList(); // List<String> | List of IBX codes to filter configurations (comma-separated)
    List<String> state = Arrays.asList(); // List<String> | List of states to filter configurations (comma-separated). Possible values - ACTIVE, PAUSED, DELETED
    try {
      AlertPaginatedResponse result = apiInstance.searchAlertConfigurations(limit, offset, ibx, state);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PowerEventsApi#searchAlertConfigurations");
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
| **limit** | **Integer**| Number of records to retrieve per request | |
| **offset** | **Integer**| Record number to start retrieval from (0..N) | |
| **ibx** | [**List&lt;String&gt;**](String.md)| List of IBX codes to filter configurations (comma-separated) | [optional] |
| **state** | [**List&lt;String&gt;**](String.md)| List of states to filter configurations (comma-separated). Possible values - ACTIVE, PAUSED, DELETED | [optional] [enum: ACTIVE, PAUSED, DELETED] |

### Return type

[**AlertPaginatedResponse**](AlertPaginatedResponse.md)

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
| **500** | Internal server error |  -  |

<a id="updatePowerAlertConfiguration"></a>
# **updatePowerAlertConfiguration**
> updatePowerAlertConfiguration(updateAlertConfigurationCommand)

Update a power alert configuration

Updates an existing power alert configuration identified by its &#x60;alertConfigurationUid&#x60;. You can update the condition, threshold, recipients, and assets associated with the configuration. You can also change the state of the configuration to ACTIVE, PAUSED, or DELETED. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.PowerEventsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PowerEventsApi apiInstance = new PowerEventsApi(defaultClient);
    UpdateAlertConfigurationCommand updateAlertConfigurationCommand = new UpdateAlertConfigurationCommand(); // UpdateAlertConfigurationCommand | Request body for updating a power alert configuration
    try {
      apiInstance.updatePowerAlertConfiguration(updateAlertConfigurationCommand);
    } catch (ApiException e) {
      System.err.println("Exception when calling PowerEventsApi#updatePowerAlertConfiguration");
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
| **updateAlertConfigurationCommand** | [**UpdateAlertConfigurationCommand**](UpdateAlertConfigurationCommand.md)| Request body for updating a power alert configuration | |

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
| **204** | Configuration updated successfully |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal server error |  -  |

