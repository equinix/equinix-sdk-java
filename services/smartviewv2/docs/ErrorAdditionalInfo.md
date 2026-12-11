

# ErrorAdditionalInfo


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**constraintCode** | **String** | Violated constraint name (simple class name). Can be used to render and localize the validation message by the consumer component such as a frontend application. |  [optional] |
|**root** | **String** | The root bean. Multiple parameters can be validated during a single validation call, this parameter indicates the validated parameter name (example pagination, requestBody etc.). |  [optional] |
|**property** | **String** | Represents the JSON path of the property that failed validation. Can be used to map the failed property to the UI input. |  [optional] |
|**reason** | **String** | Server side constraint violation message. Can be used as a translation fallback. The message will always be in English. |  [optional] |



