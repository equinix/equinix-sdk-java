

# Loa

Digital Letter of Authorization

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**token** | **String** | User-friendly Digital LOA document identifier. |  [optional] |
|**uuid** | **UUID** | Digital LOA document identifier. |  [optional] |
|**state** | **State** |  |  [optional] |
|**products** | [**List&lt;Product&gt;**](Product.md) | Specification of services that the given LOA document is valid for. |  [optional] |
|**requestor** | [**Party**](Party.md) |  |  [optional] |
|**provider** | [**Party**](Party.md) |  |  [optional] |
|**changeLog** | [**ChangeLog**](ChangeLog.md) |  |  [optional] |
|**links** | [**List&lt;Link&gt;**](Link.md) | HATEOAS links specifying possible follow-up interactions. |  [optional] |
|**notes** | **String** | Additional information to be considered. |  [optional] |
|**expiryDateTime** | **OffsetDateTime** | Digital LOA document expiration date. |  [optional] |
|**href** | **String** | Digital LOA document URI. |  [optional] |



