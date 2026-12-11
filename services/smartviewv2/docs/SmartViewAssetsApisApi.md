# SmartViewAssetsApisApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getAffectedAsset**](SmartViewAssetsApisApi.md#getAffectedAsset) | **GET** /smartview/v1/asset/tagpoint/affected-assets | Retrieve affected customers assets hierarchy |
| [**getAsset**](SmartViewAssetsApisApi.md#getAsset) | **GET** /smartview/v1/asset/list | Retrieve assets list information |
| [**getAssetDetails**](SmartViewAssetsApisApi.md#getAssetDetails) | **GET** /smartview/v1/asset/details | Retrieve details for an asset |
| [**getCurrentTagPoint**](SmartViewAssetsApisApi.md#getCurrentTagPoint) | **GET** /smartview/v1/asset/tagpoint/current | Retrieve latest tag point data |
| [**postAssetDetails**](SmartViewAssetsApisApi.md#postAssetDetails) | **POST** /smartview/v1/asset/details | Retrieve asset details |
| [**postCurrentTagPoint**](SmartViewAssetsApisApi.md#postCurrentTagPoint) | **POST** /smartview/v1/asset/tagpoint/current | Retrieve current tag points data |
| [**searchAsset**](SmartViewAssetsApisApi.md#searchAsset) | **GET** /smartview/v1/asset/search | Search for Assets matching the identifiers |


<a id="getAffectedAsset"></a>
# **getAffectedAsset**
> HierarchyNodeForAssetAPI getAffectedAsset(accountNo, ibx, assetId, classification)

Retrieve affected customers assets hierarchy

This endpoint returns information regarding the affected assets of customers for a given asset identifier 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewAssetsApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewAssetsApisApi apiInstance = new SmartViewAssetsApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | customer account number
    String ibx = "ibx_example"; // String | ibx code
    String assetId = "assetId_example"; // String | asset id
    String classification = "Electrical"; // String | asset classification(Electrical, Mechanical)
    try {
      HierarchyNodeForAssetAPI result = apiInstance.getAffectedAsset(accountNo, ibx, assetId, classification);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewAssetsApisApi#getAffectedAsset");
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
| **accountNo** | **String**| customer account number | |
| **ibx** | **String**| ibx code | |
| **assetId** | **String**| asset id | |
| **classification** | **String**| asset classification(Electrical, Mechanical) | [enum: Electrical, Mechanical] |

### Return type

[**HierarchyNodeForAssetAPI**](HierarchyNodeForAssetAPI.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Affect Customer Circuits ( Cage &gt; Cabinet &gt; Circuit hierarchy ) |  -  |
| **0** | Unexpected error |  -  |

<a id="getAsset"></a>
# **getAsset**
> AssetsList getAsset(accountNo, ibx, classification, cages)

Retrieve assets list information

This endpoint returns information about asset in a hierarchical structure (category / template / asset) based on the input account number, IBX code, cage and asset classification (Electrical, Mechanical). 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewAssetsApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewAssetsApisApi apiInstance = new SmartViewAssetsApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | customer account number
    String ibx = "ibx_example"; // String | ibx code
    String classification = "Electrical"; // String | asset classification (Electrical, Mechanical)
    List<String> cages = Arrays.asList(); // List<String> | cage unique space id to be used to filter the assets list assumed to be all cage unique space id if no value is sent.
    try {
      AssetsList result = apiInstance.getAsset(accountNo, ibx, classification, cages);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewAssetsApisApi#getAsset");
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
| **accountNo** | **String**| customer account number | |
| **ibx** | **String**| ibx code | |
| **classification** | **String**| asset classification (Electrical, Mechanical) | [enum: Electrical, Mechanical] |
| **cages** | [**List&lt;String&gt;**](String.md)| cage unique space id to be used to filter the assets list assumed to be all cage unique space id if no value is sent. | [optional] |

### Return type

[**AssetsList**](AssetsList.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Asset Details |  -  |
| **0** | Unexpected error |  -  |

<a id="getAssetDetails"></a>
# **getAssetDetails**
> AssetDetailsGetResponse getAssetDetails(accountNo, ibx, classification, assetId)

Retrieve details for an asset

This endpoint returns information about asset details including tag points lists for a given asset identifier. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewAssetsApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewAssetsApisApi apiInstance = new SmartViewAssetsApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | customer account number
    String ibx = "ibx_example"; // String | ibx code
    String classification = "classification_example"; // String | asset classification (Electrical, Mechanical)
    String assetId = "assetId_example"; // String | asset id
    try {
      AssetDetailsGetResponse result = apiInstance.getAssetDetails(accountNo, ibx, classification, assetId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewAssetsApisApi#getAssetDetails");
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
| **accountNo** | **String**| customer account number | |
| **ibx** | **String**| ibx code | |
| **classification** | **String**| asset classification (Electrical, Mechanical) | |
| **assetId** | **String**| asset id | |

### Return type

[**AssetDetailsGetResponse**](AssetDetailsGetResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Asset Details |  -  |
| **0** | Unexpected error |  -  |

<a id="getCurrentTagPoint"></a>
# **getCurrentTagPoint**
> TagPointData getCurrentTagPoint(accountNo, ibx, tagid)

Retrieve latest tag point data

This endpoint fetches and provides the most recent tag point information for a given tag identifier. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewAssetsApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewAssetsApisApi apiInstance = new SmartViewAssetsApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | customer account number
    String ibx = "ibx_example"; // String | ibx code
    String tagid = "tagid_example"; // String | tag id is the unique identifier for the tag point
    try {
      TagPointData result = apiInstance.getCurrentTagPoint(accountNo, ibx, tagid);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewAssetsApisApi#getCurrentTagPoint");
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
| **accountNo** | **String**| customer account number | |
| **ibx** | **String**| ibx code | |
| **tagid** | **String**| tag id is the unique identifier for the tag point | |

### Return type

[**TagPointData**](TagPointData.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | the current tag point data |  -  |
| **0** | Unexpected error |  -  |

<a id="postAssetDetails"></a>
# **postAssetDetails**
> AssetDetailsResponse postAssetDetails(assetDetailsRequest)

Retrieve asset details

This endpoint returns information about assets details including the assets tag points list for the given multiple asset identifiers. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewAssetsApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewAssetsApisApi apiInstance = new SmartViewAssetsApisApi(defaultClient);
    AssetDetailsRequest assetDetailsRequest = new AssetDetailsRequest(); // AssetDetailsRequest | request schema
    try {
      AssetDetailsResponse result = apiInstance.postAssetDetails(assetDetailsRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewAssetsApisApi#postAssetDetails");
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
| **assetDetailsRequest** | [**AssetDetailsRequest**](AssetDetailsRequest.md)| request schema | |

### Return type

[**AssetDetailsResponse**](AssetDetailsResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Asset Details response object |  -  |
| **0** | Unexpected error |  -  |

<a id="postCurrentTagPoint"></a>
# **postCurrentTagPoint**
> TagPointData postCurrentTagPoint(currentTagPointRequest)

Retrieve current tag points data

This endpoint fetches the latest read values for given tag points using given tag identifiers. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewAssetsApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewAssetsApisApi apiInstance = new SmartViewAssetsApisApi(defaultClient);
    CurrentTagPointRequest currentTagPointRequest = new CurrentTagPointRequest(); // CurrentTagPointRequest | request schema
    try {
      TagPointData result = apiInstance.postCurrentTagPoint(currentTagPointRequest);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewAssetsApisApi#postCurrentTagPoint");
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
| **currentTagPointRequest** | [**CurrentTagPointRequest**](CurrentTagPointRequest.md)| request schema | |

### Return type

[**TagPointData**](TagPointData.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | data for tag points based on input payload |  -  |
| **0** | Unexpected error |  -  |

<a id="searchAsset"></a>
# **searchAsset**
> Assets searchAsset(accountNo, ibx, searchString)

Search for Assets matching the identifiers

This endpoint is used to search for assets using wild card search patterns matching the asset identifier. 

### Example
```java
// Import classes:
import com.equinix.sdk.smartviewv2.ApiClient;
import com.equinix.sdk.smartviewv2.ApiException;
import com.equinix.sdk.smartviewv2.Configuration;
import com.equinix.sdk.smartviewv2.auth.*;
import com.equinix.sdk.smartviewv2.models.*;
import com.equinix.sdk.smartviewv2.api.SmartViewAssetsApisApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartViewAssetsApisApi apiInstance = new SmartViewAssetsApisApi(defaultClient);
    String accountNo = "accountNo_example"; // String | Customer Account Number
    String ibx = "ibx_example"; // String | IBX Code
    String searchString = "searchString_example"; // String | Search String
    try {
      Assets result = apiInstance.searchAsset(accountNo, ibx, searchString);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartViewAssetsApisApi#searchAsset");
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
| **searchString** | **String**| Search String | |

### Return type

[**Assets**](Assets.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Asset Details |  -  |
| **0** | Unexpected error |  -  |

