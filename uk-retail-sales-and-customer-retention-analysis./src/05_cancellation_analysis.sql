-- 1. Calculate total cancellation records and value
SELECT
    COUNT(*) AS cancellation_records,
    COUNT(DISTINCT invoice) AS cancelled_invoices,
    SUM(ABS(quantity)) AS cancelled_units,
    ROUND(SUM(ABS(revenue)), 2) AS cancellation_value
FROM retail_transactions
WHERE transaction_type = 'Cancellation';

-- 2. Calculate gross sales and cancellation value
WITH sales_summary AS (
    SELECT
        SUM(revenue) FILTER (
            WHERE transaction_type = 'Sale'
        ) AS gross_sales,

        SUM(ABS(revenue)) FILTER (
            WHERE transaction_type = 'Cancellation'
        ) AS cancellation_value
    FROM retail_transactions
)
-- Calculate sales after cancellations and cancellation percentage
SELECT
    ROUND(gross_sales, 2) AS gross_sales,
    ROUND(cancellation_value, 2) AS cancellation_value,
    ROUND(gross_sales - cancellation_value, 2) AS net_sales,
    ROUND(
        cancellation_value * 100 / NULLIF(gross_sales, 0),
        2
    ) AS cancellation_percentage
FROM sales_summary;



-- 3. Find the top 10 products by cancellation value
-- Exclude postage and unidentified manual entries
SELECT
    stock_code,
    MAX(description) AS product_name,
    SUM(ABS(quantity)) AS cancelled_units,
    ROUND(SUM(ABS(revenue)), 2) AS cancellation_value
FROM retail_transactions
WHERE transaction_type = 'Cancellation'
    AND stock_code NOT IN ('M', 'DOT', 'POST' ,'D')
GROUP BY stock_code
ORDER BY cancellation_value DESC
LIMIT 10;


-- 4. Find the top 10 products by cancellation value
-- Exclude postage, manual entries and financial charges
SELECT
    stock_code,
    MAX(description) AS product_name,
    SUM(ABS(quantity)) AS cancelled_units,
    ROUND(SUM(ABS(revenue)), 2) AS cancellation_value
FROM retail_transactions
WHERE transaction_type = 'Cancellation'
    AND stock_code NOT IN (
        'M', 'DOT', 'POST','D','S',
        'AMAZONFEE', 'BANK CHARGES', 'CRUK'
    )
GROUP BY stock_code
ORDER BY cancellation_value DESC
LIMIT 10;


