

# Asset

Asset messages provide the latest readings for environmental, electrical, and mechanical assets within an IBX

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**accountNumber** | **String** |  |  |
|**ibx** | **Set&lt;String&gt;** |  |  |
|**assetClassification** | [**Set&lt;AssetClassificationEnum&gt;**](#Set&lt;AssetClassificationEnum&gt;) | Asset Classification value if specified, otherwise all allowable classifications |  [optional] |
|**assetId** | **Set&lt;String&gt;** |  |  [optional] |



## Enum: Set&lt;AssetClassificationEnum&gt;

| Name | Value |
|---- | -----|
| MECHANICAL | &quot;MECHANICAL&quot; |
| ENVIRONMENTAL | &quot;ENVIRONMENTAL&quot; |
| ELECTRICAL | &quot;ELECTRICAL&quot; |



