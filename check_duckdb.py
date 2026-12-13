
import duckdb

con = duckdb.connect("data/finops.duckdb")

print("Daily AWS Cloud Cost Analysis")

result = con.execute("""
    SELECT
        CAST(line_item_usage_start_date AS DATE) AS usage_date,
        ROUND(SUM(line_item_unblended_cost), 2) AS daily_cost
    FROM read_parquet('data/parquet/aws_cur.parquet')
    GROUP BY usage_date
    ORDER BY usage_date
    LIMIT 10
""").fetchall()

print("\nUsage Date | Daily Cost")

for row in result:
    print(row[0], "|", row[1])

con.close()
