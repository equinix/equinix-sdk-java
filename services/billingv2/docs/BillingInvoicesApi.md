# BillingInvoicesApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**retrieveBillingDetails**](BillingInvoicesApi.md#retrieveBillingDetails) | **GET** /v2/invoices/details | Retrieve billing details |
| [**retrieveBillingSummary**](BillingInvoicesApi.md#retrieveBillingSummary) | **GET** /v2/invoices | Retrieve billing summary |


<a id="retrieveBillingDetails"></a>
# **retrieveBillingDetails**
> InvoiceResponse retrieveBillingDetails(startDate, endDate, accountNumbers, transactionIds, offset, limit)

Retrieve billing details

This method retrieves detailed invoice or credit memo information based on date range, account number or transactions ID for a user with billing viewing permission.

### Example
```java
// Import classes:
import com.equinix.sdk.billingv2.ApiClient;
import com.equinix.sdk.billingv2.ApiException;
import com.equinix.sdk.billingv2.Configuration;
import com.equinix.sdk.billingv2.auth.*;
import com.equinix.sdk.billingv2.models.*;
import com.equinix.sdk.billingv2.api.BillingInvoicesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    BillingInvoicesApi apiInstance = new BillingInvoicesApi(defaultClient);
    LocalDate startDate = LocalDate.parse("2021-09-17"); // LocalDate | Start date of invoice in `YYYY-MM-DD` format
    LocalDate endDate = LocalDate.parse("2021-10-17"); // LocalDate | End date of invoice in `YYYY-MM-DD` format
    List<String> accountNumbers = Arrays.asList(); // List<String> | List of accounts to be filtered
    List<String> transactionIds = Arrays.asList(); // List<String> | List of transactions to be filtered
    Integer offset = 0; // Integer | Use offset to control the number of records to be skipped in the response.
    Integer limit = 10; // Integer | Use limit to restrict the number of records in the response.
    try {
      InvoiceResponse result = apiInstance.retrieveBillingDetails(startDate, endDate, accountNumbers, transactionIds, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling BillingInvoicesApi#retrieveBillingDetails");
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
| **startDate** | **LocalDate**| Start date of invoice in &#x60;YYYY-MM-DD&#x60; format | [optional] |
| **endDate** | **LocalDate**| End date of invoice in &#x60;YYYY-MM-DD&#x60; format | [optional] |
| **accountNumbers** | [**List&lt;String&gt;**](String.md)| List of accounts to be filtered | [optional] |
| **transactionIds** | [**List&lt;String&gt;**](String.md)| List of transactions to be filtered | [optional] |
| **offset** | **Integer**| Use offset to control the number of records to be skipped in the response. | [optional] [default to 0] |
| **limit** | **Integer**| Use limit to restrict the number of records in the response. | [optional] [default to 10] |

### Return type

[**InvoiceResponse**](InvoiceResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ok |  -  |
| **400** | Bad Request |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="retrieveBillingSummary"></a>
# **retrieveBillingSummary**
> InvoiceSummaryResponse retrieveBillingSummary(startDate, endDate, accountNumbers, transactionIds, offset, limit)

Retrieve billing summary

This method retrieves a summary invoice or credit memo information based on date range, account number or transactions ID for a user with billing viewing permission.

### Example
```java
// Import classes:
import com.equinix.sdk.billingv2.ApiClient;
import com.equinix.sdk.billingv2.ApiException;
import com.equinix.sdk.billingv2.Configuration;
import com.equinix.sdk.billingv2.auth.*;
import com.equinix.sdk.billingv2.models.*;
import com.equinix.sdk.billingv2.api.BillingInvoicesApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    BillingInvoicesApi apiInstance = new BillingInvoicesApi(defaultClient);
    LocalDate startDate = LocalDate.parse("2021-09-17"); // LocalDate | Start date of invoice in `YYYY-MM-DD` format
    LocalDate endDate = LocalDate.parse("2021-10-17"); // LocalDate | End date of invoice in `YYYY-MM-DD` format
    List<String> accountNumbers = Arrays.asList(); // List<String> | List of accounts to be filtered
    List<String> transactionIds = Arrays.asList(); // List<String> | List of transactions to be filtered
    Integer offset = 0; // Integer | Use offset to control the number of records to be skipped in the response.
    Integer limit = 10; // Integer | Use limit to restrict the number of records in the response.
    try {
      InvoiceSummaryResponse result = apiInstance.retrieveBillingSummary(startDate, endDate, accountNumbers, transactionIds, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling BillingInvoicesApi#retrieveBillingSummary");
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
| **startDate** | **LocalDate**| Start date of invoice in &#x60;YYYY-MM-DD&#x60; format | [optional] |
| **endDate** | **LocalDate**| End date of invoice in &#x60;YYYY-MM-DD&#x60; format | [optional] |
| **accountNumbers** | [**List&lt;String&gt;**](String.md)| List of accounts to be filtered | [optional] |
| **transactionIds** | [**List&lt;String&gt;**](String.md)| List of transactions to be filtered | [optional] |
| **offset** | **Integer**| Use offset to control the number of records to be skipped in the response. | [optional] [default to 0] |
| **limit** | **Integer**| Use limit to restrict the number of records in the response. | [optional] [default to 10] |

### Return type

[**InvoiceSummaryResponse**](InvoiceSummaryResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ok |  -  |
| **400** | Bad Request |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

