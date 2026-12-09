#!/usr/bin/env python3
"""Generate obfuscated mock AWS CUR, Azure billing and Daily-Active-Users data.

Stdlib only. Deterministic for a given --seed. Injects deliberate cost
anomalies so Week 4's Isolation-Forest detector has something to find.

Usage:
    python3 src/generate_mock_data.py --aws-rows 1000000 --azure-rows 500000
"""

from __future__ import annotations

import argparse
import csv
import math
import random
from datetime import date, datetime, timedelta
from pathlib import Path

RAW_DIR = Path(__file__).resolve().parent.parent / "data" / "raw"

REGIONS_AWS = ["us-east-1", "eu-west-1", "ap-south-1"]
REGIONS_AZURE = ["eastus", "westeurope", "centralindia"]
AWS_ACCOUNTS = ["111122223333", "444455556666", "777788889999"]
AZURE_SUBS = [
    "sub-prod-0001",
    "sub-dev-0002",
    "sub-analytics-0003",
]
PROJECTS = ["web-frontend", "payments", "analytics", "ml-training"]
ENVS = ["prod", "dev", "staging"]

# (service, operation, usage_type, base price per unit)
AWS_SERVICES = [
    ("AmazonEC2", "RunInstances", "BoxUsage:m5.large", 0.096),
    ("AmazonEC2", "RunInstances", "BoxUsage:m5.xlarge", 0.192),
    ("AmazonS3", "PutObject", "TimedStorage-ByteHrs", 0.000023),
    ("AmazonRDS", "CreateDBInstance", "InstanceUsage:db.t3.medium", 0.068),
    ("AWSLambda", "Invoke", "Request", 0.0000002),
    ("AmazonCloudFront", "GetObject", "DataTransfer-Out-Bytes", 0.085),
    ("AmazonEKS", "CreateCluster", "Cluster-Hours", 0.10),
    ("AmazonDynamoDB", "GetItem", "ReadRequestUnits", 0.00013),
]
AWS_WEIGHTS = [30, 18, 20, 12, 8, 5, 4, 3]

AZURE_SERVICES = [
    ("Virtual Machines", "Standard_D2s_v3", "Compute", 0.096),
    ("Storage", "Standard LRS", "Storage", 0.0184),
    ("SQL Database", "S1 DTU", "Databases", 0.02),
    ("Azure Kubernetes Service", "Standard Uptime SLA", "Containers", 0.10),
    ("App Service", "B1 Plan", "Web", 0.075),
]
AZURE_WEIGHTS = [35, 25, 20, 10, 10]


def daterange(start: date, days: int):
    for i in range(days):
        yield start + timedelta(days=i)


def _anomaly_days(rng: random.Random, start: date, days: int) -> set[date]:
    """Pick 2 short windows where a cost spike is injected."""
    out: set[date] = set()
    for _ in range(2):
        offset = rng.randint(5, max(6, days - 4))
        for d in range(3):
            out.add(start + timedelta(days=offset + d))
    return out


def generate_aws(
    rng: random.Random, path: Path, rows: int, start: date, days: int
) -> set[date]:
    anomalies = _anomaly_days(rng, start, days)
    day_list = list(daterange(start, days))
    with path.open("w", newline="") as f:
        w = csv.writer(f)
        w.writerow(
            [
                "bill_payer_account_id",
                "line_item_usage_account_id",
                "line_item_usage_start_date",
                "line_item_product_code",
                "line_item_operation",
                "line_item_usage_type",
                "line_item_resource_id",
                "line_item_usage_amount",
                "line_item_unblended_cost",
                "line_item_line_item_type",
                "pricing_term",
                "product_region",
                "product_servicecode",
                "resource_tags_user_project",
                "resource_tags_user_environment",
            ]
        )
        svc_idx = rng.choices(range(len(AWS_SERVICES)), weights=AWS_WEIGHTS, k=rows)
        for i in range(rows):
            svc, op, utype, price = AWS_SERVICES[svc_idx[i]]
            acct = rng.choice(AWS_ACCOUNTS)
            region = rng.choice(REGIONS_AWS)
            project = rng.choice(PROJECTS)
            env = rng.choice(ENVS)
            day = day_list[rng.randrange(days)]
            ts = datetime.combine(day, datetime.min.time()) + timedelta(
                seconds=rng.randrange(86400)
            )
            usage = round(rng.uniform(0.5, 24.0), 4)
            # per-row cost: usage scaled by a lognormal-ish multiplier
            cost = price * usage * math.exp(rng.gauss(0, 1.2)) + 0.001
            if env == "prod" and day in anomalies and project == "web-frontend":
                cost *= rng.uniform(15.0, 25.0)  # injected spike
            w.writerow(
                [
                    acct,
                    AWS_ACCOUNTS[(AWS_ACCOUNTS.index(acct) + 1) % 3],
                    ts.isoformat(sep=" "),
                    svc,
                    op,
                    utype,
                    f"arn:aws:{svc}:{region}:{acct}:res-{rng.randrange(1, 5000):05d}",
                    usage,
                    f"{cost:.6f}",
                    "Usage",
                    "OnDemand",
                    region,
                    svc,
                    project,
                    env,
                ]
            )
    return anomalies


def generate_azure(
    rng: random.Random, path: Path, rows: int, start: date, days: int
) -> set[date]:
    anomalies = _anomaly_days(rng, start, days)
    day_list = list(daterange(start, days))
    with path.open("w", newline="") as f:
        w = csv.writer(f)
        w.writerow(
            [
                "SubscriptionId",
                "ResourceGroup",
                "ResourceLocation",
                "MeterCategory",
                "MeterName",
                "ServiceName",
                "UsageDateTime",
                "Cost",
                "UsageQuantity",
                "ResourceId",
                "Tags",
            ]
        )
        svc_idx = rng.choices(range(len(AZURE_SERVICES)), weights=AZURE_WEIGHTS, k=rows)
        for i in range(rows):
            svc, meter, category, price = AZURE_SERVICES[svc_idx[i]]
            sub = rng.choice(AZURE_SUBS)
            rg = f"rg-{rng.choice(PROJECTS)}-{rng.choice(ENVS)}"
            region = rng.choice(REGIONS_AZURE)
            project = rng.choice(PROJECTS)
            env = rng.choice(ENVS)
            day = day_list[rng.randrange(days)]
            ts = datetime.combine(day, datetime.min.time()) + timedelta(
                seconds=rng.randrange(86400)
            )
            usage = round(rng.uniform(0.25, 12.0), 4)
            cost = price * usage * math.exp(rng.gauss(0, 1.2)) + 0.001
            if env == "prod" and day in anomalies and project == "web-frontend":
                cost *= rng.uniform(15.0, 25.0)
            w.writerow(
                [
                    sub,
                    rg,
                    region,
                    category,
                    meter,
                    svc,
                    ts.isoformat(sep=" "),
                    f"{cost:.6f}",
                    usage,
                    f"/subscriptions/{sub}/resourceGroups/{rg}/providers/{svc}",
                    f"Project={project};Env={env}",
                ]
            )
    return anomalies


def generate_dau(rng: random.Random, path: Path, start: date, days: int) -> None:
    with path.open("w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["date", "active_users", "premium_users", "api_calls"])
        for i, day in enumerate(daterange(start, days)):
            weekday = day.weekday()
            seasonal = 1.0 + 0.15 * math.sin(i / 7.0 * 2 * math.pi)
            weekend = 0.75 if weekday >= 5 else 1.0
            active = int(50000 * seasonal * weekend * math.exp(rng.gauss(0, 0.05)))
            premium = int(active * rng.uniform(0.07, 0.09))
            api = int(active * rng.uniform(8, 12))
            w.writerow([day.isoformat(), active, premium, api])


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--aws-rows", type=int, default=1_000_000)
    p.add_argument("--azure-rows", type=int, default=500_000)
    p.add_argument("--days", type=int, default=30)
    p.add_argument("--dau-days", type=int, default=120)
    p.add_argument("--start", type=date.fromisoformat, default=date(2026, 12, 5))
    p.add_argument("--seed", type=int, default=42)
    args = p.parse_args()

    RAW_DIR.mkdir(parents=True, exist_ok=True)
    rng = random.Random(args.seed)
    aws_anom = generate_aws(
        rng, RAW_DIR / "aws_cur.csv", args.aws_rows, args.start, args.days
    )
    az_anom = generate_azure(
        rng, RAW_DIR / "azure_billing.csv", args.azure_rows, args.start, args.days
    )
    generate_dau(
        rng,
        RAW_DIR / "daily_active_users.csv",
        args.start - timedelta(days=90),
        args.dau_days,
    )
    print(f"AWS CUR      : {args.aws_rows:>9,} rows -> {RAW_DIR / 'aws_cur.csv'}")
    print(
        f"Azure billing: {args.azure_rows:>9,} rows -> {RAW_DIR / 'azure_billing.csv'}"
    )
    print(
        f"DAU          : {args.dau_days:>9,} rows -> {RAW_DIR / 'daily_active_users.csv'}"
    )
    print(f"Anomaly days injected (AWS): {sorted(aws_anom)}")
    print(f"Anomaly days injected (Azure): {sorted(az_anom)}")


if __name__ == "__main__":
    main()
