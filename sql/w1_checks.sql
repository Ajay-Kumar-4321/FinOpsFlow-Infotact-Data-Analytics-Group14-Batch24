-- W1 data-quality checks for the ingested billing data.
-- Run:  .venv/bin/python -c "import duckdb; print(duckdb.sql(open('sql/w1_checks.sql').read()))"
-- (or paste into the DuckDB CLI against data/finops.duckdb)

-- 1. Row counts per source
SELECT 'aws_cur' AS source, count(*) AS rows FROM aws_cur
UNION ALL
SELECT 'azure_billing', count(*) FROM azure_billing
UNION ALL
SELECT 'daily_active_users', count(*) FROM daily_active_users;

-- 2. Nulls in the columns FOCUS normalization depends on
SELECT 'aws cost' AS check_name, count(*) AS nulls
FROM aws_cur WHERE line_item_unblended_cost IS NULL
UNION ALL
SELECT 'aws date', count(*) FROM aws_cur WHERE line_item_usage_start_date IS NULL
UNION ALL
SELECT 'azure cost', count(*) FROM azure_billing WHERE Cost IS NULL
UNION ALL
SELECT 'azure date', count(*) FROM azure_billing WHERE UsageDateTime IS NULL;

-- 3. Negative or zero costs are suspicious for usage records
SELECT 'aws nonpositive cost' AS check_name, count(*) AS rows
FROM aws_cur WHERE line_item_unblended_cost <= 0
UNION ALL
SELECT 'azure nonpositive cost', count(*) FROM azure_billing WHERE Cost <= 0;

-- 4. Date coverage (min / max) per source
SELECT 'aws' AS source, min(line_item_usage_start_date) AS min_day,
       max(line_item_usage_start_date) AS max_day FROM aws_cur
UNION ALL
SELECT 'azure', min(UsageDateTime), max(UsageDateTime) FROM azure_billing;

-- 5. Multi-cloud parity inventory: services present per provider
SELECT 'aws' AS provider, line_item_product_code AS service, count(*) AS rows
FROM aws_cur GROUP BY 1, 2
UNION ALL
SELECT 'azure', ServiceName, count(*)
FROM azure_billing GROUP BY 1, 2
ORDER BY provider, rows DESC;
