# olist-ecommerce-sales-analysis
Brazilian e-commerce sales analysis using SQL + Excel. Total Revnue 13,221,498.11 from 96,478 delivered orders


## Brazilian e-commerce analysis using SQL + Excel.
Business questions answered with delivered orders only.

## KPIs
- Total Revenue (Delivered): 13,221,498.11
- Delivered Orders: 96,478
- Total Items Sold: 112,650
- Avg Order Value: 137.05
- Top Payment: credit_card
- Top Customer Paid: 13,664.08

## Data Cleaning
- Total orders: 99,441
- Delivered: 96,478
- Cancelled + others: 2,963 excluded from revenue
- NULL delivered date: 2,965 = not delivered, kept as NULL
- Negative price: 0
- Revenue = SUM(price) from olist_order_items. Only delivered orders counted.

## Business Questions
1. Which category makes most revenue? -> sql/02_day2_groupby.sql
2. How does revenue trend monthly? -> sql/06_monthly_trend.sql
3. Who are repeat customers? -> sql/07_repeat_customers.sql
4. Which state makes most sales? -> sql/05_revenue_by_state.sql
5. Which payment method makes most money? -> sql/03_day3_payments_sellers.sql
6. Which seller has highest sales? -> sql/03_day3_payments_sellers.sql
7. CTE + VIEW -> sql/04_day4_cte_view.sql

## Key Insights
- Revenue is growing: From 134.97 in Sep 2016 to 987,765.37 in Nov 2017 (Black Friday peak)
- PB has highest Avg Payment per order: 250.15, even though SP makes most TOTAL revenue
- Monthly trend shows strong growth 2017-2018
- Credit card is the top payment method by total value

## Dashboard
[Dashboard](dashboard/olist_dashboard.png)

## Files
- sql/ - 8 SQL files, Day 1 to Day 4 + Monthly + Repeat + State
- dashboard/ - olist_dashboard.png
- data/ - See data/README_data.md for Kaggle link. Original data not uploaded due to size.

## Tools
MySQL, Excel, 
