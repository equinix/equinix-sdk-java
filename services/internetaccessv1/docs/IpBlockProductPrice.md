

# IpBlockProductPrice

Configuration of the IP block to which the specified connections belong. An IP block is a set of sequential internet protocol (IP) addresses issued to a single entity, such as an internet service provider (ISP). Properties of this object can be used in search in form of JsonPointers, one of ipv4 or ipv6 is required.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**uuid** | **String** | Unique identifier assigned to the IP block. |  [optional] |
|**type** | **IpBlockType** |  |  |
|**location** | [**AssetLocation**](AssetLocation.md) |  |  |
|**ipv4** | [**CustomerIpBlock**](CustomerIpBlock.md) |  |  [optional] |
|**ipv6** | [**CustomerIpBlock**](CustomerIpBlock.md) |  |  [optional] |



