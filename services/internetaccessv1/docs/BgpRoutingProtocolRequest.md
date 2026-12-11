

# BgpRoutingProtocolRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**customerAsnRange** | [**CustomerAsnRangeEnum**](#CustomerAsnRangeEnum) | Customer Autonomous System Number range |  [optional] |
|**customerAsn** | **Long** | Customer Autonomous System Number. The eligible ASN range is: 1 - 64495 or 65536 - 4199999999.  |  [optional] |
|**bgpAuthKey** | **String** | BGP authentication key  |  [optional] |
|**exportPolicy** | [**ExportPolicyEnum**](#ExportPolicyEnum) | Denotes which routes should be advertised to the internet  |  |
|**ipv4** | [**RoutingProtocolIpv4Request**](RoutingProtocolIpv4Request.md) |  |  [optional] |
|**ipv6** | [**RoutingProtocolIpv6Request**](RoutingProtocolIpv6Request.md) |  |  [optional] |



## Enum: CustomerAsnRangeEnum

| Name | Value |
|---- | -----|
| _16 | &quot;BITS_16&quot; |
| _32 | &quot;BITS_32&quot; |



## Enum: ExportPolicyEnum

| Name | Value |
|---- | -----|
| FULL | &quot;FULL&quot; |
| DEFAULT | &quot;DEFAULT&quot; |
| FULL_DEFAULT | &quot;FULL_DEFAULT&quot; |
| PARTIAL | &quot;PARTIAL&quot; |



