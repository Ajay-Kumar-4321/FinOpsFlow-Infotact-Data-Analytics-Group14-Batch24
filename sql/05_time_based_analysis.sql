use FinOpsFlow;

SELECT
    BillingDate,
    Currency,
    ROUND(SUM(DailyCost), 2) AS TotalDailyCost
FROM dbo.vw_DailyCloudCost
GROUP BY BillingDate, Currency
ORDER BY BillingDate;

SELECT
    MonthStart,
    Currency,
    ROUND(SUM(MonthlyCost), 2) AS TotalMonthlyCost
FROM dbo.vw_MonthlyCloudCost
GROUP BY MonthStart, Currency
ORDER BY MonthStart;

SELECT
    YEAR(BillingDate) AS BillingYear,
    DATEPART(QUARTER, BillingDate) AS BillingQuarter,
    Currency,
    ROUND(SUM(CostAmount), 2) AS QuarterlyCost
FROM dbo.CloudBilling
GROUP BY
    YEAR(BillingDate),
    DATEPART(QUARTER, BillingDate),
    Currency
ORDER BY BillingYear, BillingQuarter;

SELECT TOP 10
    BillingDate,
    ROUND(SUM(DailyCost), 2) AS TotalDailyCost
FROM dbo.vw_DailyCloudCost
WHERE Currency = 'USD'
GROUP BY BillingDate
ORDER BY TotalDailyCost DESC;

WITH MonthlySummary AS
(
    SELECT
        MonthStart,
        Currency,
        SUM(MonthlyCost) AS TotalMonthlyCost
    FROM dbo.vw_MonthlyCloudCost
    GROUP BY MonthStart, Currency
)
SELECT
    MonthStart,
    Currency,
    ROUND(TotalMonthlyCost, 2) AS MonthlyCost,
    ROUND(
        SUM(TotalMonthlyCost) OVER(
            PARTITION BY Currency
            ORDER BY MonthStart
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS CumulativeCost
FROM MonthlySummary
ORDER BY MonthStart;

WITH MonthlySummary AS
(
    SELECT
        MonthStart,
        Currency,
        SUM(MonthlyCost) AS TotalMonthlyCost
    FROM dbo.vw_MonthlyCloudCost
    GROUP BY MonthStart, Currency
),
PreviousMonth AS
(
    SELECT
        MonthStart,
        Currency,
        TotalMonthlyCost,
        LAG(TotalMonthlyCost) OVER(
            PARTITION BY Currency
            ORDER BY MonthStart
        ) AS PreviousMonthCost
    FROM MonthlySummary
)
SELECT
    MonthStart,
    Currency,
    ROUND(TotalMonthlyCost, 2) AS CurrentMonthCost,
    ROUND(PreviousMonthCost, 2) AS PreviousMonthCost,
    ROUND(
        (TotalMonthlyCost - PreviousMonthCost)
        * 100.0 / NULLIF(PreviousMonthCost, 0),
        2
    ) AS MoMGrowthPercentage
FROM PreviousMonth
ORDER BY MonthStart;

WITH DailySummary AS
(
    SELECT
        BillingDate,
        Currency,
        SUM(DailyCost) AS TotalDailyCost
    FROM dbo.vw_DailyCloudCost
    GROUP BY BillingDate, Currency
)
SELECT
    BillingDate,
    Currency,
    ROUND(TotalDailyCost, 2) AS DailyCost,
    ROUND(
        AVG(TotalDailyCost) OVER(
            PARTITION BY Currency
            ORDER BY BillingDate
            ROWS BETWEEN 6 PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS SevenDayMovingAverage
FROM DailySummary
ORDER BY BillingDate;

WITH RankedMonths AS
(
    SELECT
        CloudProvider,
        MonthStart,
        Currency,
        MonthlyCost,
        DENSE_RANK() OVER(
            PARTITION BY CloudProvider, Currency
            ORDER BY MonthlyCost DESC
        ) AS CostRank
    FROM dbo.vw_MonthlyCloudCost
)
SELECT
    CloudProvider,
    MonthStart,
    Currency,
    ROUND(MonthlyCost, 2) AS MonthlyCost
FROM RankedMonths
WHERE CostRank = 1
ORDER BY CloudProvider;