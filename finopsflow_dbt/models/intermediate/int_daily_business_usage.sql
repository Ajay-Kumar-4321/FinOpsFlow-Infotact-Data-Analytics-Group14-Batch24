SELECT
    CAST(UsageDate AS DATE) AS UsageDate,
    SubscriptionType,
    COUNT(DISTINCT CustomerID) AS Customers,
    SUM(ActiveUsers) AS ActiveUsers,
    SUM(Transactions) AS Transactions,
    SUM(EstimatedDailyRevenue) AS EstimatedRevenue

FROM {{ source('business_usage', 'fact_business_usage') }}

GROUP BY 1, 2