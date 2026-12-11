# V1PreAuthApi

All URIs are relative to *https://sts.eqix.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**generateStsToken**](V1PreAuthApi.md#generateStsToken) | **POST** /v1/token | generate sts token |
| [**getJwks**](V1PreAuthApi.md#getJwks) | **GET** /jwks | Get JSON Web Key Set |
| [**getOpenIdConfiguration**](V1PreAuthApi.md#getOpenIdConfiguration) | **GET** /.well-known/openid-configuration | Get Well-Known OpenID Configuration |
| [**listAccessPoliciesGranted**](V1PreAuthApi.md#listAccessPoliciesGranted) | **POST** /v1/accessPoliciesGranted | List Access Policies Granted |


<a id="generateStsToken"></a>
# **generateStsToken**
> TokenResponse generateStsToken(grantType, scope, subjectToken, subjectTokenType)

generate sts token

An OAuth 2.0 token endpoint supporting RFC 8693 token exchange, used to exchange an OIDC ID token issued by a trusted OIDC provider to a trusted client for an access token that can be used access other Equinix product APIs.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1PreAuthApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP basic authorization: clientCredentials
    HttpBasicAuth clientCredentials = (HttpBasicAuth) defaultClient.getAuthentication("clientCredentials");
    clientCredentials.setUsername("YOUR USERNAME");
    clientCredentials.setPassword("YOUR PASSWORD");

    V1PreAuthApi apiInstance = new V1PreAuthApi(defaultClient);
    String grantType = "client_credentials"; // String | The OAuth 2.0 grant type.
    String scope = "scope_example"; // String | Requested scope for the access token.
    String subjectToken = "subjectToken_example"; // String | The ID token to exchange.
    String subjectTokenType = "urn:ietf:params:oauth:token-type:id_token"; // String | The type of the subject token.
    try {
      TokenResponse result = apiInstance.generateStsToken(grantType, scope, subjectToken, subjectTokenType);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PreAuthApi#generateStsToken");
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
| **grantType** | **String**| The OAuth 2.0 grant type. | [enum: client_credentials, urn:ietf:params:oauth:grant-type:token-exchange] |
| **scope** | **String**| Requested scope for the access token. | [optional] |
| **subjectToken** | **String**| The ID token to exchange. | [optional] |
| **subjectTokenType** | **String**| The type of the subject token. | [optional] [enum: urn:ietf:params:oauth:token-type:id_token] |

### Return type

[**TokenResponse**](TokenResponse.md)

### Authorization

[clientCredentials](../README.md#clientCredentials)

### HTTP request headers

 - **Content-Type**: application/x-www-form-urlencoded
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |

<a id="getJwks"></a>
# **getJwks**
> JwksResponse getJwks()

Get JSON Web Key Set

Returns the JSON Web Key Set used to verify tokens issued by this service.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1PreAuthApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PreAuthApi apiInstance = new V1PreAuthApi(defaultClient);
    try {
      JwksResponse result = apiInstance.getJwks();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PreAuthApi#getJwks");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**JwksResponse**](JwksResponse.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success |  -  |
| **500** | Internal server error |  -  |

<a id="getOpenIdConfiguration"></a>
# **getOpenIdConfiguration**
> OpenIdConfiguration getOpenIdConfiguration()

Get Well-Known OpenID Configuration

Returns the OpenID Connect discovery document for this service.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1PreAuthApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PreAuthApi apiInstance = new V1PreAuthApi(defaultClient);
    try {
      OpenIdConfiguration result = apiInstance.getOpenIdConfiguration();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PreAuthApi#getOpenIdConfiguration");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**OpenIdConfiguration**](OpenIdConfiguration.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success |  -  |
| **500** | Internal server error |  -  |

<a id="listAccessPoliciesGranted"></a>
# **listAccessPoliciesGranted**
> ListAccessPoliciesGrantedOutput listAccessPoliciesGranted(listPoliciesGrantedInput)

List Access Policies Granted

Lists the access policies granted to the subject identified by the given token within a project.

### Example
```java
// Import classes:
import com.equinix.sdk.stsv1.ApiClient;
import com.equinix.sdk.stsv1.ApiException;
import com.equinix.sdk.stsv1.Configuration;
import com.equinix.sdk.stsv1.auth.*;
import com.equinix.sdk.stsv1.models.*;
import com.equinix.sdk.stsv1.api.V1PreAuthApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://sts.eqix.equinix.com");
    
    // Configure HTTP bearer authorization: bearerAuth
    HttpBearerAuth bearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("bearerAuth");
    bearerAuth.setBearerToken("BEARER TOKEN");

    V1PreAuthApi apiInstance = new V1PreAuthApi(defaultClient);
    ListPoliciesGrantedInput listPoliciesGrantedInput = new ListPoliciesGrantedInput(); // ListPoliciesGrantedInput | 
    try {
      ListAccessPoliciesGrantedOutput result = apiInstance.listAccessPoliciesGranted(listPoliciesGrantedInput);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling V1PreAuthApi#listAccessPoliciesGranted");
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
| **listPoliciesGrantedInput** | [**ListPoliciesGrantedInput**](ListPoliciesGrantedInput.md)|  | |

### Return type

[**ListAccessPoliciesGrantedOutput**](ListAccessPoliciesGrantedOutput.md)

### Authorization

[bearerAuth](../README.md#bearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Success |  -  |
| **400** | Invalid input |  -  |
| **500** | Internal server error |  -  |

