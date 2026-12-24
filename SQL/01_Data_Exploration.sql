CREATE DATABASE retail_project;
USE retail_project;

CREATE TABLE retail_sales (
    transaction_id INT PRIMARY KEY,
    sale_date_raw VARCHAR(20),
    sale_date DATE NULL,
    customer_id VARCHAR(20),
    gender VARCHAR(10),
    age INT,
    product_category VARCHAR(50),
    quantity INT,
    price_per_unit DECIMAL(10, 2),
    total_amount DECIMAL(12, 2)
);

SET SQL_SAFE_UPDATES = 0;

UPDATE retail_sales
SET sale_date = STR_TO_DATE(TRIM(sale_date_raw), '%Y-%m-%d')
WHERE sale_date IS NULL 
  AND sale_date_raw IS NOT NULL;

-- 1. Display all records from the retail_sales table.
SELECT * FROM retail_sales;

-- 2. Find the total number of transactions.
SELECT COUNT(*) AS total_transactions FROM retail_sales;

-- 3. Display the first 10 records.
SELECT * FROM retail_sales LIMIT 10;

-- 4. Find the total number of unique customers
SELECT COUNT(DISTINCT customer_id) AS unique_customers FROM retail_sales;

-- 5. Find all unique product categories.
SELECT DISTINCT product_category 
FROM retail_sales;

-- 6. Find the minimum and maximum sale dates.
SELECT
    MIN(STR_TO_DATE(sale_date, '%Y-%m-%d')) AS min_sale_date,
    MAX(STR_TO_DATE(sale_date, '%Y-%m-%d')) AS max_sale_date
FROM retail_sales;

-- 7. Find the minimum and maximum transaction amounts.
SELECT 
    MIN(total_amount) AS min_transaction_amount, 
    MAX(total_amount) AS max_transaction_amount 
FROM retail_sales;

-- 8. Find the total number of male and female customers in the dataset.
SELECT 
    gender, COUNT(DISTINCT transaction_id) AS total_customers 
FROM retail_sales 
GROUP BY gender;

