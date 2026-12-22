WITH daily_cost AS (

    SELECT *
    FROM {{ ref('int_daily_cloud_cost') }}

)

SELECT

    BillingDate,

    ProviderName,

    BillingAccountId,

    SubAccountId,

    ServiceCategory,

    BillingCurrency,

    RecordCount,

    UniqueResources,

    TotalEffectiveCost,

    TotalBilledCost,

    TotalListCost,

    TotalContractedCost,

    ROUND(
        TotalEffectiveCost
        / NULLIF(RecordCount, 0),
        8
    ) AS AverageCostPerRecord,

    ROUND(
        TotalEffectiveCost
        / NULLIF(UniqueResources, 0),
        8
    ) AS AverageCostPerResource

FROM daily_cost