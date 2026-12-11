

# TicketCodePagination

Pagination details for the ticket codes returned in `data`.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**total** | **Integer** | Total number of ticket codes matching the request across all pages. |  |
|**offset** | **Integer** | Zero-based index of the first item on the current page. |  |
|**limit** | **Integer** | Maximum number of items returned per page. |  |
|**next** | **String** | Relative URL of the next page. Omitted from the response when the current page is the last page. |  [optional] |
|**previous** | **String** | Relative URL of the previous page. Omitted from the response when the current page is the first page. |  [optional] |



