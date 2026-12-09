# FinOpsFlow — Cloud Cost Intelligence & Unit Economics Engine

Infotact Solutions internship project (Batch 14, Team 1).
**Domain:** FinOps / Cloud Cost Analytics · **Spec:** FOCUS 1.0

## What this repo is

A pipeline that ingests multi-cloud billing data (mock AWS CUR + Azure billing),
normalizes it to the [FOCUS 1.0](https://focus.finops.org/) schema, joins it with
product telemetry (Daily Active Users), and exposes unit economics ("cost per
premium user", "cost per unit") through an OLAP engine and a dashboard.

## Week plan (from PROJECT DOCUMENT, Vol. IV)

| Week | Deliverable |
|---|---|
| W1 | Billing ingestion → local Parquet; OLAP setup (DuckDB / ClickHouse) |
| W2 | FOCUS normalization (`lineItem/UnblendedCost` → `EffectiveCost`); dbt SQL models by Day / Account / ServiceCategory |
| W3 | Unit-economics join with Daily Active Users; Superset dashboard scaffolding |
| W4 | Anomaly detection (Isolation Forest) + webhook; Sankey diagram → Cost per Unit |

**Mid-review checks:** AWS EC2 and Azure VM map to the identical FOCUS schema;
`SUM(EffectiveCost) GROUP BY month` over 10 M rows < 1 s in ClickHouse.

## Structure

```
src/        pipeline code (data generator, ingestion, FOCUS normalization)
data/raw/   generated source CSVs (git-ignored)
data/parquet/ normalized Parquet files (git-ignored)
sql/        ad-hoc and dbt SQL
notebooks/  exploration
reports/    deliverables (report, PPT)
docs/       notes and references
```

## Quickstart

```bash
python3 -m venv .venv && .venv/bin/pip install duckdb pyarrow
.venv/bin/python src/generate_mock_data.py          # creates data/raw/*.csv
.venv/bin/python src/ingest.py                      # CSV -> Parquet + checks
```

## Working agreement (team)

- `main` only receives merged, reviewed work. Each member commits to their **own branch** (`member-<name>`).
- One meaningful commit per day minimum; no empty or one-character commits.
- The Team Lead merges member branches into `main`.

> Company documents (handbook, assignment letter) are confidential and must never be committed here.
