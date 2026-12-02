-- 1. Calculate total sales revenue
SELECT
    ROUND(SUM(revenue), 2) AS total_sales_revenue
FROM retail_transactions
WHERE transaction_type = 'Sale';

-- 2. Calculate monthly revenue, orders and average order value
SELECT
    year,
    month,
    ROUND(SUM(revenue), 2) AS monthly_revenue,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(
        SUM(revenue) / NULLIF(COUNT(DISTINCT invoice), 0),
        2
    ) AS average_order_value
FROM retail_transactions
WHERE transaction_type = 'Sale'
GROUP BY year, month
ORDER BY year, month;

-- 3. Find the top 10 products by sales revenue
SELECT
    stock_code,
    MAX(description) AS product_name,
    SUM(revenue) AS total_revenue
FROM retail_transactions
WHERE transaction_type = 'Sale'
GROUP BY stock_code
ORDER BY total_revenue DESC
LIMIT 10;


-- 4. Find the top 10 products by quantity sold
SELECT
    stock_code,
    MAX(description) AS product_name,
    SUM(quantity) AS total_quantity
FROM retail_transactions
WHERE transaction_type = 'Sale'
GROUP BY stock_code
ORDER BY total_quantity DESC
LIMIT 10;

-- 5. Find top 10 physical products by revenue
SELECT
    stock_code,
    MAX(description) AS product_name,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM retail_transactions
WHERE transaction_type = 'Sale'
    AND stock_code NOT IN ('M', 'DOT', 'POST')
GROUP BY stock_code
ORDER BY total_revenue DESC
LIMIT 10;


-- 5.1 Check what these stock codes represent
SELECT
    stock_code,
    description,
    COUNT(*) AS total_records,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM retail_transactions
WHERE stock_code IN ('M', 'DOT', 'POST')
    AND transaction_type = 'Sale'
GROUP BY stock_code, description
ORDER BY stock_code, total_revenue DESC;

-- 5.2 Find the top 10 products by sales revenue
-- Exclude postage and unidentified manual entries
SELECT
    stock_code,
    MAX(description) AS product_name,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM retail_transactions
WHERE transaction_type = 'Sale'
    AND stock_code NOT IN ('M', 'DOT', 'POST')
GROUP BY stock_code
ORDER BY total_revenue DESC
LIMIT 10;

-- 6. Find the top 10 countries by sales revenue
SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice) AS total_orders
FROM retail_transactions
WHERE transaction_type = 'Sale'
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 10;

-- 7. Compare UK and international sales revenue
SELECT
    CASE
        WHEN country = 'United Kingdom' THEN 'UK'
        ELSE 'International'
    END AS market,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice) AS total_orders,
    ROUND(
        SUM(revenue) * 100 / SUM(SUM(revenue)) OVER (),
        2
    ) AS revenue_percentage
FROM retail_transactions
WHERE transaction_type = 'Sale'
GROUP BY market
ORDER BY total_revenue DESC;













