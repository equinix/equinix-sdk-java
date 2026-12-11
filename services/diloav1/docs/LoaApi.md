# LoaApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**cancelByUuid**](LoaApi.md#cancelByUuid) | **DELETE** /diloa/v1/digitalLoas/{uuid} | Delete Digital LOA document |
| [**create**](LoaApi.md#create) | **POST** /diloa/v1/digitalLoas | Create Digital LOA document |
| [**findByUuid**](LoaApi.md#findByUuid) | **GET** /diloa/v1/digitalLoas/{uuid} | Get specified Digital LOA document. |
| [**patchByUuid**](LoaApi.md#patchByUuid) | **PATCH** /diloa/v1/digitalLoas/{uuid} | Modify a Digital LOA document |
| [**performAction**](LoaApi.md#performAction) | **POST** /diloa/v1/digitalLoas/{uuid}/actions | Perform action on Digital LOA document. |
| [**search**](LoaApi.md#search) | **POST** /diloa/v1/digitalLoas/search | Retrieve Digital LOA Documents |


<a id="cancelByUuid"></a>
# **cancelByUuid**
> cancelByUuid(uuid)

Delete Digital LOA document

Invalidates a specified Digital LOA document and sets its status to CANCELLED.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaApi apiInstance = new LoaApi(defaultClient);
    String uuid = "079dc798-05e8-11ed-b939-0242ac120002"; // String | Digital LOA document identifier.
    try {
      apiInstance.cancelByUuid(uuid);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaApi#cancelByUuid");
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
| **uuid** | **String**| Digital LOA document identifier. | |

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
| **204** | LOA successfully cancelled |  -  |
| **401** | Unauthorized |  -  |
| **404** | Not found |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="create"></a>
# **create**
> LoaBasic create(createLoa)

Create Digital LOA document

Creates a Digital LOA document.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaApi apiInstance = new LoaApi(defaultClient);
    CreateLoa createLoa = new CreateLoa(); // CreateLoa | 
    try {
      LoaBasic result = apiInstance.create(createLoa);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaApi#create");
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
| **createLoa** | [**CreateLoa**](CreateLoa.md)|  | |

### Return type

[**LoaBasic**](LoaBasic.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **202** | Created Digital Loa UUID |  * Location - response header - location of a resource <br>  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="findByUuid"></a>
# **findByUuid**
> Loa findByUuid(uuid)

Get specified Digital LOA document.

Returns details of a specified Digital LOA document.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaApi apiInstance = new LoaApi(defaultClient);
    String uuid = "079dc798-05e8-11ed-b939-0242ac120002"; // String | Digital LOA document identifier.
    try {
      Loa result = apiInstance.findByUuid(uuid);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaApi#findByUuid");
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
| **uuid** | **String**| Digital LOA document identifier. | |

### Return type

[**Loa**](Loa.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **404** | Not Found |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="patchByUuid"></a>
# **patchByUuid**
> Loa patchByUuid(uuid, patchDocument)

Modify a Digital LOA document

Modifies a given Digital LOA document.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaApi apiInstance = new LoaApi(defaultClient);
    String uuid = "079dc798-05e8-11ed-b939-0242ac120002"; // String | Digital LOA document identifier.
    List<PatchDocument> patchDocument = Arrays.asList(); // List<PatchDocument> | 
    try {
      Loa result = apiInstance.patchByUuid(uuid, patchDocument);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaApi#patchByUuid");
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
| **uuid** | **String**| Digital LOA document identifier. | |
| **patchDocument** | [**List&lt;PatchDocument&gt;**](PatchDocument.md)|  | |

### Return type

[**Loa**](Loa.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Successful operation |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **404** | Not Found |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="performAction"></a>
# **performAction**
> Loa performAction(uuid, userAction)

Perform action on Digital LOA document.

Performs an action on a given Digital LOA document.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaApi apiInstance = new LoaApi(defaultClient);
    String uuid = "079dc798-05e8-11ed-b939-0242ac120002"; // String | Digital LOA document identifier.
    UserAction userAction = new UserAction(); // UserAction | 
    try {
      Loa result = apiInstance.performAction(uuid, userAction);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaApi#performAction");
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
| **uuid** | **String**| Digital LOA document identifier. | |
| **userAction** | [**UserAction**](UserAction.md)|  | |

### Return type

[**Loa**](Loa.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Action performed |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **404** | Not found |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="search"></a>
# **search**
> PageableAndSortableLoa search(loaSearch, offset, limit, sort)

Retrieve Digital LOA Documents

Returns Digital LOA documents that match the specified criteria.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.LoaApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    LoaApi apiInstance = new LoaApi(defaultClient);
    LoaSearch loaSearch = new LoaSearch(); // LoaSearch | 
    Integer offset = 0; // Integer | Index of the first item returned in the response.
    Integer limit = 20; // Integer | Maximum number of items returned per page.
    List<String> sort = Arrays.asList(); // List<String> | Search results sorting settings:   * `/` - Ascending, i.e. '/expiryDateTime'   * `-/` - Descending, i.e. '-/expiryDateTime' 
    try {
      PageableAndSortableLoa result = apiInstance.search(loaSearch, offset, limit, sort);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling LoaApi#search");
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
| **loaSearch** | [**LoaSearch**](LoaSearch.md)|  | |
| **offset** | **Integer**| Index of the first item returned in the response. | [optional] [default to 0] |
| **limit** | **Integer**| Maximum number of items returned per page. | [optional] [default to 20] |
| **sort** | [**List&lt;String&gt;**](String.md)| Search results sorting settings:   * &#x60;/&#x60; - Ascending, i.e. &#39;/expiryDateTime&#39;   * &#x60;-/&#x60; - Descending, i.e. &#39;-/expiryDateTime&#39;  | [optional] [enum: /changeLog/createdDateTime, -/changeLog/createdDateTime, /expiryDateTime, -/expiryDateTime, /products/zSide/patchPanel/location/ibx, -/products/zSide/patchPanel/location/ibx] |

### Return type

[**PageableAndSortableLoa**](PageableAndSortableLoa.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | List of Digital LOA documents related with user organization |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

