import csv
from collections import defaultdict
from datetime import datetime

FILE = "../data/sales_data.csv"

rows = []
with open(FILE, newline="", encoding="utf-8") as f:
    reader = csv.DictReader(f)
    for row in reader:
        row["quantity"] = int(row["quantity"])
        row["unit_price"] = float(row["unit_price"])
        row["discount"] = float(row["discount"])
        row["revenue"] = float(row["revenue"])
        rows.append(row)

def money(value):
    return f"₹{value:,.2f}"

def revenue_by(field):
    result = defaultdict(float)
    for row in rows:
        result[row[field]] += row["revenue"]
    return sorted(result.items(), key=lambda x: x[1], reverse=True)

total_orders = len(rows)
total_revenue = sum(row["revenue"] for row in rows)
units_sold = sum(row["quantity"] for row in rows)
aov = total_revenue / total_orders

print("=== RETAIL SALES ANALYTICS ===")
print("Total orders:", total_orders)
print("Units sold:", units_sold)
print("Total revenue:", money(total_revenue))
print("Average order value:", money(aov))

print("\n--- Revenue by Category ---")
for key, value in revenue_by("category"):
    print(f"{key}: {money(value)}")

print("\n--- Revenue by City ---")
for key, value in revenue_by("city"):
    print(f"{key}: {money(value)}")

print("\n--- Revenue by Channel ---")
for key, value in revenue_by("channel"):
    print(f"{key}: {money(value)}")

monthly = defaultdict(float)
for row in rows:
    month = row["order_date"][:7]
    monthly[month] += row["revenue"]

print("\n--- Monthly Revenue ---")
for month in sorted(monthly):
    print(f"{month}: {money(monthly[month])}")

products = defaultdict(lambda: {"units": 0, "revenue": 0})
for row in rows:
    products[row["product_name"]]["units"] += row["quantity"]
    products[row["product_name"]]["revenue"] += row["revenue"]

print("\n--- Top 10 Products by Revenue ---")
top_products = sorted(products.items(),
                      key=lambda x: x[1]["revenue"],
                      reverse=True)
for name, data in top_products[:10]:
    print(f"{name}: {data['units']} units | {money(data['revenue'])}")

print("\n--- New vs Returning ---")
for key, value in revenue_by("customer_type"):
    print(f"{key}: {money(value)}")

high_value = [r for r in rows if r["revenue"] >= 5000]
print("\nHigh-value orders (>= ₹5,000):", len(high_value))

print("\n--- Business Recommendations ---")
best_category = revenue_by("category")[0]
best_city = revenue_by("city")[0]
best_channel = revenue_by("channel")[0]

print(f"1. Prioritize {best_category[0]} because it has the highest revenue.")
print(f"2. Focus marketing on {best_city[0]}, the highest-revenue city.")
print(f"3. Review {best_channel[0]} performance and investigate what drives its sales.")
print("4. Compare discount levels with order value before increasing promotions.")
