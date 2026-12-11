-- FinOpsFlow Database Initialization

IF DB_ID('FinOpsFlow') IS NULL
BEGIN
    CREATE DATABASE FinOpsFlow;
END;
GO

USE FinOpsFlow;
GO

SELECT DB_NAME() AS CurrentDatabase;