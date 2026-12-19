# Sales-Analytics

SQL queries from my Data Analytics course, written in Google BigQuery.
The project analyses an online store's account registrations, email campaigns, revenue vs. forecast and marketing costs.

> **Note:** the data is a training dataset provided by the course. Revenue and cost values are shown in the dataset's own currency units (currency is not specified). Insights below describe this dataset only.

## Dataset overview

| Area | Tables used |
|---|---|
| Accounts and sessions | `account`, `account_session`, `session`, `session_params` |
| Emails | `email_sent`, `email_open`, `email_visit` |
| Sales and marketing | `order`, `product`, `paid_search_cost`, `revenue_predict` |

**Data period:** sessions, orders and forecasts cover **1 Nov 2020 – 27 Jan 2021**. Email send dates extend to **25 Feb 2021**.

## Queries

### 1. Account and email metrics
**File:** [01_account_email_metrics.sql](01_account_email_metrics.sql)

**Task:** Build a dataset for analysing account creation dynamics and email engagement (sent, opened, clicked), segmented by country, send interval, verification status and subscription status. The data helps compare activity between countries, identify key markets and segment users.

**Output:**
- Dimensions: `date` (account creation date for accounts, email send date for emails), `country`, `send_interval`, `is_verified`, `is_unsubscribed`
- Core metrics: `account_cnt`, `sent_msg`, `open_msg`, `visit_msg`
- Additional metrics: `total_country_account_cnt`, `total_country_sent_cnt`, `rank_total_country_account_cnt`, `rank_total_country_sent_cnt`

**Logic:** account metrics and email metrics are calculated in separate CTEs (they use different meanings of `date`), then combined with `UNION ALL` and aggregated. Country totals are calculated with window functions and ranked with `DENSE_RANK`. The final result keeps only countries ranked in the top 10 by accounts **or** by sent emails.

**Notes on the result:**
- Because the filter is "top 10 by accounts OR by emails", the result contains **11 countries**: Italy is 9th by accounts but 11th by emails.
- `DENSE_RANK` gives tied countries the same rank (Germany and China are both 8th by accounts).
- The registration date of an account is its earliest session date; the email send date is the session date plus the `sent_date` offset from the `email_sent` table.
- The percentages below are calculated only for the countries in the result, not for all countries in the dataset.

**Skills:** CTE, JOINs, UNION ALL, window functions, DENSE_RANK

**Insights (top-ranked countries only):**
- The **United States** is the largest market: about **58%** of accounts (12,384) and **58%** of emails sent (233,503). India and Canada follow, and the top 3 countries together make up about **80%** of both accounts and emails.
- **Open rate** (opened / sent) is fairly stable at roughly **30–40%** across countries and highest in China (~41%). Only about **10–11%** of opened emails lead to a visit.
- About **72%** of accounts are verified and about **17%** have unsubscribed.
- **99%** of accounts use the send interval of 1 day.

---

### 2. Prediction fulfillment
**File:** [02_prediction_fulfillment.sql](02_prediction_fulfillment.sql)

**Task:** Calculate the percentage of cumulative revenue against the cumulative forecast (predict) by day. Revenue and forecast data are combined with a union.

**Output:** `day | cumulative_revenue | cumulative_predict | percent_cumulative_revenue_predict`

**Logic:** daily revenue (orders joined with product prices and session dates) and daily forecast are combined with `UNION ALL`, summed by day, then accumulated with `SUM() OVER (ORDER BY day)`.

**Skills:** subqueries, UNION ALL, cumulative SUM() OVER(), percentage calculation

**Insights:**
- Covers **88 days** (1 Nov 2020 – 27 Jan 2021).
- Cumulative revenue stayed at **about 67–69% of the forecast** throughout (69.4% on the first day, 67.2% on the last day). The forecast was **not met** in this period, and the gap was very stable, which suggests the forecast was consistently too optimistic rather than affected by a single event.

---

### 3. Monthly revenue vs. marketing cost
**File:** [03_revenue_vs_cost_monthly.sql](03_revenue_vs_cost_monthly.sql)

**Task:** Group revenue and costs by year and month.

**Output format:** `year | month | revenue | cost`

**Logic:** costs (`paid_search_cost`) and revenue (orders and product prices) are calculated separately, combined with `UNION ALL` and summed by month.

**Skills:** EXTRACT, JOINs, UNION ALL, aggregation

**Results:**

| Year | Month | Revenue | Cost | Cost / revenue |
|---|---|---|---|---|
| 2020 | 11 | 9.90M | 2.18M | 22.0% |
| 2020 | 12 | 12.42M | 2.69M | 21.7% |
| 2021 | 1 | 9.65M | 2.31M | 24.0% |

**Insights:**
- **December 2020 was the strongest month** by revenue, with the lowest cost share (~21.7%).
- Paid search costs stayed at about **22–24% of revenue** every month.
- **Caution:** the data ends on 27 January 2021, so **January 2021 is an incomplete month**. Its lower revenue should not be read as a decline, and its slightly higher cost share may also be affected by the partial period.

---

### 4. Monthly email share by account
**File:** [04_email_share_by_account_monthly.sql](04_email_share_by_account_monthly.sql)

**Task:** Create a view showing each account's share of all emails sent in a given month, along with the first and last send dates.

**Output format:** `sent_month | id_account | sent_msg_percent_from_this_month | first_sent_date | last_sent_date`

**Constraint:** no more than one level of subquery nesting (solved with two CTEs: emails per account per month and total emails per month).

**Logic:** the share is `account emails / total emails in the month * 100`, so values are in **percent** (0.28 means 0.28%).

**Skills:** CREATE VIEW, CTE, date functions, percentage of
