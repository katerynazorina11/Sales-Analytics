# Sales-Analytics

SQL queries from my works, written in BigQuery.
The queries analyse account registrations, email campaign activity and revenue against forecast.

## Queries

### 1. Account and email metrics
**File:** `01_account_email_metrics.sql`
Number of accounts and email activity (sent, opened, visited) by country and account settings, with a ranking of the top-10 countries.
**Skills:** CTE, JOINs, UNION ALL, window functions, DENSE_RANK

### 2. Prediction fulfillment
**File:** `02_prediction_fulfillment.sql`
Cumulative daily revenue compared to the forecast, with the percentage of the forecast achieved.
**Skills:** subqueries, UNION ALL, cumulative SUM() OVER()

### 3. Monthly revenue vs. marketing cost
**File:** `03_revenue_vs_cost_monthly.sql`
Monthly revenue compared to paid search costs.
**Skills:** EXTRACT, JOINs, UNION ALL, aggregation

## Tools
BigQuery, SQL
