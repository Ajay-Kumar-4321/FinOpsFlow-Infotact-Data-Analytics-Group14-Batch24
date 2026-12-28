WITH daily_cost AS (

    SELECT
        BillingDate,
        SUM(EffectiveCost) AS SharedCloudCost

    FROM {{ ref('stg_cloud_billing') }}

    WHERE ServiceCategory IN ('Compute', 'Databases')
      AND BillingCurrency = 'USD'

    GROUP BY BillingDate

),

daily_usage AS (

    SELECT
        *,
        SUM(ActiveUsers) OVER (
            PARTITION BY UsageDate
        ) AS TotalDailyUsers

    FROM {{ ref('int_daily_business_usage') }}

)

SELECT
    u.UsageDate,
    u.SubscriptionType,
    u.Customers,
    u.ActiveUsers,
    u.Transactions,
    u.EstimatedRevenue,
    u.TotalDailyUsers,

    COALESCE(c.SharedCloudCost, 0) AS SharedCloudCost,

    ROUND(
        u.ActiveUsers * 1.0 /
        NULLIF(u.TotalDailyUsers, 0),
        8
    ) AS AllocationShare,

    ROUND(
        COALESCE(c.SharedCloudCost, 0)
        * u.ActiveUsers /
        NULLIF(u.TotalDailyUsers, 0),
        8
    ) AS AllocatedCloudCost

FROM daily_usage u

LEFT JOIN daily_cost c
    ON u.UsageDate = c.BillingDate