

# RequestSchemaResponse

The resolved request payload schema for one ticket code. `schema` is a map of field name to FieldDefinition; `example` is one full sample request body matching that schema. Both the set of fields and their sample values vary by ticket code — this structure is generic across all codes, but its content is not. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**code** | **String** | Ticket code, e.g. \&quot;0000-0000\&quot;. |  |
|**schema** | [**Map&lt;String, FieldDefinition&gt;**](FieldDefinition.md) | Provides the request payload schema for the ticket code, including available fields, required flags, and any applicable constraints. The fields and their requirements vary by ticket code. The returned value is the source of truth. |  |
|**example** | **Map&lt;String, Object&gt;** | Illustrative sample request payload for the ticket code. The fields and values vary by ticket code and are provided as a guide only. |  |



