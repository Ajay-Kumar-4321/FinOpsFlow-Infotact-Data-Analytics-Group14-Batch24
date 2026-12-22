SELECT

    BillingDate,
    ProviderName,
    BillingAccountId,
    SubAccountId,
    ServiceCategory,
    BillingCurrency,

    COUNT(*) AS DuplicateCount

FROM {{ ref('mart_daily_cloud_cost') }}

GROUP BY
    BillingDate,
    ProviderName,
    BillingAccountId,
    SubAccountId,
    ServiceCategory,
    BillingCurrency

HAVING COUNT(*) > 1