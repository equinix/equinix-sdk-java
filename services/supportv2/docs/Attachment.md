

# Attachment

Attachment refers to extensions or additional parts that is or may be attached to something (agreements, contracts, appointments) to perform a particular function. They can be communication attachments, documents and other.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | UUID of the uploaded attachment. Use the attachmentId returned by the Attachment API. |  [optional] |
|**name** | **String** | File name of the uploaded attachment, including the extension. Use the attachmentName returned by the Attachment API. |  [optional] |
|**source** | [**SourceEnum**](#SourceEnum) | Source of the attachment: CUSTOMER if provided by the customer, or EQUINIX if added by Equinix. |  [optional] |



## Enum: SourceEnum

| Name | Value |
|---- | -----|
| CUSTOMER | &quot;CUSTOMER&quot; |
| EQUINIX | &quot;EQUINIX&quot; |



