
-- AMAZON E-COMMERCE SALES & CUSTOMER ANALYSIS
-- Dataset: Consumer-reported Amazon purchase histories

-- 1. Total records and purchase value
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT "Survey ResponseID") AS unique_respondents,
    ROUND(SUM("Total Purchase Value"), 2) AS total_purchase_value
FROM amazon_purchases;

-- 2. Category analysis
SELECT
    Category,
    SUM(Quantity) AS total_units,
    ROUND(SUM("Total Purchase Value"), 2) AS total_value
FROM amazon_purchases
GROUP BY Category
ORDER BY total_value DESC;

-- 3. Top products
SELECT
    Title,
    SUM(Quantity) AS units_purchased,
    ROUND(SUM("Total Purchase Value"), 2) AS total_value
FROM amazon_purchases
GROUP BY Title
ORDER BY total_value DESC
LIMIT 10;

-- 4. Monthly analysis
SELECT
    DATE_TRUNC('month', "Order Date") AS month,
    ROUND(SUM("Total Purchase Value"), 2) AS monthly_value
FROM amazon_purchases
GROUP BY month
ORDER BY month;

-- 5. Customer spending segmentation
WITH respondent_spending AS (
    SELECT
        "Survey ResponseID" AS respondent_id,
        SUM("Total Purchase Value") AS total_spending
    FROM amazon_purchases
    GROUP BY respondent_id
),
ranked AS (
    SELECT *,
        NTILE(3) OVER (
            ORDER BY total_spending DESC
        ) AS spending_group
    FROM respondent_spending
)
SELECT
    CASE
        WHEN spending_group = 1 THEN 'High Spender'
        WHEN spending_group = 2 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS customer_segment,
    COUNT(*) AS respondents,
    ROUND(AVG(total_spending), 2) AS average_spending
FROM ranked
GROUP BY spending_group;
