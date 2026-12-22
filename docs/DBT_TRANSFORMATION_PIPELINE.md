\# FinOpsFlow — dbt Transformation Pipeline



\## Objective



Implement a modular and automated data transformation pipeline using dbt and DuckDB for multi-cloud financial analytics.



\## Technology Stack



\- Python 3.14.2

\- dbt Core 1.12.8

\- dbt DuckDB Adapter 1.12.0

\- DuckDB

\- SQL

\- Jupyter Notebook



\## Data Source



\- Source table: main.fact\_unified\_focus\_billing

\- Cloud providers: AWS, Azure and GCP

\- Billing records: 30,000

\- Billing currency: USD

\- Billing period: January–December 2025

\- Total effective cost: $2,194,092.16 (rounded)



\## Transformation Architecture



| Model | Materialization |

|---|---|

| stg\_cloud\_billing | View |

| int\_daily\_cloud\_cost | View |

| mart\_daily\_cloud\_cost | Table |

| mart\_account\_cloud\_cost | Table |

| mart\_service\_category\_cost | Table |



\## Data Quality Validation



\- Source tests: 10

\- Generic model tests: 30

\- Custom singular tests: 8

\- Total tests: 48

\- Successful model executions: 5



Validation includes missing values, accepted values, duplicate aggregation groups, billing date coverage, record count reconciliation and exact financial reconciliation.



\## Financial Reconciliation



Financial reconciliation was performed across the source table and all five dbt models. Validation results and execution statistics are available in the reports directory.



\## Execution Commands



\- dbt debug

\- dbt run

\- dbt test

\- dbt build

\- dbt docs generate

\- dbt docs serve



\## Key Achievements



\- Implemented modular SQL transformations using dbt.

\- Created daily, account-wise and service category-wise analytical models.

\- Automated 48 data quality tests.

\- Generated financial reconciliation reports.

\- Established model dependencies and interactive data lineage.

\- Prepared analytical tables for downstream unit economics and dashboard development.



\## Limitations



The current implementation uses synthetic billing data and a partial FOCUS-aligned schema. Dataset-specific validation rules must be adapted before production deployment. The separate 10-million-record ClickHouse performance benchmark remains pending.

