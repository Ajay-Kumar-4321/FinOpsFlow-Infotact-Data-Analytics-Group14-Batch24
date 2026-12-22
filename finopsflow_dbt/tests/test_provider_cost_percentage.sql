SELECT

    ProviderName,
    BillingCurrency,

    SUM(ProviderCostPercentage)
        AS TotalPercentage

FROM {{ ref('mart_service_category_cost') }}

GROUP BY
    ProviderName,
    BillingCurrency

HAVING ABS(
    SUM(ProviderCostPercentage) - 100
) > 0.03