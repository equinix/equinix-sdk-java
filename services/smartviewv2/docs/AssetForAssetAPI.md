

# AssetForAssetAPI


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**assetId** | [**AssetIdEnum**](#AssetIdEnum) | asset id for the asset |  [optional] |
|**ibx** | [**IbxEnum**](#IbxEnum) | ibx code for the ibx in which the asset it present |  [optional] |
|**alarmStatus** | [**AlarmStatusEnum**](#AlarmStatusEnum) | alarm status for the asset |  [optional] |
|**resiliencyStatus** | [**ResiliencyStatusEnum**](#ResiliencyStatusEnum) | resiliency status for the asset |  [optional] |
|**alarmLastTriggeredTime** | **String** | datetime when the latest alarm on the asset was triggered |  [optional] |
|**alarmLastClearedTime** | **String** | datetime when the latest alarm on the asset was cleared |  [optional] |
|**primaryParentAsset** | [**PrimaryParentAssetEnum**](#PrimaryParentAssetEnum) | the primary parent of the current asset it can be multi-valued (provided via comma separated asset id) |  [optional] |
|**alternateParentAsset** | [**AlternateParentAssetEnum**](#AlternateParentAssetEnum) | the alternate parent of the current asset it can be multi-valued (provided via comma separated asset id) |  [optional] |



## Enum: AssetIdEnum

| Name | Value |
|---- | -----|
| LEAD_CHILLED_WATER_MANAGER | &quot;CH1.Lead Chilled Water Manager&quot; |
| CHILLER_6 | &quot;CH1.Chiller-6&quot; |



## Enum: IbxEnum

| Name | Value |
|---- | -----|
| CH1 | &quot;CH1&quot; |
| SG2 | &quot;SG2&quot; |



## Enum: AlarmStatusEnum

| Name | Value |
|---- | -----|
| NOT_OK | &quot;NOT OK&quot; |
| OK | &quot;OK&quot; |



## Enum: ResiliencyStatusEnum

| Name | Value |
|---- | -----|
| AS_DESIGNED | &quot;Resiliency as Designed&quot; |
| AT_FAULT | &quot;Resiliency at Fault&quot; |
| IN_MAINTENANCE | &quot;Resiliency in Maintenance&quot; |



## Enum: PrimaryParentAssetEnum

| Name | Value |
|---- | -----|
| _5_ | &quot;[CH1.UPS-5]&quot; |
| _5_CH1_UPS_6_ | &quot;[CH1.UPS-5,CH1.UPS-6]&quot; |



## Enum: AlternateParentAssetEnum

| Name | Value |
|---- | -----|
| _13_ | &quot;[CH1.UPS-13]&quot; |
| _13_CH1_UPS_14_ | &quot;[CH1.UPS-13,CH1.UPS-14]&quot; |



