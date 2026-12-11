

# Link

An element describing the current document's relationship to a designated external resource.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**rel** | [**RelEnum**](#RelEnum) | Attribute describing the relationship (&#39;rel&#39;) of the linked resource to its associated document. |  |
|**href** | **String** | An absolute URL that is the subject of the link&#39;s context, such as a link to a service profile or set of statistics. |  |
|**method** | [**MethodEnum**](#MethodEnum) | HTTP method used in the API call to request the specified resource. |  [optional] |
|**contentType** | **String** | MIME type indicating the document format. Syntax complies with IETF RFC 6838. |  [optional] |
|**authenticate** | **Boolean** | Flag showing whether authentication is required to access the linked resource. The default value is false. |  [optional] |



## Enum: RelEnum

| Name | Value |
|---- | -----|
| SELF | &quot;self&quot; |
| INFO | &quot;info&quot; |
| UPDATE | &quot;update&quot; |
| DELETE | &quot;delete&quot; |
| STATISTICS | &quot;statistics&quot; |
| EVENTS | &quot;events&quot; |



## Enum: MethodEnum

| Name | Value |
|---- | -----|
| POST | &quot;POST&quot; |
| GET | &quot;GET&quot; |
| PUT | &quot;PUT&quot; |
| DELETE | &quot;DELETE&quot; |
| PATCH | &quot;PATCH&quot; |



