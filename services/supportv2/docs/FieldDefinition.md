

# FieldDefinition

Defines the expected structure, data type, and validation rules for a field in the request payload associated with a ticket code. Field definitions can be nested recursively to describe fields within objects and elements within arrays. The applicable fields and validation rules may vary by ticket code. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**dataType** | [**DataTypeEnum**](#DataTypeEnum) | Data type of the field in the request payload. |  |
|**fieldDescription** | **String** | Explains the expected input for the field. |  |
|**required** | **Boolean** | Indicates whether this field is required in the request payload. |  |
|**format** | **String** | Specifies the expected format or validation rule for the field. |  [optional] |
|**minLength** | **Integer** | Minimum number of characters allowed for a string field. |  [optional] |
|**maxLength** | **Integer** | Maximum number of characters allowed for a string field. |  [optional] |
|**allowedValues** | **List&lt;String&gt;** | List of values accepted for the field, when the field is restricted to a predefined set of values. |  [optional] |
|**constraints** | **Map&lt;String, Object&gt;** | Additional validation rules for the field. The applicable constraints depend on the field and may include rules such as minItems, maxItems, maxItemsBy, oneOf, or contains. |  [optional] |
|**items** | [**FieldDefinition**](FieldDefinition.md) |  |  [optional] |
|**fields** | [**Map&lt;String, FieldDefinition&gt;**](FieldDefinition.md) | Defines the nested fields of an object. Each property name represents a field in the object and its value contains the corresponding field definition. |  [optional] |



## Enum: DataTypeEnum

| Name | Value |
|---- | -----|
| STRING | &quot;string&quot; |
| BOOLEAN | &quot;boolean&quot; |
| ARRAY | &quot;array&quot; |
| OBJECT | &quot;object&quot; |



