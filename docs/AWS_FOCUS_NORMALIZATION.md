
# Day 8 - AWS FOCUS Normalization

## Project

FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine

## Objective

Transform proprietary AWS billing data into a
standardized FOCUS-aligned analytical dataset.

## Technologies Used

- Python
- Pandas
- PyArrow
- Parquet
- DuckDB
- Matplotlib

## Dataset Summary

| Metric | Value |
|---|---:|
| Raw Records | 10000 |
| Raw Columns | 12 |
| Normalized Records | 10000 |
| Normalized Columns | 30 |
| Cloud Services | 6 |
| Service Categories | 5 |

## Financial Reconciliation

| Metric | Value (USD) |
|---|---:|
| Original AWS Cost | 798648.24409656 |
| Normalized Effective Cost | 798648.24409656 |
| Parquet Effective Cost | 798648.24409656 |
| DuckDB Effective Cost | 798648.24409656 |
| Financial Difference | 0E-8 |

## Pricing Arithmetic Audit

- Exact Matches: 10000
- Mismatched Records: 0
- Net Difference: 0E-8
- Total Absolute Difference: 0E-8
- Maximum Record Difference: 0E-8

Source costs were preserved without forcing pricing
arithmetic to match.

## Storage Optimization

- CSV Size: 3.3427 MiB
- Parquet Size: 0.5935 MiB
- Storage Reduction: 82.25%
- Compression Ratio: 5.63x
- Compression Method: Snappy

## DuckDB Integration

Created the following analytical objects:

- vw_aws_focus_billing
- fact_aws_focus_billing
- agg_aws_daily_cost

Analytical dimensions:

- Month
- Service
- Service Category
- Account
- Cost Center
- Environment
- Region

## Query Performance

- Fastest Method: Pre-Aggregated Table
- Average Execution Time:
  0.002838 seconds
- Speedup: 7.27x
- Benchmark Dataset: 10,000 records

## Validation Results

| Metric | Result |
|---|---:|
| Total Tests | 112 |
| Passed Tests | 112 |
| Failed Tests | 0 |
| Success Rate | 100.00% |

## Limitations

- The billing dataset is synthetic.
- The 30-column schema is a FOCUS-aligned prototype,
  not a fully compliant FOCUS implementation.
- Billing accounts and certain pricing fields
  are based on documented synthetic assumptions.
- Pricing arithmetic discrepancies require review.
- DuckDB views must be recreated using local file paths.
- The 10-million-record ClickHouse benchmark is pending.
- dbt transformation models are pending.

## Next Phase

Normalize Azure billing data using the same target
schema and financial validation framework.
