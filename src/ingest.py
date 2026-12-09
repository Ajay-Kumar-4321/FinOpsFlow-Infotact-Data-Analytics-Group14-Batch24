#!/usr/bin/env python3
"""W1 ingestion: raw billing CSVs -> local Parquet, loaded into DuckDB.

Reads data/raw/{aws_cur,azure_billing,daily_active_users}.csv and writes
data/parquet/*.parquet. Prints row counts, schemas and an aggregation
timing so the OLAP setup can be validated.

Usage:
    .venv/bin/python src/ingest.py [--db data/finops.duckdb]
"""

from __future__ import annotations

import argparse
import time
from pathlib import Path

import duckdb

ROOT = Path(__file__).resolve().parent.parent
RAW = ROOT / "data" / "raw"
PARQUET = ROOT / "data" / "parquet"

SOURCES = {
    "aws_cur": "aws_cur.csv",
    "azure_billing": "azure_billing.csv",
    "daily_active_users": "daily_active_users.csv",
}


def ingest(con: duckdb.DuckDBPyConnection, db_path: Path) -> None:
    PARQUET.mkdir(parents=True, exist_ok=True)
    for table, filename in SOURCES.items():
        src = RAW / filename
        if not src.exists():
            raise SystemExit(f"missing {src} -- run src/generate_mock_data.py first")
        out = PARQUET / f"{table}.parquet"
        t0 = time.perf_counter()
        con.execute(
            f"COPY (SELECT * FROM read_csv_auto('{src}', all_varchar=false)) "
            f"TO '{out}' (FORMAT PARQUET, COMPRESSION ZSTD)"
        )
        dt = time.perf_counter() - t0
        con.execute(
            f"CREATE OR REPLACE TABLE {table} AS SELECT * FROM read_parquet('{out}')"
        )
        if table == "aws_cur":
            # account IDs are identifiers, not numbers
            con.execute(
                "ALTER TABLE aws_cur ALTER bill_payer_account_id TYPE VARCHAR;"
                "ALTER TABLE aws_cur ALTER line_item_usage_account_id TYPE VARCHAR;"
            )
        n = con.execute(f"SELECT count(*) FROM {table}").fetchone()[0]
        size_mb = out.stat().st_size / 1e6
        print(
            f"{table:<20} {n:>10,} rows  ->  {out.name} "
            f"({size_mb:6.1f} MB parquet, {dt:5.2f}s)"
        )

    print("\n--- schemas ---")
    for table in SOURCES:
        cols = con.execute(f"DESCRIBE {table}").fetchall()
        print(f"{table}: " + ", ".join(f"{c[0]}:{c[1]}" for c in cols))

    print("\n--- OLAP smoke checks ---")
    t0 = time.perf_counter()
    rows = con.execute("""
        SELECT date_trunc('day', line_item_usage_start_date) AS day,
               line_item_product_code AS service,
               round(sum(line_item_unblended_cost), 2) AS cost
        FROM aws_cur
        GROUP BY ALL
        ORDER BY cost DESC
        LIMIT 5
    """).fetchall()
    for row in rows:
        print("   ", row)
    print(f"daily x service aggregation: {time.perf_counter() - t0:.3f}s")

    con.execute(f"ATTACH '{db_path}' AS store")
    con.execute("USE store")
    for table in SOURCES:
        con.execute(
            f"CREATE OR REPLACE TABLE {table} AS "
            f"SELECT * FROM read_parquet('{PARQUET / (table + '.parquet')}')"
        )
    print(f"\nDuckDB database written: {db_path}")


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--db", type=Path, default=ROOT / "data" / "finops.duckdb")
    args = p.parse_args()
    con = duckdb.connect()
    ingest(con, args.db)


if __name__ == "__main__":
    main()
