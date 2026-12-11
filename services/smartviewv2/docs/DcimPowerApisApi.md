# DcimPowerApisApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getCurrentPowerData**](DcimPowerApisApi.md#getCurrentPowerData) | **GET** /power/v1/current | Retrieve current power consumption data |
| [**getTrendingPowerData**](DcimPowerApisApi.md#getTrendingPowerData) | **GET** /power/v1/trending | Retrieve Trending Power Data. |
| [**postCurrentPowerData**](DcimPowerApisApi.md#postCurrentPowerData) | **POST** /power/v1/current | Retrieve current power consumption data |


<a id="getCurrentPowerData"></a>
# **getCurrentPowerData**
> PowerData getCurrentPowerData(accountNo, ibx, levelType, levelValue)

Retrieve current power consumption data

This powerData endpoint returns current power consumption info for input ibx, cage, cabinet, circuit. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.DcimPowerApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    DcimPowerApisApi apiInstance = new DcimPowerApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    String levelType = "ibx"; // String | level type allowed value [ibx|cage|cabinet|circuit]
    String levelValue = "levelValue_example"; // String | level value - ibx code, cage unique space id, cabinet unique space id, serial number for level type ibx, cage, cabinet, circuit respectively.
    try {
      PowerData result = apiInstance.getCurrentPowerData(accountNo, ibx, levelType, levelValue);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DcimPowerApisApi#getCurrentPowerData");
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
| **accountNo** | **String**| Customer Account Number | |
| **ibx** | **String**| IBX Code | |
| **levelType** | **String**| level type allowed value [ibx|cage|cabinet|circuit] | [enum: ibx, cage, cabinet, circuit] |
| **levelValue** | **String**| level value - ibx code, cage unique space id, cabinet unique space id, serial number for level type ibx, cage, cabinet, circuit respectively. | |

### Return type

[**PowerData**](PowerData.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Valid Response |  -  |
| **0** | Error response |  -  |

<a id="getTrendingPowerData"></a>
# **getTrendingPowerData**
> TrendingPowerData getTrendingPowerData(accountNo, ibx, levelType, levelValue, interval, fromDate, toDate)

Retrieve Trending Power Data.

Returns historical trending power draw kVA data for input ibx, cage, cabinet, circuit. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.DcimPowerApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    DcimPowerApisApi apiInstance = new DcimPowerApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    String levelType = "ibx"; // String | [ibx|cage|cabinet|circuit]
    String levelValue = "levelValue_example"; // String | ibx code, cage unique space id, cabinet unique space id and serial number for level type ibx, cage, cabinet and circuit respectively.
    String interval = "interval_example"; // String | [recording|1d]
    String fromDate = "fromDate_example"; // String | timestamp expected to be epoch long (milliseconds). recording data is available for up to 7 days. 1d data is available for up to 1 year.
    String toDate = "toDate_example"; // String | timestamp expected to be epoch long (milliseconds). recording data is available for up to 7 days. 1d data is available for up to 1 year.
    try {
      TrendingPowerData result = apiInstance.getTrendingPowerData(accountNo, ibx, levelType, levelValue, interval, fromDate, toDate);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DcimPowerApisApi#getTrendingPowerData");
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
| **accountNo** | **String**| Customer Account Number | |
| **ibx** | **String**| IBX Code | |
| **levelType** | **String**| [ibx|cage|cabinet|circuit] | [enum: ibx, cage, cabinet, circuit] |
| **levelValue** | **String**| ibx code, cage unique space id, cabinet unique space id and serial number for level type ibx, cage, cabinet and circuit respectively. | |
| **interval** | **String**| [recording|1d] | |
| **fromDate** | **String**| timestamp expected to be epoch long (milliseconds). recording data is available for up to 7 days. 1d data is available for up to 1 year. | |
| **toDate** | **String**| timestamp expected to be epoch long (milliseconds). recording data is available for up to 7 days. 1d data is available for up to 1 year. | |

### Return type

[**TrendingPowerData**](TrendingPowerData.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Valid Response |  -  |
| **0** | Error response |  -  |

<a id="postCurrentPowerData"></a>
# **postCurrentPowerData**
> PowerDataResponseIBX postCurrentPowerData(powerCurrentPostRequest)

Retrieve current power consumption data

This powerdata endpoint returns power consumption info for all values of input level type ibx, cage, cabinet or circuit. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.DcimPowerApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    DcimPowerApisApi apiInstance = new DcimPowerApisApi(defaultClient);
    PowerCurrentPostRequest powerCurrentPostRequest = new PowerCurrentPostRequest(); // PowerCurrentPostRequest | request payload
    try {
      PowerDataResponseIBX result = apiInstance.postCurrentPowerData(powerCurrentPostRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DcimPowerApisApi#postCurrentPowerData");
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
| **powerCurrentPostRequest** | [**PowerCurrentPostRequest**](PowerCurrentPostRequest.md)| request payload | |

### Return type

[**PowerDataResponseIBX**](PowerDataResponseIBX.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Valid Response |  -  |
| **0** | Error response |  -  |

