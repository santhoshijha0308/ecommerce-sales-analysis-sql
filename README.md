# E-commerce Sales Analysis (SQL)

Analysis of the Brazilian Olist e-commerce dataset using MySQL.

## Tools
MySQL Workbench, SQL (JOIN, GROUP BY, aggregate functions)

## Dataset
Brazilian E-Commerce Public Dataset by Olist (Kaggle).
Tables used: customer, orders, order_items.
Rows: 99,441 orders, 112,650 order items.

## Key Insights
1. Total revenue is about 13.59 million (Brazilian Real).
2. SP has the most customers (41,746), then RJ (12,852) and MG (11,635).
3. Best month by revenue: 2017-11 (about 1,010,271).
4. Top product earned about 63,885 in revenue.
5. Top state by revenue: SP.

## Data Cleaning Checks
- Duplicate orders: 0
- Orders with missing delivery date: 2,965 (mostly canceled, shipped or unavailable orders)
- Rows with zero or negative price: 0

## Files
- ecommerce_analysis.sql: all queries
- Query screenshots (.png): results of each query
