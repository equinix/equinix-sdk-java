

# IbxLocationCondition

A condition that limits permissible actions according to location, by Metro, IBX, or cage.   The values supplied in this condition are OR'd together: matching any one supplied attribute   is sufficient to allow the action.    Each condition is compared with the action's attribute; if the action doesn't   provide a value, the condition is compared with the target resource's attribute.   If neither source provides the attribute, that condition contributes no restriction.    Location values that broadly cover more specific ones are not accepted. For example:   - If metroCodes contains 'NY', then ibxIds must not contain 'NY5'     (since NY already includes all IBXs in New York)   - If ibxIds contains 'NY5', then cageIds must not contain 'NY5:ABC123'     (since NY5 already includes all cages in that IBX)

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**metroCodes** | **Set&lt;String&gt;** |  |  [optional] |
|**ibxIds** | **Set&lt;String&gt;** |  |  [optional] |
|**cageIds** | **Set&lt;String&gt;** |  |  [optional] |



