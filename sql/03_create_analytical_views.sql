USE FinOpsFlow;


CREATE OR ALTER VIEW dbo.vw_ProviderCost
AS
SELECT
    CloudProvider,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS TotalCost,
    AVG(CostAmount) AS AverageCost,
    MIN(CostAmount) AS MinimumCost,
    MAX(CostAmount) AS MaximumCost
FROM dbo.CloudBilling
GROUP BY CloudProvider, Currency;

SELECT *
FROM dbo.vw_ProviderCost
ORDER BY TotalCost DESC;

CREATE OR ALTER VIEW dbo.vw_ServiceCost
AS
SELECT
    CloudProvider,
    ServiceCategory,
    ServiceName,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS TotalCost,
    AVG(CostAmount) AS AverageCost
FROM dbo.CloudBilling
GROUP BY
    CloudProvider,
    ServiceCategory,
    ServiceName,
    Currency;

SELECT *FROM dbo.vw_ServiceCost
ORDER BY TotalCost DESC;

CREATE OR ALTER VIEW dbo.vw_CategoryCost
AS
SELECT
    ServiceCategory,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS TotalCost,
    AVG(CostAmount) AS AverageCost
FROM dbo.CloudBilling
GROUP BY ServiceCategory, Currency;


SELECT * FROM dbo.vw_CategoryCost
ORDER BY TotalCost DESC;

CREATE OR ALTER VIEW dbo.vw_DepartmentCost
AS
SELECT
    CostCenter AS Department,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS TotalCost,
    AVG(CostAmount) AS AverageCost
FROM dbo.CloudBilling
GROUP BY CostCenter, Currency;

SELECT *
FROM dbo.vw_DepartmentCost
ORDER BY TotalCost DESC;

CREATE OR ALTER VIEW dbo.vw_RegionCost
AS
SELECT
    CloudProvider,
    Region,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS TotalCost,
    AVG(CostAmount) AS AverageCost
FROM dbo.CloudBilling
GROUP BY CloudProvider, Region, Currency;

SELECT *
FROM dbo.vw_RegionCost
ORDER BY TotalCost DESC;

CREATE OR ALTER VIEW dbo.vw_EnvironmentCost
AS
SELECT
    Environment,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS TotalCost,
    AVG(CostAmount) AS AverageCost
FROM dbo.CloudBilling
GROUP BY Environment, Currency;

SELECT * FROM dbo.vw_EnvironmentCost
ORDER BY TotalCost DESC;

CREATE OR ALTER VIEW dbo.vw_DailyCloudCost
AS
SELECT
    BillingDate,
    CloudProvider,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS DailyCost
FROM dbo.CloudBilling
GROUP BY
    BillingDate,
    CloudProvider,
    Currency;

SELECT TOP 10 *
FROM dbo.vw_DailyCloudCost
ORDER BY BillingDate, CloudProvider;

CREATE OR ALTER VIEW dbo.vw_MonthlyCloudCost
AS
SELECT
    YEAR(BillingDate) AS BillingYear,
    MONTH(BillingDate) AS BillingMonth,
    DATEFROMPARTS(
        YEAR(BillingDate),
        MONTH(BillingDate),
        1
    ) AS MonthStart,
    CloudProvider,
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    SUM(CostAmount) AS MonthlyCost
FROM dbo.CloudBilling
GROUP BY
    YEAR(BillingDate),
    MONTH(BillingDate),
    CloudProvider,
    Currency;

SELECT *
FROM dbo.vw_MonthlyCloudCost
ORDER BY MonthStart, CloudProvider;

SELECT DATEFROMPARTS(2025, 3, 1);

CREATE OR ALTER VIEW dbo.vw_DailyBusinessUsage
AS
SELECT
    UsageDate,
    COUNT(DISTINCT CustomerID) AS TotalCustomers,
    SUM(CAST(ActiveUsers AS BIGINT)) AS TotalActiveUsers,
    SUM(CAST(Transactions AS BIGINT)) AS TotalTransactions,
    SUM(EstimatedDailyRevenue) AS TotalEstimatedRevenue
FROM dbo.BusinessUsage
GROUP BY UsageDate;

SELECT TOP 10 * FROM dbo.vw_DailyBusinessUsage
ORDER BY UsageDate;

SELECT
    SCHEMA_NAME(schema_id) AS SchemaName,
    name AS ViewName
FROM sys.views
WHERE schema_id = SCHEMA_ID('dbo')
ORDER BY name;