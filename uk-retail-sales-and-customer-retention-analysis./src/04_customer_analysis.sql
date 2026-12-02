-- 1. Calculate total unique customers
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM retail_transactions
WHERE transaction_type = 'Sale'
    AND customer_id IS NOT NULL;


-- 2. Calculate the number of orders per customer
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT invoice) AS total_orders
    FROM retail_transactions
    WHERE transaction_type = 'Sale'
        AND customer_id IS NOT NULL
    GROUP BY customer_id
)
-- Calculate one-time and repeat customers
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE total_orders = 1) AS one_time_customers,
    COUNT(*) FILTER (WHERE total_orders > 1) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (WHERE total_orders > 1)
        * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS repeat_purchase_rate
FROM customer_orders;

-- 3. Identify the first purchase month of each customer
SELECT
    customer_id,
    DATE_TRUNC('month', MIN(invoice_date))::DATE AS cohort_month
FROM retail_transactions
WHERE transaction_type = 'Sale'
    AND customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY cohort_month;

-- 4. Group customers by their first purchase month
WITH customer_cohorts AS (
    SELECT
        customer_id,
        DATE_TRUNC('month', MIN(invoice_date))::DATE AS cohort_month
    FROM retail_transactions
    WHERE transaction_type = 'Sale'
        AND customer_id IS NOT NULL
    GROUP BY customer_id
)
-- Count customers in each cohort
SELECT
    cohort_month,
    COUNT(*) AS cohort_size
FROM customer_cohorts
GROUP BY cohort_month
ORDER BY cohort_month;



-- 5. Identify unique customers purchasing each month
WITH customer_activity AS (
    SELECT DISTINCT
        customer_id,
        DATE_TRUNC('month', invoice_date)::DATE AS purchase_month
    FROM retail_transactions
    WHERE transaction_type = 'Sale'
        AND customer_id IS NOT NULL
),
-- Identify each customer's first purchase month
customer_cohorts AS (
    SELECT
        customer_id,
        MIN(purchase_month) AS cohort_month
    FROM customer_activity
    GROUP BY customer_id
),
-- Calculate the original size of each cohort
cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(*) AS cohort_size
    FROM customer_cohorts
    GROUP BY cohort_month
)
-- Calculate monthly customer retention
SELECT
    c.cohort_month,
    a.purchase_month,
    s.cohort_size,
    COUNT(DISTINCT a.customer_id) AS active_customers,
    ROUND(
        COUNT(DISTINCT a.customer_id) * 100.0
        / s.cohort_size, 2
    ) AS retention_rate
FROM customer_activity a
JOIN customer_cohorts c
    ON a.customer_id = c.customer_id
JOIN cohort_sizes s
    ON c.cohort_month = s.cohort_month
WHERE a.purchase_month < '2011-12-01'
GROUP BY
    c.cohort_month,
    a.purchase_month,
    s.cohort_size
ORDER BY
    c.cohort_month,
    a.purchase_month;


-- 6. Calculate Recency, Frequency and Monetary values
-- for each identifiable customer
SELECT
    customer_id,
    DATE '2011-12-10' - MAX(invoice_date)::DATE AS recency,
    COUNT(DISTINCT invoice) AS frequency,
    ROUND(SUM(revenue), 2) AS monetary
FROM retail_transactions
WHERE transaction_type = 'Sale'
    AND customer_id IS NOT NULL
GROUP BY customer_id
ORDER BY monetary DESC;



-- 7. Calculate RFM values for each customer
WITH rfm AS (
    SELECT
        customer_id,
        DATE '2011-12-10' - MAX(invoice_date)::DATE AS recency,
        COUNT(DISTINCT invoice) AS frequency,
        SUM(revenue) AS monetary
    FROM retail_transactions
    WHERE transaction_type = 'Sale'
        AND customer_id IS NOT NULL
    GROUP BY customer_id
),
-- Assign RFM scores from 1 to 5
rfm_scores AS (
    SELECT
        *,
        CEIL(CUME_DIST() OVER (ORDER BY recency DESC) * 5) AS r_score,
        CEIL(CUME_DIST() OVER (ORDER BY frequency ASC) * 5) AS f_score,
        CEIL(CUME_DIST() OVER (ORDER BY monetary ASC) * 5) AS m_score
    FROM rfm
)
-- Combine individual scores into an RFM score
SELECT
    *,
    CONCAT(r_score, f_score, m_score) AS rfm_score
FROM rfm_scores
ORDER BY rfm_score DESC, monetary DESC;




-- 8. Calculate RFM values for each customer
WITH rfm AS (
    SELECT
        customer_id,
        DATE '2011-12-10' - MAX(invoice_date)::DATE AS recency,
        COUNT(DISTINCT invoice) AS frequency,
        SUM(revenue) AS monetary
    FROM retail_transactions
    WHERE transaction_type = 'Sale'
        AND customer_id IS NOT NULL
    GROUP BY customer_id
),
-- Calculate RFM scores
rfm_scores AS (
    SELECT
        *,
        CEIL(CUME_DIST() OVER (ORDER BY recency DESC) * 5) AS r_score,
        CEIL(CUME_DIST() OVER (ORDER BY frequency ASC) * 5) AS f_score,
        CEIL(CUME_DIST() OVER (ORDER BY monetary ASC) * 5) AS m_score
    FROM rfm
)
-- Calculate customer count and revenue by RFM score
SELECT
    CONCAT(r_score, f_score, m_score) AS rfm_score,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(AVG(monetary), 2) AS average_spending,
    ROUND(
        SUM(monetary) * 100 / SUM(SUM(monetary)) OVER (),
        2
    ) AS revenue_percentage
FROM rfm_scores
GROUP BY rfm_score
ORDER BY total_revenue DESC;

