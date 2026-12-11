

# LoaBasic

Created Digital Letter of Authorization

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**token** | **String** | User-friendly Digital LOA document identifier. |  [optional] |
|**uuid** | **UUID** | Digital LOA document identifier. |  [optional] |
|**state** | **State** |  |  [optional] |
|**draft** | **Boolean** | Default: false |  [optional] |
|**changeLog** | [**ChangeLog**](ChangeLog.md) |  |  [optional] |
|**links** | [**List&lt;Link&gt;**](Link.md) | HATEOAS links specifying possible follow-up interactions. |  [optional] |
|**change** | [**Change**](Change.md) |  |  [optional] |
|**expiryDateTime** | **OffsetDateTime** | Digital LOA document expiration date. |  [optional] |
|**href** | **String** | Digital LOA document URI. |  [optional] |



