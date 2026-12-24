USE retail_project;

-- 1.	Calculate the total revenue generated.
SELECT SUM(total_amount) AS total_revenue FROM retail_sales;

-- 2.	Calculate the total number of units sold.
SELECT SUM(quantity) AS total_units_sold FROM retail_sales;

-- 3.	Find the total number of transactions per day.
SELECT 
    sale_date, 
    COUNT(transaction_id) AS daily_transactions
FROM retail_sales
WHERE sale_date IS NOT NULL
GROUP BY sale_date
ORDER BY sale_date;

-- 4.	Calculate total revenue for each month.
SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM retail_sales
WHERE sale_date IS NOT NULL
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY sales_month;

-- 5.	Find the highest revenue-generating month.
SELECT 
    DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
    SUM(total_amount) AS monthly_revenue
FROM retail_sales
WHERE sale_date IS NOT NULL
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY monthly_revenue DESC
LIMIT 1;

-- 6.	Calculate average transaction value.
SELECT ROUND(AVG(total_amount), 2) AS avg_transaction_value
FROM retail_sales;

-- 7.	Find the highest and lowest transaction amounts.
SELECT 
    MAX(total_amount) AS highest_transaction,
    MIN(total_amount) AS lowest_transaction
FROM retail_sales;

-- 8.	Calculate total revenue for each year.
SELECT 
    YEAR(sale_date) AS sales_year,
    SUM(total_amount) AS yearly_revenue
FROM retail_sales
WHERE sale_date IS NOT NULL
GROUP BY sales_year
ORDER BY sales_year;

-- 9.	Find the average daily revenue.
SELECT 
    ROUND(SUM(total_amount) / COUNT(DISTINCT sale_date), 2) AS avg_daily_revenue
FROM retail_sales
WHERE sale_date IS NOT NULL;

-- 10.	Identify the top 5 days with the highest sales.
SELECT 
    sale_date, 
    SUM(total_amount) AS daily_revenue
FROM retail_sales
WHERE sale_date IS NOT NULL
GROUP BY sale_date
ORDER BY daily_revenue DESC
LIMIT 5;


