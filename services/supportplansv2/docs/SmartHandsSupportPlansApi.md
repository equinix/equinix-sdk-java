# SmartHandsSupportPlansApi

All URIs are relative to *https://api.equinix.com*

| Method | HTTP request | Description |
|------------- | ------------- | -------------|
| [**retrieveSmartHandsSupportPlans**](SmartHandsSupportPlansApi.md#retrieveSmartHandsSupportPlans) | **GET** /colocations/v2/supportPlans | Retrieve Smart Hands support plans |


<a id="retrieveSmartHandsSupportPlans"></a>
# **retrieveSmartHandsSupportPlans**
> SupportPlanResponse retrieveSmartHandsSupportPlans(accountNumbers, ibxs, offset, limit, sorts, planIds)

Retrieve Smart Hands support plans

This method retrieves all the available Smart Hands support plans and its remaining minutes to consume for a user with Smart Hands support plans viewing permission.

### Example
```java
// Import classes:
import com.equinix.sdk.supportplansv2.ApiClient;
import com.equinix.sdk.supportplansv2.ApiException;
import com.equinix.sdk.supportplansv2.Configuration;
import com.equinix.sdk.supportplansv2.auth.*;
import com.equinix.sdk.supportplansv2.models.*;
import com.equinix.sdk.supportplansv2.api.SmartHandsSupportPlansApi;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("BEARER TOKEN");

    SmartHandsSupportPlansApi apiInstance = new SmartHandsSupportPlansApi(defaultClient);
    List<String> accountNumbers = Arrays.asList(); // List<String> | List of accounts to be filtered
    List<String> ibxs = Arrays.asList(); // List<String> | List of IBXs to be filtered
    Integer offset = 0; // Integer | Use `offset` to control the number of records to be skipped in the response.
    Integer limit = 10; // Integer | Use `limit` to restrict the number of records in the response.
    List<String> sorts = Arrays.asList("ACCOUNT_NUMBER"); // List<String> | Sort the users in the response in a particular order. For descending order, prefix the field name with '-'.
    List<String> planIds = Arrays.asList(); // List<String> | List of PlanIds to be filtered
    try {
      SupportPlanResponse result = apiInstance.retrieveSmartHandsSupportPlans(accountNumbers, ibxs, offset, limit, sorts, planIds);
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling SmartHandsSupportPlansApi#retrieveSmartHandsSupportPlans");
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
| **accountNumbers** | [**List&lt;String&gt;**](String.md)| List of accounts to be filtered | [optional] |
| **ibxs** | [**List&lt;String&gt;**](String.md)| List of IBXs to be filtered | [optional] |
| **offset** | **Integer**| Use &#x60;offset&#x60; to control the number of records to be skipped in the response. | [optional] [default to 0] |
| **limit** | **Integer**| Use &#x60;limit&#x60; to restrict the number of records in the response. | [optional] [default to 10] |
| **sorts** | [**List&lt;String&gt;**](String.md)| Sort the users in the response in a particular order. For descending order, prefix the field name with &#39;-&#39;. | [optional] [enum: START_DATE, -START_DATE, END_DATE, -END_DATE, ACCOUNT_NUMBER, -ACCOUNT_NUMBER, ID, -ID, PLAN_NAME, -PLAN_NAME] |
| **planIds** | [**List&lt;String&gt;**](String.md)| List of PlanIds to be filtered | [optional] |

### Return type

[**SupportPlanResponse**](SupportPlanResponse.md)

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
| **403** | Forbidden |  -  |
| **500** | Internal Server Error |  -  |

