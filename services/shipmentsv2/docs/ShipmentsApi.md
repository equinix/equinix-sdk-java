# ShipmentsApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**scheduleInboundOrOutboundShipment**](ShipmentsApi.md#scheduleInboundOrOutboundShipment) | **POST** /colocations/v2/orders/shipments | Schedule inbound or outbound shipment |
| [**updateInboundOrOutboundShipment**](ShipmentsApi.md#updateInboundOrOutboundShipment) | **PATCH** /colocations/v2/orders/shipments/{orderId} | Update inbound or outbound shipment |


<a id="scheduleInboundOrOutboundShipment"></a>
# **scheduleInboundOrOutboundShipment**
> scheduleInboundOrOutboundShipment(shipmentCreate)

Schedule inbound or outbound shipment

This method schedules an inbound or outbound shipment for a user with shipments ordering permission.

### Example
```java
// Import classes:
import com.equinix.sdk.shipmentsv2.ApiClient;
import com.equinix.sdk.shipmentsv2.ApiException;
import com.equinix.sdk.shipmentsv2.Configuration;
import com.equinix.sdk.shipmentsv2.auth.*;
import com.equinix.sdk.shipmentsv2.models.*;
import com.equinix.sdk.shipmentsv2.api.ShipmentsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ShipmentsApi apiInstance = new ShipmentsApi(defaultClient);
    ShipmentCreate shipmentCreate = new ShipmentCreate(); // ShipmentCreate | 
    try {
      apiInstance.scheduleInboundOrOutboundShipment(shipmentCreate);
    } catch (ApiException e) {
      System.err.println("Exception when calling ShipmentsApi#scheduleInboundOrOutboundShipment");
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
| **shipmentCreate** | [**ShipmentCreate**](ShipmentCreate.md)|  | [optional] |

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
| **201** | Created |  * Location - Location of shipment request <br>  |
| **400** | Bad Request |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="updateInboundOrOutboundShipment"></a>
# **updateInboundOrOutboundShipment**
> updateInboundOrOutboundShipment(orderId, shipmentModifyRequest)

Update inbound or outbound shipment

This method modifies an inbound or outbound shipment for a user with shipments ordering permission.

### Example
```java
// Import classes:
import com.equinix.sdk.shipmentsv2.ApiClient;
import com.equinix.sdk.shipmentsv2.ApiException;
import com.equinix.sdk.shipmentsv2.Configuration;
import com.equinix.sdk.shipmentsv2.auth.*;
import com.equinix.sdk.shipmentsv2.models.*;
import com.equinix.sdk.shipmentsv2.api.ShipmentsApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    ShipmentsApi apiInstance = new ShipmentsApi(defaultClient);
    String orderId = "orderId_example"; // String | Identifier of the shipments order
    ShipmentModifyRequest shipmentModifyRequest = new ShipmentModifyRequest(); // ShipmentModifyRequest | The Shipment to be updated
    try {
      apiInstance.updateInboundOrOutboundShipment(orderId, shipmentModifyRequest);
    } catch (ApiException e) {
      System.err.println("Exception when calling ShipmentsApi#updateInboundOrOutboundShipment");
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
| **orderId** | **String**| Identifier of the shipments order | |
| **shipmentModifyRequest** | [**ShipmentModifyRequest**](ShipmentModifyRequest.md)| The Shipment to be updated | |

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
| **202** | Accepted |  * Location - Location of shipment request <br>  |
| **204** | No content |  * Location - Location of shipment request <br>  |
| **400** | Bad Request |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

