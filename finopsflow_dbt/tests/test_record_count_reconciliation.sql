WITH validation AS (

    SELECT

        (
            SELECT COUNT(*)
            FROM {{ source(
                'cloud_billing',
                'fact_unified_focus_billing'
            ) }}
        ) AS SourceRecords,

        (
            SELECT COUNT(*)
            FROM {{ ref('stg_cloud_billing') }}
        ) AS StagingRecords,

        (
            SELECT SUM(RecordCount)
            FROM {{ ref('int_daily_cloud_cost') }}
        ) AS IntermediateRecords,

        (
            SELECT SUM(RecordCount)
            FROM {{ ref('mart_daily_cloud_cost') }}
        ) AS DailyRecords,

        (
            SELECT SUM(RecordCount)
            FROM {{ ref('mart_account_cloud_cost') }}
        ) AS AccountRecords,

        (
            SELECT SUM(RecordCount)
            FROM {{ ref('mart_service_category_cost') }}
        ) AS CategoryRecords

)

SELECT *
FROM validation

WHERE SourceRecords IS DISTINCT FROM StagingRecords
   OR SourceRecords IS DISTINCT FROM IntermediateRecords
   OR SourceRecords IS DISTINCT FROM DailyRecords
   OR SourceRecords IS DISTINCT FROM AccountRecords
   OR SourceRecords IS DISTINCT FROM CategoryRecords
   OR SourceRecords <> 30000