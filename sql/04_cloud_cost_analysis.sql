use FinOpsFlow;

SELECT
    Currency,
    COUNT_BIG(*) AS TotalBillingRecords,
    COUNT(DISTINCT CloudProvider) AS TotalProviders,
    COUNT(DISTINCT ServiceName) AS TotalServices,
    ROUND(SUM(CostAmount), 2) AS TotalCloudCost,
    ROUND(AVG(CostAmount), 2) AS AverageBillingCost,
    ROUND(MAX(CostAmount), 2) AS HighestBillingCost
FROM dbo.CloudBilling
GROUP BY Currency;

SELECT
    CloudProvider,
    Currency,
    ROUND(TotalCost, 2) AS TotalCost,
    ROUND(
        TotalCost * 100.0 /
        NULLIF(
            SUM(TotalCost) OVER(PARTITION BY Currency),
            0
        ),
        2
    ) AS CostPercentage
FROM dbo.vw_ProviderCost
ORDER BY TotalCost DESC;

SELECT TOP 5
    CloudProvider,
    ServiceName,
    ServiceCategory,
    TotalBillingRecords,
    ROUND(TotalCost, 2) AS TotalCost
FROM dbo.vw_ServiceCost
WHERE Currency = 'USD'
ORDER BY TotalCost DESC;

SELECT
    ServiceCategory,
    Currency,
    ROUND(TotalCost, 2) AS TotalCost,
    DENSE_RANK() OVER(
        PARTITION BY Currency
        ORDER BY TotalCost DESC
    ) AS CostRank
FROM dbo.vw_CategoryCost
ORDER BY Currency, CostRank;

SELECT
    Department,
    Currency,
    ROUND(TotalCost, 2) AS TotalCost,
    ROUND(
        TotalCost * 100.0 /
        NULLIF(
            SUM(TotalCost) OVER(PARTITION BY Currency),
            0
        ),
        2
    ) AS CostPercentage
FROM dbo.vw_DepartmentCost
ORDER BY TotalCost DESC;

SELECT TOP 10
    CloudProvider,
    Region,
    TotalBillingRecords,
    ROUND(TotalCost, 2) AS TotalCost,
    ROUND(AverageCost, 2) AS AverageCost
FROM dbo.vw_RegionCost
WHERE Currency = 'USD'
ORDER BY TotalCost DESC;

SELECT
    Environment,
    Currency,
    ROUND(TotalCost, 2) AS TotalCost,
    ROUND(
        TotalCost * 100.0 /
        NULLIF(
            SUM(TotalCost) OVER(PARTITION BY Currency),
            0
        ),
        2
    ) AS CostPercentage
FROM dbo.vw_EnvironmentCost
ORDER BY TotalCost DESC;

SELECT
    Currency,
    ROUND(SUM(TotalCost), 2) AS NonProductionCost
FROM dbo.vw_EnvironmentCost
WHERE Environment IN ('Development', 'Testing')
GROUP BY Currency;

WITH RankedServices AS
(
    SELECT
        CloudProvider,
        ServiceName,
        Currency,
        TotalCost,
        DENSE_RANK() OVER(
            PARTITION BY CloudProvider, Currency
            ORDER BY TotalCost DESC
        ) AS ServiceRank
    FROM dbo.vw_ServiceCost
)
SELECT
    CloudProvider,
    ServiceName,
    Currency,
    ROUND(TotalCost, 2) AS TotalCost,
    ServiceRank
FROM RankedServices
WHERE ServiceRank <= 3
ORDER BY CloudProvider, Currency, ServiceRank;