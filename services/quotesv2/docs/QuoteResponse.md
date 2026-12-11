

# QuoteResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**quoteId** | **String** | Equinix quote ID.  |  [optional] |
|**accountName** | **String** | Customer account name |  [optional] |
|**accountNumber** | **String** | Customer account number |  [optional] |
|**quoteRequestType** | [**QuoteRequestTypeEnum**](#QuoteRequestTypeEnum) | The request type of the quote |  [optional] |
|**contacts** | [**List&lt;Contacts&gt;**](Contacts.md) | The related party(ies) that are associated to the quote. |  [optional] |
|**status** | [**StatusEnum**](#StatusEnum) | The current status of the quote |  [optional] |
|**createdDateTime** | **OffsetDateTime** | The quote created date and time in UTC timezone. |  [optional] |
|**updatedDateTime** | **OffsetDateTime** | The quote updated date and time in UTC timezone. |  [optional] |
|**expirationDateTime** | **OffsetDateTime** | The quote expiration date and time in UTC timezone. Quote will be invalid when &#x60;expirationDateTime&#x60; has passed. |  [optional] |
|**channel** | [**ChannelEnum**](#ChannelEnum) | The channel which quote was being requested. |  [optional] |
|**subChannel** | [**SubChannelEnum**](#SubChannelEnum) | The sub-channel which quote was being requested. |  [optional] |
|**customerReferenceId** | **String** | Customer Reference Number / External Reference Number |  [optional] |
|**agreementNumber** | **String** | Quote agreement number |  [optional] |
|**currencyCode** | [**CurrencyCodeEnum**](#CurrencyCodeEnum) | The quote currency code in ISO-4217 format |  [optional] |
|**termsOfUse** | [**List&lt;TermsOfUseDetails&gt;**](TermsOfUseDetails.md) | Terms and conditions of quote such as initial term, renewal period and non-renewal notice.  |  [optional] |
|**totalPricing** | [**List&lt;PricingDetails&gt;**](PricingDetails.md) | Pricing details of grand total price |  [optional] |
|**versionNumber** | **String** | Version number will be updated when quote is revised |  [optional] |
|**details** | [**List&lt;QuoteDetails&gt;**](QuoteDetails.md) | Quote details of line items |  [optional] |



## Enum: QuoteRequestTypeEnum

| Name | Value |
|---- | -----|
| NEW | &quot;NEW&quot; |
| AMENDMENT | &quot;AMENDMENT&quot; |
| PAPERWORK | &quot;PAPERWORK&quot; |
| REPLACEMENT_RENEWAL | &quot;REPLACEMENT_RENEWAL&quot; |
| TERMINATION | &quot;TERMINATION&quot; |
| MIGRATION | &quot;MIGRATION&quot; |



## Enum: StatusEnum

| Name | Value |
|---- | -----|
| SUBMITTED | &quot;SUBMITTED&quot; |
| APPROVED | &quot;APPROVED&quot; |



## Enum: ChannelEnum

| Name | Value |
|---- | -----|
| PORTAL | &quot;PORTAL&quot; |
| OFFLINE | &quot;OFFLINE&quot; |



## Enum: SubChannelEnum

| Name | Value |
|---- | -----|
| QUOTE | &quot;QUOTE&quot; |



## Enum: CurrencyCodeEnum

| Name | Value |
|---- | -----|
| AED | &quot;AED&quot; |
| AFN | &quot;AFN&quot; |
| ALL | &quot;ALL&quot; |
| AMD | &quot;AMD&quot; |
| ANG | &quot;ANG&quot; |
| AOA | &quot;AOA&quot; |
| ARS | &quot;ARS&quot; |
| AUD | &quot;AUD&quot; |
| AWG | &quot;AWG&quot; |
| AZN | &quot;AZN&quot; |
| BAM | &quot;BAM&quot; |
| BBD | &quot;BBD&quot; |
| BDT | &quot;BDT&quot; |
| BGN | &quot;BGN&quot; |
| BHD | &quot;BHD&quot; |
| BIF | &quot;BIF&quot; |
| BMD | &quot;BMD&quot; |
| BND | &quot;BND&quot; |
| BOB | &quot;BOB&quot; |
| BOV | &quot;BOV&quot; |
| BRL | &quot;BRL&quot; |
| BSD | &quot;BSD&quot; |
| BTN | &quot;BTN&quot; |
| BWP | &quot;BWP&quot; |
| BYN | &quot;BYN&quot; |
| BZD | &quot;BZD&quot; |
| CAD | &quot;CAD&quot; |
| CDF | &quot;CDF&quot; |
| CHE | &quot;CHE&quot; |
| CHF | &quot;CHF&quot; |
| CHW | &quot;CHW&quot; |
| CLF | &quot;CLF&quot; |
| CLP | &quot;CLP&quot; |
| CNY | &quot;CNY&quot; |
| COP | &quot;COP&quot; |
| COU | &quot;COU&quot; |
| CRC | &quot;CRC&quot; |
| CUC | &quot;CUC&quot; |
| CUP | &quot;CUP&quot; |
| CVE | &quot;CVE&quot; |
| CZK | &quot;CZK&quot; |
| DJF | &quot;DJF&quot; |
| DKK | &quot;DKK&quot; |
| DOP | &quot;DOP&quot; |
| DZD | &quot;DZD&quot; |
| EGP | &quot;EGP&quot; |
| ERN | &quot;ERN&quot; |
| ETB | &quot;ETB&quot; |
| EUR | &quot;EUR&quot; |
| FJD | &quot;FJD&quot; |
| FKP | &quot;FKP&quot; |
| GBP | &quot;GBP&quot; |
| GEL | &quot;GEL&quot; |
| GHS | &quot;GHS&quot; |
| GIP | &quot;GIP&quot; |
| GMD | &quot;GMD&quot; |
| GNF | &quot;GNF&quot; |
| GTQ | &quot;GTQ&quot; |
| GYD | &quot;GYD&quot; |
| HKD | &quot;HKD&quot; |
| HNL | &quot;HNL&quot; |
| HRK | &quot;HRK&quot; |
| HTG | &quot;HTG&quot; |
| HUF | &quot;HUF&quot; |
| IDR | &quot;IDR&quot; |
| ILS | &quot;ILS&quot; |
| INR | &quot;INR&quot; |
| IQD | &quot;IQD&quot; |
| IRR | &quot;IRR&quot; |
| ISK | &quot;ISK&quot; |
| JMD | &quot;JMD&quot; |
| JOD | &quot;JOD&quot; |
| JPY | &quot;JPY&quot; |
| KES | &quot;KES&quot; |
| KGS | &quot;KGS&quot; |
| KHR | &quot;KHR&quot; |
| KMF | &quot;KMF&quot; |
| KPW | &quot;KPW&quot; |
| KRW | &quot;KRW&quot; |
| KWD | &quot;KWD&quot; |
| KYD | &quot;KYD&quot; |
| KZT | &quot;KZT&quot; |
| LAK | &quot;LAK&quot; |
| LBP | &quot;LBP&quot; |
| LKR | &quot;LKR&quot; |
| LRD | &quot;LRD&quot; |
| LSL | &quot;LSL&quot; |
| LYD | &quot;LYD&quot; |
| MAD | &quot;MAD&quot; |
| MDL | &quot;MDL&quot; |
| MGA | &quot;MGA&quot; |
| MKD | &quot;MKD&quot; |
| MMK | &quot;MMK&quot; |
| MNT | &quot;MNT&quot; |
| MOP | &quot;MOP&quot; |
| MRU | &quot;MRU&quot; |
| MUR | &quot;MUR&quot; |
| MVR | &quot;MVR&quot; |
| MWK | &quot;MWK&quot; |
| MXN | &quot;MXN&quot; |
| MXV | &quot;MXV&quot; |
| MYR | &quot;MYR&quot; |
| MZN | &quot;MZN&quot; |
| NAD | &quot;NAD&quot; |
| NGN | &quot;NGN&quot; |
| NIO | &quot;NIO&quot; |
| NOK | &quot;NOK&quot; |
| NPR | &quot;NPR&quot; |
| NZD | &quot;NZD&quot; |
| OMR | &quot;OMR&quot; |
| PAB | &quot;PAB&quot; |
| PEN | &quot;PEN&quot; |
| PGK | &quot;PGK&quot; |
| PHP | &quot;PHP&quot; |
| PKR | &quot;PKR&quot; |
| PLN | &quot;PLN&quot; |
| PYG | &quot;PYG&quot; |
| QAR | &quot;QAR&quot; |
| RON | &quot;RON&quot; |
| RSD | &quot;RSD&quot; |
| RUB | &quot;RUB&quot; |
| RWF | &quot;RWF&quot; |
| SAR | &quot;SAR&quot; |
| SBD | &quot;SBD&quot; |
| SCR | &quot;SCR&quot; |
| SDG | &quot;SDG&quot; |
| SEK | &quot;SEK&quot; |
| SGD | &quot;SGD&quot; |
| SHP | &quot;SHP&quot; |
| SLL | &quot;SLL&quot; |
| SOS | &quot;SOS&quot; |
| SRD | &quot;SRD&quot; |
| SSP | &quot;SSP&quot; |
| STN | &quot;STN&quot; |
| SVC | &quot;SVC&quot; |
| SYP | &quot;SYP&quot; |
| SZL | &quot;SZL&quot; |
| THB | &quot;THB&quot; |
| TJS | &quot;TJS&quot; |
| TMT | &quot;TMT&quot; |
| TND | &quot;TND&quot; |
| TOP | &quot;TOP&quot; |
| TRY | &quot;TRY&quot; |
| TTD | &quot;TTD&quot; |
| TWD | &quot;TWD&quot; |
| TZS | &quot;TZS&quot; |
| UAH | &quot;UAH&quot; |
| UGX | &quot;UGX&quot; |
| USD | &quot;USD&quot; |
| USN | &quot;USN&quot; |
| UYI | &quot;UYI&quot; |
| UYU | &quot;UYU&quot; |
| UYW | &quot;UYW&quot; |
| UZS | &quot;UZS&quot; |
| VES | &quot;VES&quot; |
| VND | &quot;VND&quot; |
| VUV | &quot;VUV&quot; |
| WST | &quot;WST&quot; |
| XAF | &quot;XAF&quot; |
| XAG | &quot;XAG&quot; |
| XAU | &quot;XAU&quot; |
| XBA | &quot;XBA&quot; |
| XBB | &quot;XBB&quot; |
| XBC | &quot;XBC&quot; |
| XBD | &quot;XBD&quot; |
| XCD | &quot;XCD&quot; |
| XDR | &quot;XDR&quot; |
| XOF | &quot;XOF&quot; |
| XPD | &quot;XPD&quot; |
| XPF | &quot;XPF&quot; |
| XPT | &quot;XPT&quot; |
| XSU | &quot;XSU&quot; |
| XTS | &quot;XTS&quot; |
| XUA | &quot;XUA&quot; |
| XXX | &quot;XXX&quot; |
| YER | &quot;YER&quot; |
| ZAR | &quot;ZAR&quot; |
| ZMW | &quot;ZMW&quot; |
| ZWL | &quot;ZWL&quot; |



