

# VisitorContactsRequestDetails

Contact details.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**type** | [**TypeEnum**](#TypeEnum) | Customer&#39;s email or mobile number depending on communications type |  |
|**value** | **String** | Value of related &#x60;type&#x60;. Input email address when type is of &#x60;EMAIL&#x60; and mobile number for type &#x60;MOBILE&#x60;. Prefix phone number with country code (i.e +1 for US)  if you are using mobile number. |  |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| MOBILE | &quot;MOBILE&quot; |
| EMAIL | &quot;EMAIL&quot; |



