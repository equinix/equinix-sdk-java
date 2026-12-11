

# PowerDataPayLoad


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**ibx** | **String** | ibx code |  [optional] |
|**accountNo** | **String** | customer account number |  [optional] |
|**levelType** | [**LevelTypeEnum**](#LevelTypeEnum) | power hierarchy node levelType linked to the power data |  [optional] |
|**levelValue** | **String** | power hierarchy node levelValue linked to the power data |  [optional] |
|**isAlarm** | **String** | returns boolean based on breakertip alarm |  [optional] |
|**kva** | **BigDecimal** | power consumption in kva |  [optional] |
|**amps** | **BigDecimal** | instantaneous current amp reading on circuits |  [optional] |
|**soldKva** | **BigDecimal** | maximum amp draw allowable on a circuit |  [optional] |
|**cabinetRating** | **BigDecimal** | Deprecated, returns null. |  [optional] |
|**contractualKva** | **BigDecimal** | The maximum power draw contractually allowable in a private cage. |  [optional] |
|**usableKva** | **BigDecimal** | maximum allowable draw of all installed primary circuits in the cabinet. Returned at cabinet and circuit levels. null otherwise. |  [optional] |
|**percentageKva** | **BigDecimal** | Calculated as kva / contractualKva at IBX and cage levels, and kva / usableKva at cabinet and circuit levels. |  [optional] |
|**comparisonData** | **Object** | Deprecated, returns null. |  [optional] |
|**peakKvaLastSevenDays** | **BigDecimal** | Deprecated, returns null. |  [optional] |
|**peakKvaLastSevenDaysPercentage** | **BigDecimal** | Deprecated, returns null. |  [optional] |
|**peakKvaLastSevenDaysContractualKva** | **BigDecimal** | Deprecated, returns null. |  [optional] |
|**peakKvaLastSevenDaysTime** | **Integer** | Deprecated, returns null. |  [optional] |
|**soldAmps** | **Integer** | circuit description when the levelType is circuit. Null otherwise. |  [optional] |
|**primaryKva** | **BigDecimal** | the sum of instantaneous power draw reading on all the primary circuits within the levelType. |  [optional] |
|**redundantKva** | **BigDecimal** | the sum of instantaneous power draw reading on all the redundant circuits within the levelType. |  [optional] |
|**kw** | **String** | measure of real power expressed in kilowatt applicable for ibxs that have capability of energy meter reading|value will be \&quot;NA\&quot; for AMER and APAC regions |  [optional] |
|**powerFactor** | **String** | The ratio between real power and apparent power in a circuit. Returned at circuit level only. null otherwise. |  [optional] |
|**readingTime** | **String** | date-time when the latest value was read in (epoc - milliseconds). |  [optional] |
|**lastUpdatedTime** | **String** | date-time when the latest value was updated (epoc - milliseconds). |  [optional] |
|**customerName** | **String** |  |  [optional] |



## Enum: LevelTypeEnum

| Name | Value |
|---- | -----|
| IBX | &quot;ibx&quot; |
| CAGE | &quot;cage&quot; |
| CABINET | &quot;cabinet&quot; |
| CIRCUIT | &quot;circuit&quot; |



