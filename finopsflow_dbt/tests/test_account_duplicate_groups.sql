SELECT

    ProviderName,
    BillingAccountId,
    SubAccountId,
    BillingCurrency,

    COUNT(*) AS DuplicateCount

FROM {{ ref('mart_account_cloud_cost') }}

GROUP BY
    ProviderName,
    BillingAccountId,
    SubAccountId,
    BillingCurrency

HAVING COUNT(*) > 1