# Retail Sales Performance Analytics

## Problem Statement
A small retail business sells products through its website and marketplaces. Management wants a simple data-driven view of sales performance to understand revenue trends, top products, customer behavior, city performance, channel performance, and the impact of discounts.

## Objective
Use SQL, Excel, and beginner-friendly Python to transform raw transaction data into useful business insights and recommendations.

## Dataset
- 500 sales transactions
- 12 products
- 4 product categories
- 7 cities
- 3 sales channels
- New and Returning customers
- Multiple payment methods
- January–June 2026

## Tools
- MySQL
- Microsoft Excel
- Python standard library

## Workflow
1. Understand the business questions.
2. Inspect the raw CSV data.
3. Load the data into MySQL.
4. Run SQL queries to calculate KPIs and segment performance.
5. Use Python to perform the same type of basic analysis programmatically.
6. Build an Excel dashboard with KPIs, charts and summary tables.
7. Interpret results and provide business recommendations.

## Files
- data/sales_data.csv
- sql/01_schema.sql
- sql/02_business_analysis_queries.sql
- python/sales_analysis.py
- excel/Retail_Sales_Analytics_Dashboard.xlsx
- documentation/Project_Documentation.pdf

## How to Run
### SQL
1. Open MySQL Workbench.
2. Run `01_schema.sql`.
3. Import `sales_data.csv` into the sales table.
4. Run `02_business_analysis_queries.sql`.

### Python
Open terminal in the python folder:
`python sales_analysis.py`

### Excel
Open the dashboard workbook. The Raw Data sheet contains the dataset, Dashboard contains KPIs/charts, and Insights contains business recommendations.

