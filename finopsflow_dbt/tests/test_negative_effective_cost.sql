SELECT *
FROM {{ ref('stg_cloud_billing') }}
WHERE EffectiveCost < 0