

# Event


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**notificationNumber** | **String** | Notification reference number. |  |
|**category** | **Category** |  |  [optional] |
|**type** | **Type** |  |  |
|**productTypes** | **List&lt;ProductType&gt;** | Product types associated with the given order notification. |  [optional] |
|**ibxs** | **List&lt;String&gt;** | IBX(s) associated with the notification. |  [optional] |
|**createdDateTime** | **OffsetDateTime** | Time when the notification was sent. |  [optional] |
|**summary** | **String** | Notification summary. |  |
|**status** | **Status** |  |  [optional] |
|**contacts** | [**List&lt;NotificationContact&gt;**](NotificationContact.md) | Notification recipient list, if any. |  [optional] |
|**additionalInfo** | [**List&lt;AdditionalInfo&gt;**](AdditionalInfo.md) | Additional info, if any. Available fields: SUPPORT_PLAN_PERCENTAGE, ACCOUNT_NAME, ACCOUNT_NUMBER, START_DATETIME, END_DATETIME, PRIORITY, IS_GLOBAL_NOTIFICATION |  [optional] |



