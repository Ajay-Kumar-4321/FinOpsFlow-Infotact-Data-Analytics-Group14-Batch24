WITH validation AS (

    SELECT

        (
            SELECT SUM(EffectiveCost)
            FROM {{ source(
                'cloud_billing',
                'fact_unified_focus_billing'
            ) }}
        ) AS SourceCost,

        (
            SELECT SUM(EffectiveCost)
            FROM {{ ref('stg_cloud_billing') }}
        ) AS StagingCost,

        (
            SELECT SUM(TotalEffectiveCost)
            FROM {{ ref('int_daily_cloud_cost') }}
        ) AS IntermediateCost,

        (
            SELECT SUM(TotalEffectiveCost)
            FROM {{ ref('mart_daily_cloud_cost') }}
        ) AS DailyCost,

        (
            SELECT SUM(TotalEffectiveCost)
            FROM {{ ref('mart_account_cloud_cost') }}
        ) AS AccountCost,

        (
            SELECT SUM(TotalEffectiveCost)
            FROM {{ ref('mart_service_category_cost') }}
        ) AS CategoryCost

)

SELECT *
FROM validation

WHERE SourceCost IS NULL
   OR SourceCost IS DISTINCT FROM StagingCost
   OR SourceCost IS DISTINCT FROM IntermediateCost
   OR SourceCost IS DISTINCT FROM DailyCost
   OR SourceCost IS DISTINCT FROM AccountCost
   OR SourceCost IS DISTINCT FROM CategoryCost