# Sales-Analytics

SQL queries from my Data Analytics course, written in BigQuery.
The queries analyse account registrations, email campaign activity and revenue against forecast.

## Queries

### 1. Account and email metrics
**File:** [01_account_email_metrics.sql](01_account_email_metrics.sql)
Number of accounts and email activity (sent, opened, visited) by country and account settings, with a ranking of the top-10 countries.
**Skills:** CTE, JOINs, UNION ALL, window functions, DENSE_RANK

### 2. Prediction fulfillment
**File:** [02_prediction_fulfillment.sql](02_prediction_fulfillment.sql)
Cumulative daily revenue compared to the forecast, with the percentage of the forecast achieved.
**Skills:** subqueries, UNION ALL, cumulative SUM() OVER()

## Tools
BigQuery, SQL
