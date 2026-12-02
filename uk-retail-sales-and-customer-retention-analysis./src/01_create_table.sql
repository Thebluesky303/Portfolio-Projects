CREATE DATABASE uk_retail_analytics;

SELECT datname
FROM pg_database
WHERE datname = 'uk_retail_analytics';

SELECT current_database();

CREATE TABLE retail_transactions (
    invoice VARCHAR(20),
    stock_code VARCHAR(20),
    description TEXT,
    quantity INTEGER,
    invoice_date TIMESTAMP,
    price NUMERIC(12,2),
    customer_id INTEGER,
    country VARCHAR(100),
    transaction_type VARCHAR(30),
    revenue NUMERIC(14,2),
    year INTEGER,
    month INTEGER
);

SELECT *
FROM retail_transactions
LIMIT 5;