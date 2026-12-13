
# Week 1 - DuckDB OLAP Setup

## Project
FinOpsFlow - Cloud Cost Intelligence & Unit Economics Engine

## Completed Tasks
1. Connected DuckDB using Python.
2. Read AWS billing Parquet file.
3. Retrieved AWS billing column details.
4. Calculated total AWS cloud cost.
5. Performed service-wise cost analysis.
6. Performed account-wise cost analysis.
7. Performed daily cost analysis.
8. Created four DuckDB views.

## DuckDB Views
- aws_billing
- aws_cost_by_service
- aws_cost_by_account
- aws_daily_cost

## Verification Results
- AWS billing rows: 1,000,000
- AWS accounts: 3
- Service-wise view: Verified
- Account-wise view: Verified
- Daily cost view: Verified

## Key Finding
AmazonEC2 has the highest AWS service cost
in the analyzed dataset.

## Tools Used
- Python
- DuckDB
- SQL
- Parquet
- VS Code
