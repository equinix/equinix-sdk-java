

# MeteredPower

message data

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**streamId** | **String** | unique message id |  |
|**ibx** | **String** | ibx |  |
|**asset** | [**MeteredPowerAssetDetails**](MeteredPowerAssetDetails.md) |  |  |
|**cage** | **String** | cage |  [optional] |
|**cageSerialNo** | **String** | cage serial number |  [optional] |
|**accountNumber** | **String** | account number |  [optional] |
|**tag** | [**MeteredPowerTagDetails**](MeteredPowerTagDetails.md) |  |  |
|**reading** | [**MeteredPowerValueWithUnit**](MeteredPowerValueWithUnit.md) |  |  |
|**readingTime** | **String** | message reading time |  [optional] |
|**dataQuality** | **String** | data quality - Good | Bad | Uncertain |  [optional] |



