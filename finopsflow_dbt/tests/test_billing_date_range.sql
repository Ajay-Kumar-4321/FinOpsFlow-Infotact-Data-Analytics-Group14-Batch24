SELECT *
FROM {{ ref('stg_cloud_billing') }}
WHERE BillingDate < DATE '2025-01-01'
   OR BillingDate > DATE '2025-12-31'