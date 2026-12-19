# Sales-Analytics

A collection of SQL queries from my Data Analytics course, written in Google BigQuery.
The queries cover account registrations, email campaign activity, revenue vs. forecast, and marketing costs.

## Queries

### 1. Account and email metrics
**File:** [01_account_email_metrics.sql](01_account_email_metrics.sql)

**Task:** Build a dataset for analysing account creation dynamics and email engagement (sent, opened, clicked), segmented by country, send interval, account verification status and subscription status. The data helps compare activity between countries, identify key markets and segment users.

**Requirements:**
- Dimensions: `date` (account creation date for accounts, send date for emails), `country`, `send_interval`, `is_verified`, `is_unsubscribed`
- Core metrics: `account_cnt`, `sent_msg`, `open_msg`, `visit_msg`
- Additional metrics: `total_country_account_cnt`, `total_country_sent_cnt`, `rank_total_country_account_cnt`, `rank_total_country_sent_cnt`
- Account and email metrics are calculated separately and combined with a union
- Final result keeps only countries ranked in the top 10 by accounts or by sent emails

**Skills:** CTE, JOINs, UNION ALL, window functions, DENSE_RANK

---

### 2. Prediction fulfillment
**File:** [02_prediction_fulfillment.sql](02_prediction_fulfillment.sql)

**Task:** Calculate the percentage of cumulative revenue against the cumulative forecast (predict) by day, combining revenue and forecast data with a union.

**Skills:** subqueries, UNION ALL, cumulative SUM() OVER(), percentage calculation

---

### 3. Monthly revenue vs. marketing cost
**File:** [03_revenue_vs_cost_monthly.sql](03_revenue_vs_cost_monthly.sql)

**Task:** Group revenue and costs by year and month.

**Output format:** `year | month | revenue | cost`

**Skills:** EXTRACT, JOINs, UNION ALL, aggregation

---

### 4. Monthly email share by account
**File:** [04_email_share_by_account_monthly.sql](04_email_share_by_account_monthly.sql)

**Task:** Create a view showing each account's share of all emails sent in a given month, along with the first and last send dates.

**Output format:** `sent_month | id_account | sent_msg_percent_from_this_month | first_sent_date | last_sent_date`

**Constraint:** no more than one level of subquery nesting.

**Skills:** CREATE VIEW, CTE, date functions, percentage of total, MIN/MAX

## Tools
Google BigQuery, SQL
