

# Environmental

Environmental messages provide the latest temperature and humidity readings at the IBX and zone levels.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**accountNumber** | **String** |  |  |
|**ibx** | **Set&lt;String&gt;** |  |  |
|**level** | [**Set&lt;LevelEnum&gt;**](#Set&lt;LevelEnum&gt;) | This field is not required. If not provided in the request, subscription will include all environmental messages at the IBX, zone, and cage levels. If granularity is specified, at least one level must be provided. |  [optional] |



## Enum: Set&lt;LevelEnum&gt;

| Name | Value |
|---- | -----|
| ZONE | &quot;ZONE&quot; |
| IBX | &quot;IBX&quot; |
| CAGE | &quot;CAGE&quot; |



