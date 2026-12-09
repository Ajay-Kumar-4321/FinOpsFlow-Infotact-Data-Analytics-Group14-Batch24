# FinOpsFlow: Cloud Cost Intelligence & Unit Economics Engine

Multi-cloud cost analytics pipeline built for the Infotact Solutions Data Analytics
internship (Batch 14).

## Overview

The project ingests raw cloud billing exports (AWS Cost & Usage Reports, Azure
billing), normalizes them to the [FOCUS 1.0](https://focus.finops.org/) open cost
schema, joins the result with product telemetry (daily active users) and surfaces
unit-economics metrics -- such as cost per premium user -- through an OLAP engine
and a dashboard.

## Architecture

```
raw billing CSVs          normalized Parquet          OLAP engine
AWS CUR / Azure  ──►  FOCUS schema (1.0)  ──►  DuckDB / ClickHouse  ──►  Superset
                            │
daily active users ─────────┘  (unit economics join)
```

## Progress

| Week | Scope | Status |
|---|---|---|
| W1 | Billing ingestion to Parquet; OLAP setup | in progress |
| W2 | FOCUS normalization; dbt models (Day / Account / ServiceCategory) | planned |
| W3 | Unit-economics join; dashboard scaffolding | planned |
| W4 | Anomaly detection; Sankey cost breakdown | planned |

## Repository layout

```
src/        pipeline code
data/       raw exports and Parquet outputs (git-ignored)
sql/        SQL checks and models
notebooks/  exploration
reports/    report and presentation deliverables
```

## Getting started

```bash
python3 -m venv .venv && .venv/bin/pip install duckdb pyarrow
.venv/bin/python src/generate_mock_data.py   # synthetic sample data
.venv/bin/python src/ingest.py               # CSV -> Parquet -> DuckDB
```
