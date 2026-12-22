SELECT

    ProviderName,
    ServiceCategory,
    BillingCurrency,

    COUNT(*) AS DuplicateCount

FROM {{ ref('mart_service_category_cost') }}

GROUP BY
    ProviderName,
    ServiceCategory,
    BillingCurrency

HAVING COUNT(*) > 1