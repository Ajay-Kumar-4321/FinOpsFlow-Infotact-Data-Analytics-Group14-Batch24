
import duckdb

con = duckdb.connect("tomato_ads.duckdb")

result = con.execute("""
SELECT
    order_id,
    COUNT(*) AS record_count
FROM orders_clean
GROUP BY order_id
HAVING COUNT(*) > 1;
""").fetchall()

print("Remaining Duplicate Order IDs:")

if len(result) == 0:
    print("No duplicates found")
else:
    for row in result:
        print(row)

print("Total Duplicate Groups:", len(result))

con.close()