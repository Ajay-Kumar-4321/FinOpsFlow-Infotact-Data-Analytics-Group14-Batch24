WITH billing_data AS (

    SELECT *
    FROM {{ ref('stg_cloud_billing') }}

),

daily_aggregation AS (

    SELECT

        BillingDate,

        ProviderName,

        BillingAccountId,

        SubAccountId,

        ServiceCategory,

        BillingCurrency,

        COUNT(*) AS RecordCount,

        COUNT(DISTINCT ResourceId)
            AS UniqueResources,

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
        BillingDate,
        ProviderName,
        BillingAccountId,
        SubAccountId,
        ServiceCategory,
        BillingCurrency

)

SELECT *
FROM daily_aggregation