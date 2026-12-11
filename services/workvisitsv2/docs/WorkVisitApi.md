# WorkVisitApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**scheduleWorkVisitServices**](WorkVisitApi.md#scheduleWorkVisitServices) | **POST** /colocations/v2/orders/workVisits | Schedule Work Visit Services |
| [**updateAWorkVisitOrder**](WorkVisitApi.md#updateAWorkVisitOrder) | **PATCH** /colocations/v2/orders/workVisits/{orderId} | Update a work visit order |


<a id="scheduleWorkVisitServices"></a>
# **scheduleWorkVisitServices**
> scheduleWorkVisitServices(workvisitCreate)

Schedule Work Visit Services

This method creates a work visit request that grants IBX visitors access for up to two weeks. This can only be done by a user with work visit request permission.

### Example
```java
// Import classes:
import com.equinix.sdk.workvisitsv2.ApiClient;
import com.equinix.sdk.workvisitsv2.ApiException;
import com.equinix.sdk.workvisitsv2.Configuration;
import com.equinix.sdk.workvisitsv2.auth.*;
import com.equinix.sdk.workvisitsv2.models.*;
import com.equinix.sdk.workvisitsv2.api.WorkVisitApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    WorkVisitApi apiInstance = new WorkVisitApi(defaultClient);
    WorkvisitCreate workvisitCreate = new WorkvisitCreate(); // WorkvisitCreate | 
    try {
      apiInstance.scheduleWorkVisitServices(workvisitCreate);
    } catch (ApiException e) {
      System.err.println("Exception when calling WorkVisitApi#scheduleWorkVisitServices");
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
| **workvisitCreate** | [**WorkvisitCreate**](WorkvisitCreate.md)|  | [optional] |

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
| **201** | Created |  * Location - Location of Work Visit request \&quot;/orders/1-23232322\&quot; <br>  |
| **400** | Bad Request |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="updateAWorkVisitOrder"></a>
# **updateAWorkVisitOrder**
> updateAWorkVisitOrder(orderId, modifyRequest)

Update a work visit order

This method modifies work visit details, such as contacts and visiting information, for a user with work visit request permission.

### Example
```java
// Import classes:
import com.equinix.sdk.workvisitsv2.ApiClient;
import com.equinix.sdk.workvisitsv2.ApiException;
import com.equinix.sdk.workvisitsv2.Configuration;
import com.equinix.sdk.workvisitsv2.auth.*;
import com.equinix.sdk.workvisitsv2.models.*;
import com.equinix.sdk.workvisitsv2.api.WorkVisitApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    WorkVisitApi apiInstance = new WorkVisitApi(defaultClient);
    String orderId = "orderId_example"; // String | Identifier of the work visit orders
    ModifyRequest modifyRequest = new ModifyRequest(); // ModifyRequest | The work visit order to be updated
    try {
      apiInstance.updateAWorkVisitOrder(orderId, modifyRequest);
    } catch (ApiException e) {
      System.err.println("Exception when calling WorkVisitApi#updateAWorkVisitOrder");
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
| **orderId** | **String**| Identifier of the work visit orders | |
| **modifyRequest** | [**ModifyRequest**](ModifyRequest.md)| The work visit order to be updated | |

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
| **202** | Accepted |  * Location - Location of Work Visit request <br>  |
| **204** | No content |  * Location - Location of Work Visit request <br>  |
| **400** | Bad Request |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

