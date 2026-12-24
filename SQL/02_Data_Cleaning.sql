USE retail_project;

-- 1. Check for duplicate transaction IDs.
SELECT 
    transaction_id, 
    COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY transaction_id
HAVING COUNT(*) > 1;

-- 2. Identify NULL values in all columns.
SELECT
    SUM(transaction_id IS NULL) AS null_transaction_id,
    SUM(sale_date IS NULL) AS null_sale_date,
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(gender IS NULL) AS null_gender,
    SUM(age IS NULL) AS null_age,
    SUM(product_category IS NULL) AS null_product_category,
    SUM(quantity IS NULL) AS null_quantity,
    SUM(price_per_unit IS NULL) AS null_price_per_unit,
    SUM(total_amount IS NULL) AS null_total_amount
FROM retail_sales;

-- 3. Find records where customer_id is NULL or empty.
SELECT * 
FROM retail_sales 
WHERE customer_id IS NULL 
   OR TRIM(customer_id) = '';

-- 4. Identify records where gender is missing.
SELECT * 
FROM retail_sales 
WHERE gender IS NULL 
   OR TRIM(gender) = '';

-- 5. Find records where age is NULL.
SELECT * 
FROM retail_sales 
WHERE age IS NULL;

-- 6. Identify records where age is less than 0 or greater than 100.
SELECT * 
FROM retail_sales 
WHERE age < 0 
   OR age > 100;

-- 7. Find records where quantity is zero or negative.
SELECT * 
FROM retail_sales 
WHERE quantity <= 0;

-- 8. Identify records where price_per_unit is zero or negative.
SELECT * 
FROM retail_sales 
WHERE price_per_unit <= 0;

-- 9. Check records where total_amount does not match quantity multiplied by price_per_unit.
SELECT *
FROM retail_sales
WHERE ROUND(total_amount, 2) !=
      ROUND(quantity * price_per_unit, 2);

SELECT sale_date
FROM retail_sales
LIMIT 10;

-- 10. Identify records where sale_date is NULL but sale_date_raw contains a date.
SELECT *
FROM retail_sales
WHERE sale_date IS NULL
  AND sale_date_raw IS NOT NULL
  AND TRIM(sale_date_raw) <> '';

-- Q11. Check duplicate complete records.
SELECT
    transaction_id,
    customer_id,
    sale_date,
    gender,
    age,
    product_category,
    quantity,
    price_per_unit,
    total_amount,
    COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY
    transaction_id,
    customer_id,
    sale_date,
    gender,
    age,
    product_category,
    quantity,
    price_per_unit,
    total_amount
HAVING COUNT(*) > 1;

-- Q12. Identify unexpected gender values.
SELECT DISTINCT gender
FROM retail_sales
WHERE gender NOT IN ('Male', 'Female')
   OR gender IS NULL;