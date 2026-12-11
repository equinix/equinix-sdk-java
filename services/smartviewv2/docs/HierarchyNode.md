

# HierarchyNode


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**levelType** | [**LevelTypeEnum**](#LevelTypeEnum) | levelType indicates which level in the location hierarchy does the node belong to. |  [optional] |
|**levelValue** | **String** | ibx code, zone us id, cage us id, cabinet us id, sensor number for levelType ibx, zone, cage, cabinet, sensor resp. |  [optional] |
|**label** | **String** | ibx code, zone unique space id, cage unique space id, cabinet unique space id, sensor number for levelType ibx, zone, cage, cabinet, sensor resp. |  [optional] |
|**children** | [**List&lt;HierarchyNode&gt;**](HierarchyNode.md) | Nodes one level below this node, in the order ibx, zone, cage, cabinet, sensor. Sensor nodes have no children. |  [optional] |



## Enum: LevelTypeEnum

| Name | Value |
|---- | -----|
| IBX | &quot;ibx&quot; |
| ZONE | &quot;zone&quot; |
| CAGE | &quot;cage&quot; |
| CABINET | &quot;cabinet&quot; |
| SENSOR | &quot;sensor&quot; |



