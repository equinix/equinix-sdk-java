# DcimSystemAlertApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getAlerts**](DcimSystemAlertApi.md#getAlerts) | **POST** /smartview/v2/systemAlerts/search | System alerts search |
| [**postAlerts**](DcimSystemAlertApi.md#postAlerts) | **GET** /smartview/v2/systemAlerts/search | System alerts search |


<a id="getAlerts"></a>
# **getAlerts**
> PaginatedResponseAlertReadModel getAlerts(searchRequest)

System alerts search

This endpoint returns all system alerts in a paginated way allows narrowing returned results by submitting additional search filters.  Allowed search filters: &lt;table&gt;   &lt;tr&gt;     &lt;th&gt;Property&lt;/th&gt;     &lt;th&gt;Operator&lt;/th&gt;     &lt;th&gt;Description&lt;/th&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/status&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Alert status, INACTIVE or ACTIVE&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/assetTagUid&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Asset tag point unique id, example: PA8A.CB-CRITICAL-DB2:tripped&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/assetTagDisplayName&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Active tag reading display value, example: ALARM&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/configuration/thresholdType&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Example: DIGITAL&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/configuration/conditionName&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Name given to the alarm condition. Example: ALARM&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/asset/ibx&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Name of the IBX for which data is being requested, example: PA8A&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/asset/assetUid&lt;/td&gt;     &lt;td&gt;&#x3D;, IN, LIKE&lt;/td&gt;     &lt;td&gt;Asset unique ID, example: PA8A.CB-CRITICAL-DB2:tripped#DIGITAL:ALARM&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/activeProcessing/edgeCollectedOn&lt;/td&gt;     &lt;td&gt;&#x3D;, &gt;&#x3D;, &lt;&#x3D;&lt;/td&gt;     &lt;td&gt;When tag reading was collected on source, example: 2022-09-23T13:40:53.449276Z&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/asset/assetUnderMaintenance&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Asset was under maintenance during alert processing, example: false&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/asset/assetType&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;Indicates the template name for the asset, example: Circuit Breaker with Metering&lt;/td&gt;   &lt;/tr&gt;   &lt;tr&gt;     &lt;td&gt;/asset/assetClassification&lt;/td&gt;     &lt;td&gt;&#x3D;, IN&lt;/td&gt;     &lt;td&gt;The class of assets this asset belongs to. Asset classification is electrical or mechanical, example: Electrical&lt;/td&gt;   &lt;/tr&gt; &lt;/table&gt;  Allowed search request sort options: - /status - /assetTagUid - /assetTagDisplayName - /configuration/thresholdType - /configuration/conditionName - /asset/ibx - /asset/assetUid - /activeProcessing/edgeCollectedOn - /asset/assetUnderMaintenance - /asset/assetType - /asset/assetClassification 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.DcimSystemAlertApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    DcimSystemAlertApi apiInstance = new DcimSystemAlertApi(defaultClient);
    SearchRequest searchRequest = new SearchRequest(); // SearchRequest | 
    try {
      PaginatedResponseAlertReadModel result = apiInstance.getAlerts(searchRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DcimSystemAlertApi#getAlerts");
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
| **searchRequest** | [**SearchRequest**](SearchRequest.md)|  | |

### Return type

[**PaginatedResponseAlertReadModel**](PaginatedResponseAlertReadModel.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad request |  -  |
| **403** | Forbidden |  -  |
| **422** | Unprocessable entity |  -  |
| **500** | Internal server error |  -  |

<a id="postAlerts"></a>
# **postAlerts**
> PaginatedResponseAlertReadModel postAlerts(limit, offset, status, assetClassification, edgeCollectedOn)

System alerts search

This endpoint returns all system alerts in a paginated way allows narrowing returned results by submitting additional search filters.  Allowed search filters. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.DcimSystemAlertApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    DcimSystemAlertApi apiInstance = new DcimSystemAlertApi(defaultClient);
    Integer limit = 100; // Integer | Number of records to retrieve per request.
    Integer offset = 0; // Integer | Record Number you want start to retrieve from (0..N)
    String status = "ACTIVE"; // String | Alert status - ACTIVE or INACTIVE
    String assetClassification = "Mechanical"; // String | The class of assets this asset belongs to - Mechanical/Electrical/Environmental
    String edgeCollectedOn = "2023-11-30T05:08:39.345Z"; // String | Returns the alarms after the passed time
    try {
      PaginatedResponseAlertReadModel result = apiInstance.postAlerts(limit, offset, status, assetClassification, edgeCollectedOn);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling DcimSystemAlertApi#postAlerts");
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
| **limit** | **Integer**| Number of records to retrieve per request. | |
| **offset** | **Integer**| Record Number you want start to retrieve from (0..N) | |
| **status** | **String**| Alert status - ACTIVE or INACTIVE | [optional] |
| **assetClassification** | **String**| The class of assets this asset belongs to - Mechanical/Electrical/Environmental | [optional] |
| **edgeCollectedOn** | **String**| Returns the alarms after the passed time | [optional] |

### Return type

[**PaginatedResponseAlertReadModel**](PaginatedResponseAlertReadModel.md)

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
| **422** | Unprocessable entity |  -  |
| **500** | Internal server error |  -  |

