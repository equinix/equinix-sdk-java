

# ApiError


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**errorCode** | **String** | Application error code. |  |
|**errorMessage** | **String** | Application error message |  |
|**correlationId** | **String** | Correlation ID without any sensitive or meaningful information. |  [optional] |
|**details** | **String** | More information on errors. |  [optional] |
|**help** | **String** | URL to a help page for the corresponding errorCode.  |  [optional] |
|**additionalInfo** | [**List&lt;ErrorAdditionalInfo&gt;**](ErrorAdditionalInfo.md) | Contains application specific information for this error. The object inside this array can have any number of application specific properties. It has two reserved properties (they are optional): - property - This refers to the name of one of the following that is passed when invoking the API - query parameter, path parameter, JSON property of HTTP request body. It is used if there is a need to explicitly hightlight the name of the property. - reason - Error message specific to the corresponding property.  |  [optional] |



