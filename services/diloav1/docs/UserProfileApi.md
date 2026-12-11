# UserProfileApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**getBetaTermsAgreement**](UserProfileApi.md#getBetaTermsAgreement) | **GET** /diloa/v1/betaTermsAgreement | Get beta terms agreement |
| [**updateBetaTermsAgreement**](UserProfileApi.md#updateBetaTermsAgreement) | **PUT** /diloa/v1/betaTermsAgreement | Update beta terms agreement |


<a id="getBetaTermsAgreement"></a>
# **getBetaTermsAgreement**
> BetaTermsAgreement getBetaTermsAgreement()

Get beta terms agreement

Returns information whether the user has accepted beta terms agreement.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.UserProfileApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    UserProfileApi apiInstance = new UserProfileApi(defaultClient);
    try {
      BetaTermsAgreement result = apiInstance.getBetaTermsAgreement();
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling UserProfileApi#getBetaTermsAgreement");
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

[**BetaTermsAgreement**](BetaTermsAgreement.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Get beta terms agreement |  -  |
| **401** | Unauthorized |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

<a id="updateBetaTermsAgreement"></a>
# **updateBetaTermsAgreement**
> BetaTermsAgreement updateBetaTermsAgreement(betaTermsAgreement)

Update beta terms agreement

Updates beta terms agreement for current user.

### Example
```java
// Import classes:
import com.equinix.sdk.diloav1.ApiClient;
import com.equinix.sdk.diloav1.ApiException;
import com.equinix.sdk.diloav1.Configuration;
import com.equinix.sdk.diloav1.auth.*;
import com.equinix.sdk.diloav1.models.*;
import com.equinix.sdk.diloav1.api.UserProfileApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    UserProfileApi apiInstance = new UserProfileApi(defaultClient);
    BetaTermsAgreement betaTermsAgreement = new BetaTermsAgreement(); // BetaTermsAgreement | 
    try {
      BetaTermsAgreement result = apiInstance.updateBetaTermsAgreement(betaTermsAgreement);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling UserProfileApi#updateBetaTermsAgreement");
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
| **betaTermsAgreement** | [**BetaTermsAgreement**](BetaTermsAgreement.md)|  | [optional] |

### Return type

[**BetaTermsAgreement**](BetaTermsAgreement.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Updated beta terms agreement |  -  |
| **400** | Bad request |  -  |
| **401** | Unauthorized |  -  |
| **500** | Something went wrong please contact customer service. |  -  |

