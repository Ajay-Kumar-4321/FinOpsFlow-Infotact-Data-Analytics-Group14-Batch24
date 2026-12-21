# FinOpsFlow - Multi-Cloud FOCUS Normalization

## 1. Overview

FinOpsFlow is a cloud cost intelligence and unit economics
engine designed to standardize heterogeneous cloud billing
datasets for analytical processing.

This module normalizes AWS, Azure and GCP billing data
into a common 30-column FOCUS-aligned prototype schema.

## 2. Technologies Used

- Python
- Pandas
- NumPy
- PyArrow
- Apache Parquet
- DuckDB
- Matplotlib
- Jupyter Notebook
- Git and GitHub

## 3. Dataset Summary

| Metric | Value |
|---|---:|
| AWS Records | 10,000 |
| Azure Records | 10,000 |
| GCP Records | 10,000 |
| Total Records | 30,000 |
| Schema Columns | 30 |
| Cloud Providers | 3 |
| Unique Services | 18 |
| Service Categories | 5 |
| Cost Centers | 4 |
| Billing Currency | USD |

## 4. Financial Reconciliation

| Provider | Effective Cost (USD) |
|---|---:|
| AWS | 798,648.24 |
| Azure | 961,199.44 |
| GCP | 434,244.47 |
| Total | 2,194,092.16 |

Financial difference at target precision:
0E-8

Totals are calculated before rounding to two decimal places.

## 5. Data Processing Pipeline

Raw Cloud Billing Data
    -> Provider Column Mapping
    -> Reusable FOCUS Normalizer
    -> Data Quality Validation
    -> Financial Reconciliation
    -> Unified Billing Dataset
    -> Parquet Storage
    -> DuckDB Analytical Engine

## 6. Storage Optimization

| Metric | Value |
|---|---:|
| CSV Size | 10.1608 MiB |
| Parquet Size | 1.7529 MiB |
| Storage Reduction | 82.75% |
| Compression Ratio | 5.80x |

Compression: Snappy

Row Group Size: 5,000 records

## 7. DuckDB Analytical Objects

- vw_unified_focus_billing
- fact_unified_focus_billing
- agg_focus_daily_cost
- agg_focus_monthly_cost
- agg_focus_service_cost
- vw_focus_cost_center

The existing one-million-record fact table is retained.

## 8. Query Performance

Fastest Method: Pre-Aggregated Table

Average Query Time:
0.002543 seconds

Speedup Against Parquet View:
10.78x

Benchmark Dataset: 30,000 normalized records

Benchmark Method: Two warm-up runs and ten measured runs
per query method.

## 9. Validation Summary

| Metric | Value |
|---|---:|
| Total Checks | 264 |
| Passed Checks | 264 |
| Failed Checks | 0 |
| Success Rate | 100.00% |

Checks are consolidated across nine validation reports.
Some validation checks overlap between stages.

## 10. Pricing Arithmetic Audit

No normalized pricing arithmetic mismatches

Detailed discrepancies are available in the reports folder.

## 11. Assumptions and Limitations

- Billing datasets are synthetic.
- The schema is a partial FOCUS v1.2-aligned prototype.
- Full FOCUS specification compliance is not established.
- Discounts, taxes, credits and commitments are not modeled.
- Billing account identifiers are synthetic.
- Source costs are preserved at eight decimal places.
- Pricing arithmetic discrepancies are documented separately.
- DuckDB Parquet views use local absolute paths.
- Generated datasets and database files must be recreated
  on each teammate's machine.
- The current benchmark does not establish performance
  over ten million records in ClickHouse.

## 12. Next Milestones

- Configure dbt transformation environment.
- Implement daily, account and service category models.
- Perform AWS EC2 and Azure VM normalization audit.
- Execute ten-million-record ClickHouse performance test.
- Implement business usage allocation.
- Develop unit economics metrics.
- Build analytical dashboards.

## 13. Conclusion

The multi-cloud normalization module establishes a common
analytical structure for AWS, Azure and GCP billing data,
with financial reconciliation, compressed Parquet storage
and DuckDB analytical aggregations.