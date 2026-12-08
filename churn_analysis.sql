-- Bank customer churn: segment analysis
-- Table: customers (loaded from data/churn_data.csv)
-- Written for SQLite and works in most SQL dialects with minor changes.

-- 1. Data quality checks
SELECT
    COUNT(*)                                             AS total_rows,
    COUNT(*) - COUNT(DISTINCT CustomerId)                AS duplicate_ids,
    SUM(CASE WHEN Churn NOT IN (0, 1) THEN 1 ELSE 0 END) AS invalid_churn_values,
    SUM(CASE WHEN Age NOT BETWEEN 18 AND 100 THEN 1 ELSE 0 END) AS invalid_ages,
    SUM(CASE WHEN Balance < 0 THEN 1 ELSE 0 END)         AS negative_balances
FROM customers;

-- 2. Overall churn rate
SELECT
    COUNT(*)                     AS customers,
    SUM(Churn)                   AS churned,
    ROUND(AVG(Churn) * 100, 1)   AS churn_rate_pct
FROM customers;

-- 3. Churn by age group and activity status
WITH labelled AS (
    SELECT *,
        CASE
            WHEN Age < 30 THEN '1. Under 30'
            WHEN Age < 40 THEN '2. 30-39'
            WHEN Age < 50 THEN '3. 40-49'
            WHEN Age < 60 THEN '4. 50-59'
            ELSE               '5. 60+'
        END AS age_group,
        CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END AS activity
    FROM customers
)
SELECT
    age_group,
    activity,
    COUNT(*)                   AS customers,
    SUM(Churn)                 AS churned,
    ROUND(AVG(Churn) * 100, 1) AS churn_rate_pct
FROM labelled
GROUP BY age_group, activity
ORDER BY age_group, activity;

-- 4. Churn by number of products
SELECT
    NumOfProducts,
    COUNT(*)                   AS customers,
    SUM(Churn)                 AS churned,
    ROUND(AVG(Churn) * 100, 1) AS churn_rate_pct
FROM customers
GROUP BY NumOfProducts
ORDER BY NumOfProducts;

-- 5. Priority segment: inactive customers aged 40-59
SELECT
    COUNT(*)                                                         AS segment_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customers), 1)    AS pct_of_customers,
    ROUND(AVG(Churn) * 100, 1)                                       AS segment_churn_rate_pct,
    ROUND(SUM(Churn) * 100.0 / (SELECT SUM(Churn) FROM customers), 1) AS pct_of_all_churners
FROM customers
WHERE Age BETWEEN 40 AND 59
  AND IsActiveMember = 0;
