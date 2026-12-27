# FinOpsFlow - Mid-Project Review

## Project Objective

Analyze multi-cloud billing data and provide meaningful
insights into cloud expenditure and unit economics.

## Technologies Used

- Python
- SQL Server
- Parquet
- DuckDB
- dbt
- Power BI (planned dashboard)

## Completed Work

- Generated synthetic AWS, Azure and GCP billing datasets.
- Cleaned and standardized 30,000 billing records.
- Implemented a 30-column FOCUS-aligned billing schema.
- Created SQL analytical views.
- Implemented Parquet storage and DuckDB analytics.
- Developed 5 dbt transformation models.
- Completed 48 dbt data quality tests.
- Validated AWS EC2 and Azure VM normalization.
- Completed financial reconciliation.

## Key Results

| Metric | Result |
|---|---|
| Cloud Providers | 3 |
| Billing Records | 30,000 |
| Total Effective Cost | $2,194,092.16 |
| Normalized Columns | 30 |
| dbt Models | 5 |
| dbt Tests Passed | 48 |
| Performance Dataset | 1,000,000 records |
| Monthly Query Time | 0.0994 seconds |
| Normalization Audit | PASS |
| Financial Reconciliation | PASS |

## Performance Optimization

- Reused existing datasets.
- Used Parquet for efficient storage.
- Limited DuckDB to one processing thread.
- Configured a 128 MB DuckDB memory setting.
- Avoided unnecessary in-memory data loading.

## Project Limitations

- Billing datasets are synthetic.
- Full FOCUS compliance has not been verified.
- Discounts and commitments are not modeled.
- The 10-million-record ClickHouse benchmark is deferred
  due to hardware limitations.
- Current performance testing uses one million records
  and CostAmount aggregation in DuckDB.
- Alternative tools and reduced benchmark scope require
  mentor approval.

## Next Phase

- Unit economics analysis.
- Cost per active user and transaction.
- Subscription-level cost allocation.
- Power BI dashboard development.
- Cloud spending anomaly detection.

## Conclusion

The project has established a working multi-cloud cost
analytics pipeline with standardized billing data,
financial validation and efficient analytical processing.
