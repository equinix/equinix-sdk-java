

# SingleCaseResponseV2NotesInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Identifier of the note. |  [optional] |
|**createdDateTime** | **OffsetDateTime** | A datetime string with format YYYY-MM-DDTHH:mm:ss.sssZ. |  [optional] |
|**text** | **String** | The content of the note. |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) | The type of the note. |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| RESOLUTION_NOTES | &quot;RESOLUTION_NOTES&quot; |
| CUSTOMER_NOTES | &quot;CUSTOMER_NOTES&quot; |



