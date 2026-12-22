WITH billing_data AS (

    SELECT *
    FROM {{ ref('stg_cloud_billing') }}

),

account_aggregation AS (

    SELECT

        ProviderName,

        BillingAccountId,

        SubAccountId,

        BillingCurrency,

        COUNT(*) AS RecordCount,

        COUNT(DISTINCT ResourceId)
            AS UniqueResources,

        COUNT(DISTINCT ServiceName)
            AS UniqueServices,

        COUNT(DISTINCT BillingDate)
            AS ActiveBillingDays,

        SUM(EffectiveCost)
            AS TotalEffectiveCost,

        SUM(BilledCost)
            AS TotalBilledCost,

        SUM(ListCost)
            AS TotalListCost,

        SUM(ContractedCost)
            AS TotalContractedCost,

        MIN(BillingDate)
            AS FirstBillingDate,

        MAX(BillingDate)
            AS LastBillingDate

    FROM billing_data

    GROUP BY
        ProviderName,
        BillingAccountId,
        SubAccountId,
        BillingCurrency

)

SELECT

    *,

    ROUND(
        TotalEffectiveCost
        / NULLIF(ActiveBillingDays, 0),
        2
    ) AS AverageDailyCost,

    ROUND(
        TotalEffectiveCost
        / NULLIF(UniqueResources, 0),
        2
    ) AS AverageCostPerResource,

    DENSE_RANK() OVER (
        PARTITION BY BillingCurrency
        ORDER BY TotalEffectiveCost DESC
    ) AS OverallCostRank,

    DENSE_RANK() OVER (
        PARTITION BY ProviderName, BillingCurrency
        ORDER BY TotalEffectiveCost DESC
    ) AS ProviderCostRank

FROM account_aggregation