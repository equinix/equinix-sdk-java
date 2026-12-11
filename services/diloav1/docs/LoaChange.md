

# LoaChange

LOA change record

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**createdDateTime** | **OffsetDateTime** | Date and time of Digital LOA change creation. |  [optional] |
|**updatedDateTime** | **OffsetDateTime** | Date and time of Digital LOA change update. |  [optional] |
|**data** | **String** | Changes to Digital LOA according to JSON representation. |  [optional] |
|**description** | **String** | Additional Digital LOA change information. |  [optional] |
|**href** | **String** | Digital LOA document URI. |  [optional] |
|**links** | [**List&lt;Link&gt;**](Link.md) | HATEOAS links specifying possible follow-up interactions. |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) | Digital LOA change type. |  [optional] |
|**uuid** | **UUID** | Digital LOA change unique identifier. |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Digital LOA change status. |  [optional] |
|**result** | [**ChangeResult**](ChangeResult.md) |  |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| LOA_CREATION | &quot;LOA_CREATION&quot; |
| LOA_AUTHORIZATION | &quot;LOA_AUTHORIZATION&quot; |
| LOA_CANCELLATION | &quot;LOA_CANCELLATION&quot; |
| LOA_PATCHING | &quot;LOA_PATCHING&quot; |
| LOA_LOCK_ACQUISITION | &quot;LOA_LOCK_ACQUISITION&quot; |
| LOA_LOCK_RELEASE | &quot;LOA_LOCK_RELEASE&quot; |
| LOA_USAGE | &quot;LOA_USAGE&quot; |
| LOA_ACCEPTANCE | &quot;LOA_ACCEPTANCE&quot; |
| LOA_UNAUTHORIZATION | &quot;LOA_UNAUTHORIZATION&quot; |
| LOA_EXPIRATION | &quot;LOA_EXPIRATION&quot; |
| TYPE_UNKNOWN | &quot;TYPE_UNKNOWN&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| REQUESTED | &quot;REQUESTED&quot; |
| COMPLETED | &quot;COMPLETED&quot; |
| FAILED | &quot;FAILED&quot; |



