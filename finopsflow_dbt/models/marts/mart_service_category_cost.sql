WITH billing_data AS (

    SELECT *
    FROM {{ ref('stg_cloud_billing') }}

),

category_aggregation AS (

    SELECT

        ProviderName,

        ServiceCategory,

        BillingCurrency,

        COUNT(*) AS RecordCount,

        COUNT(DISTINCT ResourceId)
            AS UniqueResources,

        COUNT(DISTINCT ServiceName)
            AS UniqueServices,

        COUNT(DISTINCT SubAccountId)
            AS UniqueAccounts,

        COUNT(DISTINCT BillingDate)
            AS ActiveBillingDays,

        SUM(EffectiveCost)
            AS TotalEffectiveCost,

        SUM(BilledCost)
            AS TotalBilledCost,

        SUM(ListCost)
            AS TotalListCost,

        SUM(ContractedCost)
            AS TotalContractedCost

    FROM billing_data

    GROUP BY
        ProviderName,
        ServiceCategory,
        BillingCurrency

)

SELECT

    *,

    ROUND(
        TotalEffectiveCost
        / NULLIF(UniqueResources, 0),
        2
    ) AS AverageCostPerResource,

    ROUND(
        TotalEffectiveCost
        / NULLIF(ActiveBillingDays, 0),
        2
    ) AS AverageDailyCost,

    ROUND(
        100.0 * TotalEffectiveCost
        / NULLIF(
            SUM(TotalEffectiveCost) OVER (
                PARTITION BY
                    ProviderName,
                    BillingCurrency
            ),
            0
        ),
        2
    ) AS ProviderCostPercentage,

    DENSE_RANK() OVER (
        PARTITION BY
            ProviderName,
            BillingCurrency
        ORDER BY TotalEffectiveCost DESC
    ) AS ProviderCategoryRank

FROM category_aggregation