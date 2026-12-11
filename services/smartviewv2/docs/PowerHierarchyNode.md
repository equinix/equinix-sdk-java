

# PowerHierarchyNode


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**levelType** | [**LevelTypeEnum**](#LevelTypeEnum) | levelType indicates which level in the power hierarchy does the node belong to. |  [optional] |
|**levelValue** | **String** | ibx code, cage us id, cabinet us id, circuit number for levelType ibx, cage, cabinet, circuit resp. |  [optional] |
|**label** | **String** | ibx code, cage unique space id, cabinet unique space id, circuit label for levelType ibx, cage, cabinet, circuit resp. |  [optional] |
|**children** | [**List&lt;PowerHierarchyNode&gt;**](PowerHierarchyNode.md) | ibx, cage, cabinet nodes can have cage, cabinet and circuit, circuit nodes as children respectively. Circuit nodes have no children. |  [optional] |



## Enum: LevelTypeEnum

| Name | Value |
|---- | -----|
| IBX | &quot;ibx&quot; |
| CAGE | &quot;cage&quot; |
| CABINET | &quot;cabinet&quot; |
| CIRCUIT | &quot;circuit&quot; |



