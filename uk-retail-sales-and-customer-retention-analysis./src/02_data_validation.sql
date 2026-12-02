-- 1. Checking total records
SELECT COUNT(*) AS total_rows
FROM retail_transactions;


-- 2. Checking missing Customer IDs
SELECT COUNT(*) AS missing_customer_ids
FROM retail_transactions
WHERE customer_id IS NULL;


-- 3. Checking total records by transaction type
SELECT
    transaction_type,
    COUNT(*) AS total_records
FROM retail_transactions
GROUP BY transaction_type
ORDER BY total_records DESC;


-- 4. Checking first and last transaction dates
SELECT
    MIN(invoice_date) AS first_transaction,
    MAX(invoice_date) AS last_transaction
FROM retail_transactions;