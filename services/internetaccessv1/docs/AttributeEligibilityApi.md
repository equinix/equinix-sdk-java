# AttributeEligibilityApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getCustomerRouteConfigurations**](AttributeEligibilityApi.md#getCustomerRouteConfigurations) | **GET** /internetAccess/v1/customerRouteConfigurations | Customer Route Configuration API Endpoint |
| [**getDedicatedBandwidthConfigurations**](AttributeEligibilityApi.md#getDedicatedBandwidthConfigurations) | **GET** /internetAccess/v1/dedicatedBandwidthConfigurations | Dedicated Bandwidth Attribute Eligibility API Endpoint |
| [**getDedicatedPortDefaultConfigurationsPage**](AttributeEligibilityApi.md#getDedicatedPortDefaultConfigurationsPage) | **GET** /internetAccess/v1/dedicatedPortDefaultConfigurations | Dedicated port default configurations API Endpoint |
| [**getPortConfigurations**](AttributeEligibilityApi.md#getPortConfigurations) | **GET** /internetAccess/v1/portConfigurations | Dedicated Port Attribute Eligibility API Endpoint |
| [**getRoutingConfigurations**](AttributeEligibilityApi.md#getRoutingConfigurations) | **GET** /internetAccess/v1/routingProtocolConfigurations | Routing Protocol Attribute Eligibility API Endpoint |
| [**getVirtualBandwidthConfigurations**](AttributeEligibilityApi.md#getVirtualBandwidthConfigurations) | **GET** /internetAccess/v1/virtualBandwidthConfigurations | Virtual Bandwidth Attribute Eligibility API Endpoint |
| [**getVirtualConnectionDefaultConfigurations**](AttributeEligibilityApi.md#getVirtualConnectionDefaultConfigurations) | **GET** /internetAccess/v1/virtualConnectionDefaultConfigurations | Virtual Connection Default Configuration Attribute Eligibility API Endpoint |


<a id="getCustomerRouteConfigurations"></a>
# **getCustomerRouteConfigurations**
> CustomerRouteConfigurationPage getCustomerRouteConfigurations(useCase, offset, limit, type, routingProtocolType)

Customer Route Configuration API Endpoint

Get customer route configurations

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.AttributeEligibilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AttributeEligibilityApi apiInstance = new AttributeEligibilityApi(defaultClient);
    String useCase = "MAIN"; // String | Use case
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    ProductCatalogRedundancy type = ProductCatalogRedundancy.fromValue("SINGLE_PORT"); // ProductCatalogRedundancy | Type of Equinix Internet Access Service
    String routingProtocolType = "BGP"; // String | Type of Routing Protocol
    try {
      CustomerRouteConfigurationPage result = apiInstance.getCustomerRouteConfigurations(useCase, offset, limit, type, routingProtocolType);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AttributeEligibilityApi#getCustomerRouteConfigurations");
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
| **useCase** | **String**| Use case | [enum: MAIN, BACKUP, MANAGEMENT_ACCESS] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |
| **type** | [**ProductCatalogRedundancy**](.md)| Type of Equinix Internet Access Service | [optional] [enum: SINGLE_PORT, DUAL_PORT] |
| **routingProtocolType** | **String**| Type of Routing Protocol | [optional] [enum: BGP, DIRECT, STATIC] |

### Return type

[**CustomerRouteConfigurationPage**](CustomerRouteConfigurationPage.md)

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
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="getDedicatedBandwidthConfigurations"></a>
# **getDedicatedBandwidthConfigurations**
> DedicatedBandwidthConfigurationPage getDedicatedBandwidthConfigurations(useCase, connectionAsideAccessPointPortPhysicalPortSpeed, billing, offset, limit)

Dedicated Bandwidth Attribute Eligibility API Endpoint

Get dedicated bandwidth configurations

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.AttributeEligibilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AttributeEligibilityApi apiInstance = new AttributeEligibilityApi(defaultClient);
    String useCase = "MAIN"; // String | Use case
    Integer connectionAsideAccessPointPortPhysicalPortSpeed = 56; // Integer | ASide access point physical port speed (Mbps), i.e. 1000, 10000, 100000
    String billing = "FIXED"; // String | Billing type
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      DedicatedBandwidthConfigurationPage result = apiInstance.getDedicatedBandwidthConfigurations(useCase, connectionAsideAccessPointPortPhysicalPortSpeed, billing, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AttributeEligibilityApi#getDedicatedBandwidthConfigurations");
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
| **useCase** | **String**| Use case | [enum: MAIN, BACKUP, MANAGEMENT_ACCESS] |
| **connectionAsideAccessPointPortPhysicalPortSpeed** | **Integer**| ASide access point physical port speed (Mbps), i.e. 1000, 10000, 100000 | [optional] |
| **billing** | **String**| Billing type | [optional] [enum: FIXED, USAGE_BASED, BURST_BASED] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**DedicatedBandwidthConfigurationPage**](DedicatedBandwidthConfigurationPage.md)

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
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="getDedicatedPortDefaultConfigurationsPage"></a>
# **getDedicatedPortDefaultConfigurationsPage**
> DedicatedPortDefaultConfigurationsPage getDedicatedPortDefaultConfigurationsPage(connectionAsideAccessPointLocationIbx, offset, limit)

Dedicated port default configurations API Endpoint

Get dedicated port default configurations

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.AttributeEligibilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AttributeEligibilityApi apiInstance = new AttributeEligibilityApi(defaultClient);
    String connectionAsideAccessPointLocationIbx = "WA1"; // String | ASide access point location IBX
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      DedicatedPortDefaultConfigurationsPage result = apiInstance.getDedicatedPortDefaultConfigurationsPage(connectionAsideAccessPointLocationIbx, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AttributeEligibilityApi#getDedicatedPortDefaultConfigurationsPage");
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
| **connectionAsideAccessPointLocationIbx** | **String**| ASide access point location IBX | |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**DedicatedPortDefaultConfigurationsPage**](DedicatedPortDefaultConfigurationsPage.md)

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
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="getPortConfigurations"></a>
# **getPortConfigurations**
> PortConfigurationPage getPortConfigurations(connectionAsideAccessPointPortLocationIbx, useCase, offset, limit)

Dedicated Port Attribute Eligibility API Endpoint

Get port configurations

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.AttributeEligibilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AttributeEligibilityApi apiInstance = new AttributeEligibilityApi(defaultClient);
    String connectionAsideAccessPointPortLocationIbx = "WA1"; // String | ASide access point port location IBX
    String useCase = "MAIN"; // String | Use case
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      PortConfigurationPage result = apiInstance.getPortConfigurations(connectionAsideAccessPointPortLocationIbx, useCase, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AttributeEligibilityApi#getPortConfigurations");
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
| **connectionAsideAccessPointPortLocationIbx** | **String**| ASide access point port location IBX | |
| **useCase** | **String**| Use case | [enum: MAIN, BACKUP, MANAGEMENT_ACCESS] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**PortConfigurationPage**](PortConfigurationPage.md)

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
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="getRoutingConfigurations"></a>
# **getRoutingConfigurations**
> RoutingProtocolConfigurationPage getRoutingConfigurations(useCase, type, offset, limit)

Routing Protocol Attribute Eligibility API Endpoint

Get routing protocol configurations

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.AttributeEligibilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AttributeEligibilityApi apiInstance = new AttributeEligibilityApi(defaultClient);
    String useCase = "MAIN"; // String | Use case
    ProductCatalogRedundancy type = ProductCatalogRedundancy.fromValue("SINGLE_PORT"); // ProductCatalogRedundancy | Port type
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      RoutingProtocolConfigurationPage result = apiInstance.getRoutingConfigurations(useCase, type, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AttributeEligibilityApi#getRoutingConfigurations");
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
| **useCase** | **String**| Use case | [enum: MAIN, BACKUP, MANAGEMENT_ACCESS] |
| **type** | [**ProductCatalogRedundancy**](.md)| Port type | [optional] [enum: SINGLE_PORT, DUAL_PORT] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**RoutingProtocolConfigurationPage**](RoutingProtocolConfigurationPage.md)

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
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="getVirtualBandwidthConfigurations"></a>
# **getVirtualBandwidthConfigurations**
> VirtualBandwidthConfigurationPage getVirtualBandwidthConfigurations(useCase, billing, offset, limit)

Virtual Bandwidth Attribute Eligibility API Endpoint

Get virtual bandwidth configurations

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.AttributeEligibilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AttributeEligibilityApi apiInstance = new AttributeEligibilityApi(defaultClient);
    String useCase = "MAIN"; // String | Use case
    String billing = "FIXED"; // String | Billing type
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      VirtualBandwidthConfigurationPage result = apiInstance.getVirtualBandwidthConfigurations(useCase, billing, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AttributeEligibilityApi#getVirtualBandwidthConfigurations");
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
| **useCase** | **String**| Use case | [enum: MAIN, BACKUP, MANAGEMENT_ACCESS] |
| **billing** | **String**| Billing type | [optional] [enum: FIXED, USAGE_BASED, BURST_BASED] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**VirtualBandwidthConfigurationPage**](VirtualBandwidthConfigurationPage.md)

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
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

<a id="getVirtualConnectionDefaultConfigurations"></a>
# **getVirtualConnectionDefaultConfigurations**
> VirtualConnectionDefaultConfigurationPage getVirtualConnectionDefaultConfigurations(connectionAsideAccessPointLocationIbx, connectionAsideAccessPointLocationMetroCode, offset, limit)

Virtual Connection Default Configuration Attribute Eligibility API Endpoint

Get virtual connection default configurations

### Example
```java
// Import classes:
import com.equinix.sdk.internetaccessv1.ApiClient;
import com.equinix.sdk.internetaccessv1.ApiException;
import com.equinix.sdk.internetaccessv1.Configuration;
import com.equinix.sdk.internetaccessv1.auth.*;
import com.equinix.sdk.internetaccessv1.models.*;
import com.equinix.sdk.internetaccessv1.api.AttributeEligibilityApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    AttributeEligibilityApi apiInstance = new AttributeEligibilityApi(defaultClient);
    String connectionAsideAccessPointLocationIbx = "WA1"; // String | Access point IBX code
    String connectionAsideAccessPointLocationMetroCode = "connectionAsideAccessPointLocationMetroCode_example"; // String | Access point Metro code
    Integer offset = 0; // Integer | Pagination offset
    Integer limit = 50; // Integer | Max number of returned results
    try {
      VirtualConnectionDefaultConfigurationPage result = apiInstance.getVirtualConnectionDefaultConfigurations(connectionAsideAccessPointLocationIbx, connectionAsideAccessPointLocationMetroCode, offset, limit);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling AttributeEligibilityApi#getVirtualConnectionDefaultConfigurations");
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
| **connectionAsideAccessPointLocationIbx** | **String**| Access point IBX code | |
| **connectionAsideAccessPointLocationMetroCode** | **String**| Access point Metro code | [optional] |
| **offset** | **Integer**| Pagination offset | [optional] [default to 0] |
| **limit** | **Integer**| Max number of returned results | [optional] [default to 50] |

### Return type

[**VirtualConnectionDefaultConfigurationPage**](VirtualConnectionDefaultConfigurationPage.md)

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
| **401** | Unauthorized |  -  |
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

