use FinOpsFlow;

SELECT DB_NAME() AS CurrentDatabase;

CREATE TABLE CloudBilling
(
    BillingID BIGINT IDENTITY(1,1) PRIMARY KEY,
    BillingDate DATE NOT NULL,
    CloudProvider VARCHAR(20) NOT NULL,
    AccountID VARCHAR(50) NOT NULL,
    ServiceName VARCHAR(100) NOT NULL,
    ResourceID VARCHAR(100) NOT NULL,
    Region VARCHAR(50) NOT NULL,
    UsageQuantity DECIMAL(18,2) NOT NULL,
    UsageUnit VARCHAR(30) NOT NULL,
    UnitPrice DECIMAL(18,8) NOT NULL,
    CostAmount DECIMAL(18,8) NOT NULL,
    Currency CHAR(3) NOT NULL,
    Environment VARCHAR(30) NOT NULL,
    CostCenter VARCHAR(50) NOT NULL,
    ServiceCategory VARCHAR(50) NOT NULL
);

CREATE TABLE BusinessUsage
(
    UsageID BIGINT IDENTITY(1,1) PRIMARY KEY,
    UsageDate DATE NOT NULL,
    CustomerID VARCHAR(30) NOT NULL,
    SubscriptionType VARCHAR(20) NOT NULL,
    ActiveUsers INT NOT NULL,
    Transactions INT NOT NULL,
    MonthlySubscriptionPrice DECIMAL(18,2) NOT NULL,
    EstimatedDailyRevenue DECIMAL(18,4) NOT NULL,

    CONSTRAINT UQ_CustomerDate
        UNIQUE (CustomerID, UsageDate)
);

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

EXEC sp_help 'dbo.CloudBilling';

EXEC sp_help 'dbo.BusinessUsage';

SELECT COUNT(*) AS CloudBillingRecords
FROM dbo.CloudBilling;

SELECT COUNT(*) AS BusinessUsageRecords
FROM dbo.BusinessUsage;

USE FinOpsFlow;
GO

SELECT
    @@SERVERNAME AS ServerName,
    DB_NAME() AS DatabaseName,
    SYSTEM_USER AS LoginName;

	USE FinOpsFlow;
GO

SELECT COUNT(*) AS CloudBillingRecords
FROM dbo.CloudBilling;

SELECT COUNT(*) AS BusinessUsageRecords
FROM dbo.BusinessUsage;

