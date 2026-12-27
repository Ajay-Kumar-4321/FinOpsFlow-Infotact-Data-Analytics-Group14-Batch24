
import duckdb

con = duckdb.connect("data/finops.duckdb")

# 1. AWS Billing View
con.execute("""
    CREATE OR REPLACE VIEW aws_billing AS
    SELECT *
    FROM read_parquet('data/parquet/aws_cur.parquet')
""")

# 2. Service-wise Cost View
con.execute("""
    CREATE OR REPLACE VIEW aws_cost_by_service AS
    SELECT
        line_item_product_code AS service_name,
        ROUND(SUM(line_item_unblended_cost), 2) AS total_cost
    FROM aws_billing
    GROUP BY service_name
""")

# 3. Account-wise Cost View
con.execute("""
    CREATE OR REPLACE VIEW aws_cost_by_account AS
    SELECT
        line_item_usage_account_id AS account_id,
        ROUND(SUM(line_item_unblended_cost), 2) AS total_cost
    FROM aws_billing
    GROUP BY account_id
""")

# 4. Daily Cost View
con.execute("""
    CREATE OR REPLACE VIEW aws_daily_cost AS
    SELECT
        CAST(line_item_usage_start_date AS DATE) AS usage_date,
        ROUND(SUM(line_item_unblended_cost), 2) AS daily_cost
    FROM aws_billing
    GROUP BY usage_date
""")

print("All DuckDB Views Created Successfully!")

print("\nAvailable Views:")
result = con.execute("SHOW TABLES").fetchall()

for row in result:
    print(row[0])

con.close()
