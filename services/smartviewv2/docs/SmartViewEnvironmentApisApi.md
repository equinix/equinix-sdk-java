# SmartViewEnvironmentApisApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getCurrentEnvironmentData**](SmartViewEnvironmentApisApi.md#getCurrentEnvironmentData) | **GET** /environment/v1/current | Retrieve current environmental data |
| [**getSensorReadings**](SmartViewEnvironmentApisApi.md#getSensorReadings) | **GET** /smartview/v2/environmental/ibxs/{ibx}/sensors/readings | Retrieve IBX sensors current readings |
| [**getSingleSensorReadings**](SmartViewEnvironmentApisApi.md#getSingleSensorReadings) | **GET** /smartview/v2/environmental/ibxs/{ibx}/sensors/{sensorId}/readings | Retrieve Single sensor current value(s) |
| [**getTrendingEnvironmentData**](SmartViewEnvironmentApisApi.md#getTrendingEnvironmentData) | **GET** /environment/v1/trending | Retrieve trending environmental data |
| [**listCurrentEnvironmentData**](SmartViewEnvironmentApisApi.md#listCurrentEnvironmentData) | **GET** /environment/v1/listCurrent | Retrieve a list of environmental data |


<a id="getCurrentEnvironmentData"></a>
# **getCurrentEnvironmentData**
> EnvironmentData getCurrentEnvironmentData(accountNo, ibx, levelType, levelValue)

Retrieve current environmental data

The API returns environment information on temperature and humidity from inputs (ibx, zone)

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewEnvironmentApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewEnvironmentApisApi apiInstance = new SmartViewEnvironmentApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    String levelType = "IBX"; // String | Level Type
    String levelValue = "CH2:1:06:ColoArea:1"; // String | Identifies the location to query, depending on levelType. For IBX, the IBX code, for example CH2. For ZONE, the zone unique space ID, a colon-separated string in the format `<ibxCode>:<phase>:<floor>:<room>:<zone>`, for example CH2:1:06:ColoArea:1. The zone segment is optional; when there is no zone it is left empty and the trailing colon is kept, for example AM3:1:R1:RoofTop:.
    try {
      EnvironmentData result = apiInstance.getCurrentEnvironmentData(accountNo, ibx, levelType, levelValue);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewEnvironmentApisApi#getCurrentEnvironmentData");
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
| **levelType** | **String**| Level Type | [enum: IBX, ZONE] |
| **levelValue** | **String**| Identifies the location to query, depending on levelType. For IBX, the IBX code, for example CH2. For ZONE, the zone unique space ID, a colon-separated string in the format &#x60;&lt;ibxCode&gt;:&lt;phase&gt;:&lt;floor&gt;:&lt;room&gt;:&lt;zone&gt;&#x60;, for example CH2:1:06:ColoArea:1. The zone segment is optional; when there is no zone it is left empty and the trailing colon is kept, for example AM3:1:R1:RoofTop:. | |

### Return type

[**EnvironmentData**](EnvironmentData.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Environment Details |  -  |
| **0** | Unexpected error |  -  |

<a id="getSensorReadings"></a>
# **getSensorReadings**
> SensorReadingsResponse getSensorReadings(ibx, type, zone, offset, limit)

Retrieve IBX sensors current readings

Returns current environmental (temperature and humidity) sensor readings for the given IBX code in a paginated way.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewEnvironmentApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewEnvironmentApisApi apiInstance = new SmartViewEnvironmentApisApi(defaultClient);
    String ibx = "CH2"; // String | IBX where the sensor is located.
    String type = "HUMIDITY"; // String | Type of sensor data to display, e.g. specifying 'HUMIDITY' means only sensor readings with HUMIDITY value will be included
    String zone = "CH2:1:06:ColoArea:1"; // String | Zone name. Adding this parameter limits the query to sensors in the specified zone
    Integer offset = 0; // Integer | Results offset you want to retrieve (0..N)
    Integer limit = 20; // Integer | Number of records to retrieve per request.
    try {
      SensorReadingsResponse result = apiInstance.getSensorReadings(ibx, type, zone, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewEnvironmentApisApi#getSensorReadings");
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
| **ibx** | **String**| IBX where the sensor is located. | |
| **type** | **String**| Type of sensor data to display, e.g. specifying &#39;HUMIDITY&#39; means only sensor readings with HUMIDITY value will be included | [optional] |
| **zone** | **String**| Zone name. Adding this parameter limits the query to sensors in the specified zone | [optional] |
| **offset** | **Integer**| Results offset you want to retrieve (0..N) | [optional] [default to 0] |
| **limit** | **Integer**| Number of records to retrieve per request. | [optional] [default to 20] |

### Return type

[**SensorReadingsResponse**](SensorReadingsResponse.md)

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

<a id="getSingleSensorReadings"></a>
# **getSingleSensorReadings**
> SensorReading getSingleSensorReadings(ibx, sensorId)

Retrieve Single sensor current value(s)

Returns current environmental sensor readings such as temperature and humidity for the given sensor ID and IBX code.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewEnvironmentApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewEnvironmentApisApi apiInstance = new SmartViewEnvironmentApisApi(defaultClient);
    String ibx = "SV2"; // String | IBX where the sensor is located.
    String sensorId = "CH2.Environmental.MbusColo3Mod5.MOD35.C3TS03"; // String | Id of sensor to read.
    try {
      SensorReading result = apiInstance.getSingleSensorReadings(ibx, sensorId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewEnvironmentApisApi#getSingleSensorReadings");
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
| **ibx** | **String**| IBX where the sensor is located. | |
| **sensorId** | **String**| Id of sensor to read. | |

### Return type

[**SensorReading**](SensorReading.md)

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

<a id="getTrendingEnvironmentData"></a>
# **getTrendingEnvironmentData**
> TrendingEnvironmentData getTrendingEnvironmentData(accountNo, ibx, dataPoint, levelType, levelValue, interval, fromDate, toDate)

Retrieve trending environmental data

The API returns trending environment information (temperature and humidity) for input ibx, zone.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewEnvironmentApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewEnvironmentApisApi apiInstance = new SmartViewEnvironmentApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    String dataPoint = "temperature"; // String | Data point
    String levelType = "IBX"; // String | Level Type
    String levelValue = "CH2:1:06:ColoArea:1"; // String | Identifies the location to query, depending on levelType. For IBX, the IBX code, for example CH2. For ZONE, the zone unique space ID, a colon-separated string in the format `<ibxCode>:<phase>:<floor>:<room>:<zone>`, for example CH2:1:06:ColoArea:1. The zone segment is optional; when there is no zone it is left empty and the trailing colon is kept, for example AM3:1:R1:RoofTop:.
    String interval = "reading"; // String | Interval
    OffsetDateTime fromDate = OffsetDateTime.now(); // OffsetDateTime | Date in long
    OffsetDateTime toDate = OffsetDateTime.now(); // OffsetDateTime | Date in long
    try {
      TrendingEnvironmentData result = apiInstance.getTrendingEnvironmentData(accountNo, ibx, dataPoint, levelType, levelValue, interval, fromDate, toDate);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewEnvironmentApisApi#getTrendingEnvironmentData");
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
| **dataPoint** | **String**| Data point | [enum: temperature, humidity] |
| **levelType** | **String**| Level Type | [enum: IBX, ZONE] |
| **levelValue** | **String**| Identifies the location to query, depending on levelType. For IBX, the IBX code, for example CH2. For ZONE, the zone unique space ID, a colon-separated string in the format &#x60;&lt;ibxCode&gt;:&lt;phase&gt;:&lt;floor&gt;:&lt;room&gt;:&lt;zone&gt;&#x60;, for example CH2:1:06:ColoArea:1. The zone segment is optional; when there is no zone it is left empty and the trailing colon is kept, for example AM3:1:R1:RoofTop:. | |
| **interval** | **String**| Interval | [enum: reading, 1h, 1d] |
| **fromDate** | **OffsetDateTime**| Date in long | |
| **toDate** | **OffsetDateTime**| Date in long | |

### Return type

[**TrendingEnvironmentData**](TrendingEnvironmentData.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Trending Environment Data Response |  -  |
| **0** | Unexpected error |  -  |

<a id="listCurrentEnvironmentData"></a>
# **listCurrentEnvironmentData**
> EnvironmentDataResponse listCurrentEnvironmentData(accountNo, ibx, levelType)

Retrieve a list of environmental data

The API returns environment info (humidity and temperature) for all the values for input level type IBX, ZONE.

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewEnvironmentApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewEnvironmentApisApi apiInstance = new SmartViewEnvironmentApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    String levelType = "IBX"; // String | Level Type
    try {
      EnvironmentDataResponse result = apiInstance.listCurrentEnvironmentData(accountNo, ibx, levelType);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewEnvironmentApisApi#listCurrentEnvironmentData");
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
| **levelType** | **String**| Level Type | [enum: IBX, ZONE] |

### Return type

[**EnvironmentDataResponse**](EnvironmentDataResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Environment Details |  -  |
| **0** | Unexpected error |  -  |

