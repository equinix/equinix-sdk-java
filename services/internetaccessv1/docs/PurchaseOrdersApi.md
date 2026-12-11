# PurchaseOrdersApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getPurchaseOrder**](PurchaseOrdersApi.md#getPurchaseOrder) | **GET** /internetAccess/v1/accounts/{accountNumber}/purchaseOrders/{number} | Get specified purchase order |
| [**getPurchaseOrders**](PurchaseOrdersApi.md#getPurchaseOrders) | **GET** /internetAccess/v1/accounts/{accountNumber}/purchaseOrders | List purchase orders |


<a id="getPurchaseOrder"></a>
# **getPurchaseOrder**
> PurchaseOrder getPurchaseOrder(accountNumber, number)

Get specified purchase order

Returns single purchase order

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.PurchaseOrdersApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PurchaseOrdersApi apiInstance = new PurchaseOrdersApi(defaultClient);
    String accountNumber = "100013200"; // String | Number of account to search by
    String number = "PO-1234567"; // String | purchase order number
    try {
      PurchaseOrder result = apiInstance.getPurchaseOrder(accountNumber, number);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PurchaseOrdersApi#getPurchaseOrder");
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
| **accountNumber** | **String**| Number of account to search by | |
| **number** | **String**| purchase order number | |

### Return type

[**PurchaseOrder**](PurchaseOrder.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Purchase orders matching criteria |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

<a id="getPurchaseOrders"></a>
# **getPurchaseOrders**
> PurchaseOrdersPage getPurchaseOrders(accountNumber, locationsIbx, category, offset, limit)

List purchase orders

List purchase orders

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.PurchaseOrdersApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    PurchaseOrdersApi apiInstance = new PurchaseOrdersApi(defaultClient);
    String accountNumber = "100013200"; // String | Number of account to search by
    String locationsIbx = "WA1"; // String | IBX code
    String category = "ALL_SERVICES"; // String | product category
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      PurchaseOrdersPage result = apiInstance.getPurchaseOrders(accountNumber, locationsIbx, category, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling PurchaseOrdersApi#getPurchaseOrders");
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
| **accountNumber** | **String**| Number of account to search by | |
| **locationsIbx** | **String**| IBX code | [optional] |
| **category** | **String**| product category | [optional] [default to INTERCONNECTION] [enum: ALL_SERVICES, INTERCONNECTION, SMART_HANDS, POWER, NETWORK, SERVICES, SPACE] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**PurchaseOrdersPage**](PurchaseOrdersPage.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Purchase orders matching criteria |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

