# CaseApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**cancelCaseById**](CaseApi.md#cancelCaseById) | **POST** /support/v2/tickets/{id}/cancel | Cancel Case |
| [**downloadAttachment**](CaseApi.md#downloadAttachment) | **GET** /support/v2/tickets/attachment/download/{caseId}/{attachmentId} | Download an attachment by case ID and attachment ID |
| [**getCaseDetailsById**](CaseApi.md#getCaseDetailsById) | **GET** /support/v2/tickets/{id} | Get Case Details |
| [**getEmailDetailsByCaseNumber**](CaseApi.md#getEmailDetailsByCaseNumber) | **GET** /support/v1/tickets/emailDetails/{emailId}/caseNumber/{caseNumber} | Get email details by email ID and case number |
| [**getTicketCodeRequestSchema**](CaseApi.md#getTicketCodeRequestSchema) | **GET** /support/v2/tickets/codes/{code}/schema | Get Request Schema And Example By Ticket Code |
| [**listTicketCodes**](CaseApi.md#listTicketCodes) | **GET** /support/v2/tickets/codes | Get Ticket Codes |
| [**modifyCaseById**](CaseApi.md#modifyCaseById) | **POST** /support/v2/tickets/{id}/notes | Modify Case |
| [**modifyTicketDetailsByCaseNumber**](CaseApi.md#modifyTicketDetailsByCaseNumber) | **POST** /support/v1/tickets/{caseNumber}/notes | Modify a case by case number |
| [**submitCase**](CaseApi.md#submitCase) | **POST** /support/v2/tickets | Create case |


<a id="cancelCaseById"></a>
# **cancelCaseById**
> CancelCaseResponse cancelCaseById(id, cancelCase)

Cancel Case

Cancels an existing case using its case or order number. A cancellation reason must be provided to explain why the case is being cancelled. 

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    String id = "11150929"; // String | Case or Order Number.
    CancelCase cancelCase = new CancelCase(); // CancelCase | 
    try {
      CancelCaseResponse result = apiInstance.cancelCaseById(id, cancelCase);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#cancelCaseById");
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
| **id** | **String**| Case or Order Number. | |
| **cancelCase** | [**CancelCase**](CancelCase.md)|  | [optional] |

### Return type

[**CancelCaseResponse**](CancelCaseResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **409** | Conflict |  -  |
| **500** | Internal Server Error |  -  |

<a id="downloadAttachment"></a>
# **downloadAttachment**
> File downloadAttachment(caseId, attachmentId)

Download an attachment by case ID and attachment ID

This endpoint is deprecated. Please use the [Download Attachment](/api-catalog/attachmentsv1/#tag/Attachments/operation/getAttachedFile) endpoint to download attachments.

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    String caseId = "caseId_example"; // String | Case Number.
    String attachmentId = "c77c5f58-a7ea-4e88-9fc4-1a2900027425"; // String | Attachment ID.
    try {
      File result = apiInstance.downloadAttachment(caseId, attachmentId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#downloadAttachment");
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
| **caseId** | **String**| Case Number. | |
| **attachmentId** | **String**| Attachment ID. | |

### Return type

[**File**](File.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/octet-stream, Content-Disposition, application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  * Deprecation -  <br>  |
| **400** | Bad Request |  * Deprecation -  <br>  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  * Deprecation -  <br>  |
| **404** | Not Found |  * Deprecation -  <br>  |
| **409** | Conflict |  * Deprecation -  <br>  |
| **500** | Internal Server Error |  * Deprecation -  <br>  |

<a id="getCaseDetailsById"></a>
# **getCaseDetailsById**
> SingleCaseResponseV2 getCaseDetailsById(id)

Get Case Details

Retrieves detailed information for a case using its case or order number. The response includes the current status, contacts, notes, attachments, related products and other case-specific details. 

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    String id = "11150929"; // String | Case or Order Number.
    try {
      SingleCaseResponseV2 result = apiInstance.getCaseDetailsById(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#getCaseDetailsById");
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
| **id** | **String**| Case or Order Number. | |

### Return type

[**SingleCaseResponseV2**](SingleCaseResponseV2.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **409** | Conflict |  -  |
| **500** | Internal Server Error |  -  |

<a id="getEmailDetailsByCaseNumber"></a>
# **getEmailDetailsByCaseNumber**
> EmailDetailsResponse getEmailDetailsByCaseNumber(caseNumber, emailId)

Get email details by email ID and case number

This endpoint is deprecated. This method retrieves email details by email ID and case number.

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    String caseNumber = "caseNumber_example"; // String | Case Number.
    String emailId = "emailId_example"; // String | Email ID.
    try {
      EmailDetailsResponse result = apiInstance.getEmailDetailsByCaseNumber(caseNumber, emailId);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#getEmailDetailsByCaseNumber");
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
| **caseNumber** | **String**| Case Number. | |
| **emailId** | **String**| Email ID. | |

### Return type

[**EmailDetailsResponse**](EmailDetailsResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  * Deprecation -  <br>  |
| **400** | Bad Request |  * Deprecation -  <br>  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  * Deprecation -  <br>  |
| **404** | Not Found |  * Deprecation -  <br>  |
| **409** | Conflict |  * Deprecation -  <br>  |
| **500** | Internal Server Error |  * Deprecation -  <br>  |

<a id="getTicketCodeRequestSchema"></a>
# **getTicketCodeRequestSchema**
> RequestSchemaResponse getTicketCodeRequestSchema(code)

Get Request Schema And Example By Ticket Code

Retrieves the request payload schema and a sample request for the specified ticket code. The response defines the fields, required values, data types, and validation constraints applicable to creating a case with the selected ticket code.  The available fields, required fields, validation rules, and example values may vary depending on the ticket code. The sample request is illustrative and intended as a reference; it may differ for other ticket codes. 

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    String code = "0000-0000"; // String | The ticket code to retrieve the request payload schema and sample request payload. See GET /support/v2/tickets/codes for the list of available ticket codes.
    try {
      RequestSchemaResponse result = apiInstance.getTicketCodeRequestSchema(code);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#getTicketCodeRequestSchema");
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
| **code** | **String**| The ticket code to retrieve the request payload schema and sample request payload. See GET /support/v2/tickets/codes for the list of available ticket codes. | |

### Return type

[**RequestSchemaResponse**](RequestSchemaResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

<a id="listTicketCodes"></a>
# **listTicketCodes**
> TicketCodeList listTicketCodes(limit, offset, categories)

Get Ticket Codes

Retrieves the ticket codes available to the authenticated user, including their classification, description, lifecycle status, and deprecation information. Use the &#x60;categories&#x60; parameter to optionally filter codes by product category.  The response is paginated. Use the &#x60;limit&#x60; and &#x60;offset&#x60; query parameters to page through the results, or follow the &#x60;next&#x60; and &#x60;previous&#x60; links returned in the &#x60;pagination&#x60; object. 

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    Integer limit = 10; // Integer | Maximum number of ticket codes to return per page.
    Integer offset = 0; // Integer | Zero-based index of the first ticket code to return.
    List<String> categories = Arrays.asList(); // List<String> | Filter results to the specified product categories. Accepts a comma-separated list (e.g. `?categories=FABRIC,NETWORK_EDGE`). Omit to return all categories permitted for the caller. 
    try {
      TicketCodeList result = apiInstance.listTicketCodes(limit, offset, categories);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#listTicketCodes");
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
| **limit** | **Integer**| Maximum number of ticket codes to return per page. | [optional] |
| **offset** | **Integer**| Zero-based index of the first ticket code to return. | [optional] |
| **categories** | [**List&lt;String&gt;**](String.md)| Filter results to the specified product categories. Accepts a comma-separated list (e.g. &#x60;?categories&#x3D;FABRIC,NETWORK_EDGE&#x60;). Omit to return all categories permitted for the caller.  | [optional] [enum: IBX_DATA_CENTERS, CROSS_CONNECT, METRO_CONNECT, SMART_VIEW, EQUINIX_CONNECT, FABRIC, EQUINIX_INTERNET_ACCESS, INTERNET_EXCHANGE, NETWORK_EDGE, NETWORK_PRODUCT_ACQUIRED, PRECISION_TIME, TECHNICAL_ENABLEMENT, ACCOUNT_SUPPORT, API_SUPPORT, BILLING_SUPPORT, CUSTOMER_QUESTIONNAIRE_SUPPORT, ORDER_SUPPORT, PORTAL_SUPPORT, SERVICE_ACTIVATION, OTHERS] |

### Return type

[**TicketCodeList**](TicketCodeList.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="modifyCaseById"></a>
# **modifyCaseById**
> ModifyTicketResponse modifyCaseById(id, modifyCase)

Modify Case

Adds a note and optional attachments to an existing case. To include attachments, first upload each file with the [Attachments File](/api-catalog/attachmentsv1/#tag/Attachments/operation/createAttachment) endpoint, then reference the returned values in the &#x60;attachments&#x60; array: &#x60;attachmentId&#x60; maps to &#x60;id&#x60; and &#x60;attachmentName&#x60; maps to &#x60;name&#x60;. Do not set the &#x60;purpose&#x60; query parameter on the upload request; it is not used for support cases. Use this operation to provide additional information, updates, or supporting details related to the case. 

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    String id = "11150929"; // String | Case or Order Number.
    ModifyCase modifyCase = new ModifyCase(); // ModifyCase | 
    try {
      ModifyTicketResponse result = apiInstance.modifyCaseById(id, modifyCase);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#modifyCaseById");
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
| **id** | **String**| Case or Order Number. | |
| **modifyCase** | [**ModifyCase**](ModifyCase.md)|  | [optional] |

### Return type

[**ModifyTicketResponse**](ModifyTicketResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **404** | Not Found |  -  |
| **409** | Conflict |  -  |
| **500** | Internal Server Error |  -  |

<a id="modifyTicketDetailsByCaseNumber"></a>
# **modifyTicketDetailsByCaseNumber**
> ModifyCaseResponse modifyTicketDetailsByCaseNumber(caseNumber, modifyCase)

Modify a case by case number

This endpoint is deprecated. To add or update details for a case, please use the [Modify Case](#tag/Case/operation/modifyCaseById) endpoint to add or update details to a case.

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    String caseNumber = "caseNumber_example"; // String | Case number.
    ModifyCase modifyCase = new ModifyCase(); // ModifyCase | 
    try {
      ModifyCaseResponse result = apiInstance.modifyTicketDetailsByCaseNumber(caseNumber, modifyCase);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#modifyTicketDetailsByCaseNumber");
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
| **caseNumber** | **String**| Case number. | |
| **modifyCase** | [**ModifyCase**](ModifyCase.md)|  | [optional] |

### Return type

[**ModifyCaseResponse**](ModifyCaseResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  * Deprecation -  <br>  * Sunset -  <br>  |
| **400** | Bad Request |  * Deprecation -  <br>  * Sunset -  <br>  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  * Deprecation -  <br>  * Sunset -  <br>  |
| **404** | Not Found |  * Deprecation -  <br>  * Sunset -  <br>  |
| **409** | Conflict |  * Deprecation -  <br>  * Sunset -  <br>  |
| **500** | Internal Server Error |  * Deprecation -  <br>  * Sunset -  <br>  |

<a id="submitCase"></a>
# **submitCase**
> TicketResponse submitCase(modelCase)

Create case

Creates a new case using the specified ticket code and request details. To ensure a valid request, first use GET /support/v2/tickets/codes to identify the appropriate ticket code, then use GET /support/v2/tickets/codes/{code}/schema to retrieve the fields, required values, data types, and validation rules applicable to that ticket code.  Build the request payload based on the returned request payload schema and submit it using this operation. The request schema is ticket code specific and should be treated as the source of truth for the payload structure. 

### Example
```java
// Import classes:
import com.equinix.sdk.supportv2.ApiClient;
import com.equinix.sdk.supportv2.ApiException;
import com.equinix.sdk.supportv2.Configuration;
import com.equinix.sdk.supportv2.auth.*;
import com.equinix.sdk.supportv2.models.*;
import com.equinix.sdk.supportv2.api.CaseApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    CaseApi apiInstance = new CaseApi(defaultClient);
    ModelCase modelCase = new ModelCase(); // ModelCase | 
    try {
      TicketResponse result = apiInstance.submitCase(modelCase);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling CaseApi#submitCase");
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
| **modelCase** | [**ModelCase**](ModelCase.md)|  | [optional] |

### Return type

[**TicketResponse**](TicketResponse.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | OK |  -  |
| **400** | Bad Request |  -  |
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **409** | Conflict |  -  |
| **500** | Internal Server Error |  -  |

