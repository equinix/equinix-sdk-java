

# TicketCode


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**code** | **String** | Unique ticket code identifier (e.g. \&quot;0301-0000\&quot;). |  [optional] |
|**classification** | **String** | Hierarchical classification in the format &#x60;&lt;Category&gt;-&lt;Sub-Category&gt;-&lt;Issue Type&gt;&#x60;. |  [optional] |
|**description** | **String** | Human-readable description of the support ticket type. |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | Lifecycle status of the ticket code. |  [optional] |
|**deprecation** | [**TicketCodeDeprecation**](TicketCodeDeprecation.md) |  |  [optional] |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| ACTIVE | &quot;active&quot; |
| DEPRECATED | &quot;deprecated&quot; |



