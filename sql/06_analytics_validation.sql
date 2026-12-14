use FinOpsFlow;

SELECT 'Original Table' AS Source,
       SUM(CostAmount) AS TotalCost
FROM dbo.CloudBilling

UNION ALL

SELECT 'Provider View', SUM(TotalCost)
FROM dbo.vw_ProviderCost

UNION ALL

SELECT 'Service View', SUM(TotalCost)
FROM dbo.vw_ServiceCost

UNION ALL

SELECT 'Category View', SUM(TotalCost)
FROM dbo.vw_CategoryCost

UNION ALL

SELECT 'Department View', SUM(TotalCost)
FROM dbo.vw_DepartmentCost

UNION ALL

SELECT 'Region View', SUM(TotalCost)
FROM dbo.vw_RegionCost

UNION ALL

SELECT 'Environment View', SUM(TotalCost)
FROM dbo.vw_EnvironmentCost

UNION ALL

SELECT 'Daily View', SUM(DailyCost)
FROM dbo.vw_DailyCloudCost

UNION ALL

SELECT 'Monthly View', SUM(MonthlyCost)
FROM dbo.vw_MonthlyCloudCost;

SELECT 'Original Table' AS Source,
       COUNT_BIG(*) AS TotalRecords
FROM dbo.CloudBilling

UNION ALL

SELECT 'Provider View', SUM(TotalBillingRecords)
FROM dbo.vw_ProviderCost

UNION ALL

SELECT 'Service View', SUM(TotalBillingRecords)
FROM dbo.vw_ServiceCost

UNION ALL

SELECT 'Daily View', SUM(TotalBillingRecords)
FROM dbo.vw_DailyCloudCost

UNION ALL

SELECT 'Monthly View', SUM(TotalBillingRecords)
FROM dbo.vw_MonthlyCloudCost;


SELECT
    MIN(BillingDate) AS StartDate,
    MAX(BillingDate) AS EndDate,
    COUNT(DISTINCT BillingDate) AS TotalDays,
    DATEDIFF(
        DAY,
        MIN(BillingDate),
        MAX(BillingDate)
    ) + 1 - COUNT(DISTINCT BillingDate)
    AS MissingDays
FROM dbo.CloudBilling;

WITH ProviderContribution AS
(
    SELECT
        CloudProvider,
        Currency,
        TotalCost * 100.0 /
        NULLIF(
            SUM(TotalCost) OVER(
                PARTITION BY Currency
            ),
            0
        ) AS CostPercentage
    FROM dbo.vw_ProviderCost
)
SELECT
    Currency,
    ROUND(SUM(CostPercentage), 2)
        AS TotalPercentage
FROM ProviderContribution
GROUP BY Currency;


SELECT
    'Original Table' AS Source,
    SUM(CAST(ActiveUsers AS BIGINT)) AS ActiveUsers,
    SUM(CAST(Transactions AS BIGINT)) AS Transactions,
    SUM(EstimatedDailyRevenue) AS EstimatedRevenue
FROM dbo.BusinessUsage

UNION ALL

SELECT
    'Daily Business Usage View',
    SUM(TotalActiveUsers),
    SUM(TotalTransactions),
    SUM(TotalEstimatedRevenue)
FROM dbo.vw_DailyBusinessUsage;

SELECT
    'Cloud Billing Record Count' AS ValidationTest,
    CASE
        WHEN COUNT_BIG(*) = 30000
        THEN 'PASS'
        ELSE 'FAIL'
    END AS Status
FROM dbo.CloudBilling

UNION ALL

SELECT
    'Business Usage Record Count',
    CASE
        WHEN COUNT_BIG(*) = 9869
        THEN 'PASS'
        ELSE 'FAIL'
    END
FROM dbo.BusinessUsage

UNION ALL

SELECT
    'Total Cloud Expenditure',
    CASE
        WHEN ROUND(SUM(CostAmount), 2) = 2194092.16
        THEN 'PASS'
        ELSE 'FAIL'
    END
FROM dbo.CloudBilling

UNION ALL

SELECT
    'Cloud Provider Count',
    CASE
        WHEN COUNT(DISTINCT CloudProvider) = 3
        THEN 'PASS'
        ELSE 'FAIL'
    END
FROM dbo.CloudBilling

UNION ALL

SELECT
    'Negative Cloud Costs',
    CASE
        WHEN COUNT(*) = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END
FROM dbo.CloudBilling
WHERE CostAmount < 0

UNION ALL

SELECT
    'Unique Customer Count',
    CASE
        WHEN COUNT(DISTINCT CustomerID) = 1000
        THEN 'PASS'
        ELSE 'FAIL'
    END
FROM dbo.BusinessUsage

UNION ALL

SELECT
    'Billing Date Coverage',
    CASE
        WHEN COUNT(DISTINCT BillingDate) = 365
        AND MIN(BillingDate) = '20250101'
        AND MAX(BillingDate) = '20251231'
        THEN 'PASS'
        ELSE 'FAIL'
    END
FROM dbo.CloudBilling

UNION ALL

SELECT
    'Business Transaction Count',
    CASE
        WHEN SUM(CAST(Transactions AS BIGINT)) = 506748
        THEN 'PASS'
        ELSE 'FAIL'
    END
FROM dbo.BusinessUsage

UNION ALL

SELECT
    'Provider Cost Reconciliation',
    CASE
        WHEN
            (SELECT SUM(CostAmount)
             FROM dbo.CloudBilling)
            =
            (SELECT SUM(TotalCost)
             FROM dbo.vw_ProviderCost)
        THEN 'PASS'
        ELSE 'FAIL'
    END

UNION ALL

SELECT
    'Monthly Cost Reconciliation',
    CASE
        WHEN
            (SELECT SUM(CostAmount)
             FROM dbo.CloudBilling)
            =
            (SELECT SUM(MonthlyCost)
             FROM dbo.vw_MonthlyCloudCost)
        THEN 'PASS'
        ELSE 'FAIL'
    END;