

# EnvironmentDataResponseStatus


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | [**TypeEnum**](#TypeEnum) | [INFO|ERROR] are the possible values |  [optional] |
|**statuscode** | **BigDecimal** | [1000|3001|3002|3003|3004|3005|4000|5000|6001] are the possible status codes |  [optional] |
|**msg** | **String** | [Ok|Invalid Level Type|Invalid Level Value|Invalid Account Details Or User is not Entitled|User Preference is not set as expected in the account|Invalid IBX|Invalid Account number|User is not entitled to the ibx|INVALID_SESSION|INVALID_SESSION_IBX|INTERNAL_ERROR|NO_DATA|UNAUTHORISZED_ACCESS] are the possible messages |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| INFO | &quot;INFO&quot; |



