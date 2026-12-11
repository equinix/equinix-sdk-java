# BillingAccountApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getBillingAccountByAccountId**](BillingAccountApi.md#getBillingAccountByAccountId) | **GET** /billing/v2/billingAccounts/{accountId} | Get Billing account detail by account id |
| [**getBillingAccountByAccountNumber**](BillingAccountApi.md#getBillingAccountByAccountNumber) | **GET** /billing/v2/billingAccounts/accountNumber/{accountNumber} | Get billing account detail by account number |
| [**searchBillingAccount**](BillingAccountApi.md#searchBillingAccount) | **POST** /billing/v2/billingAccounts/search | Get customer&#39;s billing accounts |


<a id="getBillingAccountByAccountId"></a>
# **getBillingAccountByAccountId**
> BillingAccount getBillingAccountByAccountId(accountId)

Get Billing account detail by account id

Get billing account detail by account id

### Example
```java
// Import classes:
import com.equinix.sdk.basv2.ApiClient;
import com.equinix.sdk.basv2.ApiException;
import com.equinix.sdk.basv2.Configuration;
import com.equinix.sdk.basv2.auth.*;
import com.equinix.sdk.basv2.models.*;
import com.equinix.sdk.basv2.api.BillingAccountApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    BillingAccountApi apiInstance = new BillingAccountApi(defaultClient);
    String accountId = "C-12345"; // String | Billing Account Id
    try {
      BillingAccount result = apiInstance.getBillingAccountByAccountId(accountId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling BillingAccountApi#getBillingAccountByAccountId");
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
| **accountId** | **String**| Billing Account Id | |

### Return type

[**BillingAccount**](BillingAccount.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: */*, application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Billing account detail |  -  |
| **401** | Unauthorized access |  -  |
| **403** | Forbidden access |  -  |
| **404** | Account not found |  -  |
| **500** | Internal Server Error |  -  |

<a id="getBillingAccountByAccountNumber"></a>
# **getBillingAccountByAccountNumber**
> BillingAccount getBillingAccountByAccountNumber(accountNumber)

Get billing account detail by account number

Get billing account detail by account number

### Example
```java
// Import classes:
import com.equinix.sdk.basv2.ApiClient;
import com.equinix.sdk.basv2.ApiException;
import com.equinix.sdk.basv2.Configuration;
import com.equinix.sdk.basv2.auth.*;
import com.equinix.sdk.basv2.models.*;
import com.equinix.sdk.basv2.api.BillingAccountApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    BillingAccountApi apiInstance = new BillingAccountApi(defaultClient);
    String accountNumber = "12345"; // String | Billing account number
    try {
      BillingAccount result = apiInstance.getBillingAccountByAccountNumber(accountNumber);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling BillingAccountApi#getBillingAccountByAccountNumber");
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
| **accountNumber** | **String**| Billing account number | |

### Return type

[**BillingAccount**](BillingAccount.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Billing account detail |  -  |
| **401** | Unauthorized access |  -  |
| **403** | Forbidden access |  -  |
| **404** | Account not found |  -  |
| **500** | Internal Server Error |  -  |

<a id="searchBillingAccount"></a>
# **searchBillingAccount**
> SearchResponse searchBillingAccount(searchRequest)

Get customer&#39;s billing accounts

Get customer&#39;s billing accounts

### Example
```java
// Import classes:
import com.equinix.sdk.basv2.ApiClient;
import com.equinix.sdk.basv2.ApiException;
import com.equinix.sdk.basv2.Configuration;
import com.equinix.sdk.basv2.auth.*;
import com.equinix.sdk.basv2.models.*;
import com.equinix.sdk.basv2.api.BillingAccountApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    BillingAccountApi apiInstance = new BillingAccountApi(defaultClient);
    SearchRequest searchRequest = new SearchRequest(); // SearchRequest | 
    try {
      SearchResponse result = apiInstance.searchBillingAccount(searchRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling BillingAccountApi#searchBillingAccount");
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
| **searchRequest** | [**SearchRequest**](SearchRequest.md)|  | [optional] |

### Return type

[**SearchResponse**](SearchResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Search result of billing account |  -  |
| **401** | Unauthorized access |  -  |
| **500** | Internal Server Error |  -  |

