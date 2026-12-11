# TicketsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**addNotesToTicket**](TicketsApi.md#addNotesToTicket) | **POST** /v2/tickets/{id}/notes | Add notes to ticket |
| [**cancelATicket**](TicketsApi.md#cancelATicket) | **POST** /v2/tickets/{id}/cancel | Cancel a ticket |
| [**createATicket**](TicketsApi.md#createATicket) | **POST** /v2/tickets | Create a Ticket |
| [**retrieveATicket**](TicketsApi.md#retrieveATicket) | **GET** /v2/tickets/{id} | Retrieve a ticket |
| [**updateATicket**](TicketsApi.md#updateATicket) | **PATCH** /v2/tickets/{id} | Update a Ticket |


<a id="addNotesToTicket"></a>
# **addNotesToTicket**
> addNotesToTicket(id, noteRequest)

Add notes to ticket

This method adds notes to a ticket by its ID for a user with permission to view this request.

### Example
```java
// Import classes:
import com.equinix.sdk.ticketsv2.ApiClient;
import com.equinix.sdk.ticketsv2.ApiException;
import com.equinix.sdk.ticketsv2.Configuration;
import com.equinix.sdk.ticketsv2.auth.*;
import com.equinix.sdk.ticketsv2.models.*;
import com.equinix.sdk.ticketsv2.api.TicketsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TicketsApi apiInstance = new TicketsApi(defaultClient);
    String id = "id_example"; // String | Identifier of the ticket
    NoteRequest noteRequest = new NoteRequest(); // NoteRequest | Add a note
    try {
      apiInstance.addNotesToTicket(id, noteRequest);
    } catch (ApiException e) {
      System.err.println("Exception when calling TicketsApi#addNotesToTicket");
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
| **id** | **String**| Identifier of the ticket | |
| **noteRequest** | [**NoteRequest**](NoteRequest.md)| Add a note | |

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
| **201** | Created |  * Location - Location of a ticket <br>  |
| **202** | Accepted |  * Location - Location of a ticket <br>  |
| **400** | Bad Request |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

<a id="cancelATicket"></a>
# **cancelATicket**
> cancelATicket(id, ticketsCancel)

Cancel a ticket

This method cancels a ticket by its ID for a user with permission to view this request.

### Example
```java
// Import classes:
import com.equinix.sdk.ticketsv2.ApiClient;
import com.equinix.sdk.ticketsv2.ApiException;
import com.equinix.sdk.ticketsv2.Configuration;
import com.equinix.sdk.ticketsv2.auth.*;
import com.equinix.sdk.ticketsv2.models.*;
import com.equinix.sdk.ticketsv2.api.TicketsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TicketsApi apiInstance = new TicketsApi(defaultClient);
    String id = "id_example"; // String | Identifier of the ticket.
    TicketsCancel ticketsCancel = new TicketsCancel(); // TicketsCancel | The ticket to be cancelled.
    try {
      apiInstance.cancelATicket(id, ticketsCancel);
    } catch (ApiException e) {
      System.err.println("Exception when calling TicketsApi#cancelATicket");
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
| **id** | **String**| Identifier of the ticket. | |
| **ticketsCancel** | [**TicketsCancel**](TicketsCancel.md)| The ticket to be cancelled. | |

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
| **202** | Accepted |  * Location - Location of a ticket <br>  |
| **204** | No Content |  * Location - Location of a ticket <br>  |
| **400** | Bad Request |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

<a id="createATicket"></a>
# **createATicket**
> createATicket(ticketsCreate)

Create a Ticket

This method creates a ticket at locations where a user has trouble ticket ordering permission.

### Example
```java
// Import classes:
import com.equinix.sdk.ticketsv2.ApiClient;
import com.equinix.sdk.ticketsv2.ApiException;
import com.equinix.sdk.ticketsv2.Configuration;
import com.equinix.sdk.ticketsv2.auth.*;
import com.equinix.sdk.ticketsv2.models.*;
import com.equinix.sdk.ticketsv2.api.TicketsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TicketsApi apiInstance = new TicketsApi(defaultClient);
    TicketsCreate ticketsCreate = new TicketsCreate(); // TicketsCreate | 
    try {
      apiInstance.createATicket(ticketsCreate);
    } catch (ApiException e) {
      System.err.println("Exception when calling TicketsApi#createATicket");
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
| **ticketsCreate** | [**TicketsCreate**](TicketsCreate.md)|  | [optional] |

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
| **201** | Created |  * Location - Location of a ticket <br>  |
| **400** | Bad Request |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="retrieveATicket"></a>
# **retrieveATicket**
> Tickets retrieveATicket(id)

Retrieve a ticket

This method retrieves a ticket by its ID for a user with permission to view this request.

### Example
```java
// Import classes:
import com.equinix.sdk.ticketsv2.ApiClient;
import com.equinix.sdk.ticketsv2.ApiException;
import com.equinix.sdk.ticketsv2.Configuration;
import com.equinix.sdk.ticketsv2.auth.*;
import com.equinix.sdk.ticketsv2.models.*;
import com.equinix.sdk.ticketsv2.api.TicketsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TicketsApi apiInstance = new TicketsApi(defaultClient);
    String id = "id_example"; // String | Identifier of the ticket.
    try {
      Tickets result = apiInstance.retrieveATicket(id);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling TicketsApi#retrieveATicket");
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
| **id** | **String**| Identifier of the ticket. | |

### Return type

[**Tickets**](Tickets.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Ok |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

<a id="updateATicket"></a>
# **updateATicket**
> updateATicket(id, ticketsModify)

Update a Ticket

This method updates a ticket by its ID for a user with permission to view this request.

### Example
```java
// Import classes:
import com.equinix.sdk.ticketsv2.ApiClient;
import com.equinix.sdk.ticketsv2.ApiException;
import com.equinix.sdk.ticketsv2.Configuration;
import com.equinix.sdk.ticketsv2.auth.*;
import com.equinix.sdk.ticketsv2.models.*;
import com.equinix.sdk.ticketsv2.api.TicketsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    TicketsApi apiInstance = new TicketsApi(defaultClient);
    String id = "id_example"; // String | Identifier of the ticket.
    TicketsModify ticketsModify = new TicketsModify(); // TicketsModify | The ticket to be updated
    try {
      apiInstance.updateATicket(id, ticketsModify);
    } catch (ApiException e) {
      System.err.println("Exception when calling TicketsApi#updateATicket");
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
| **id** | **String**| Identifier of the ticket. | |
| **ticketsModify** | [**TicketsModify**](TicketsModify.md)| The ticket to be updated | |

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
| **202** | Accepted |  * Location - Location of a ticket <br>  |
| **204** | No Content |  * Location - Location of a ticket <br>  |
| **400** | Bad Request |  -  |
| **404** | Not Found |  -  |
| **500** | Internal Server Error |  -  |

