

# PatchDocument

A JSONPatch document as defined by RFC 6902

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**op** | [**OpEnum**](#OpEnum) | The operation to be performed |  |
|**path** | [**PathEnum**](#PathEnum) | A path to property being patched |  |
|**value** | **Object** | The value to be used within the operations. |  [optional] |
|**from** | **String** | A string containing a JSON Pointer value. |  [optional] |



## Enum: OpEnum

| Name | Value |
|---- | -----|
| ADD | &quot;add&quot; |
| REMOVE | &quot;remove&quot; |
| REPLACE | &quot;replace&quot; |
| MOVE | &quot;move&quot; |
| COPY | &quot;copy&quot; |
| TEST | &quot;test&quot; |



## Enum: PathEnum

| Name | Value |
|---- | -----|
| STATE | &quot;/state&quot; |
| REQUESTOR_CONTACTS | &quot;/requestor/contacts&quot; |



