# 🛒 Retail Sales Analysis | SQL Project

## 📌 Project Overview

The **Retail Sales Analysis** project focuses on analyzing retail transaction data using SQL to understand business sales performance, customer purchasing behaviour, and product category performance.

The project involves exploring the dataset, identifying data quality issues, performing data analysis, and extracting meaningful business insights to support data-driven decision-making.

## 🎯 Project Objectives

- Explore and understand the retail sales dataset.
- Identify missing, duplicate, and inconsistent records.
- Analyze overall sales and revenue performance.
- Understand customer purchasing patterns.
- Evaluate product category performance.
- Extract actionable business insights and recommendations.

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **Query Language:** SQL
- **IDE:** MySQL Workbench
- **Dataset:** Retail Sales Dataset

## 📂 Dataset Description

The dataset contains retail transaction records with information related to customers, products, sales dates, and transaction amounts.

**Key Columns:**

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| sale_date | Date of transaction |
| customer_id | Customer identifier |
| gender | Customer gender |
| age | Customer age |
| product_category | Category of purchased product |
| quantity | Number of units purchased |
| price_per_unit | Price per unit |
| total_amount | Total transaction amount |
| sale_date_raw | Original sale date stored as text |

## 🔍 Project Workflow & Analysis

### 01. Data Exploration

**Objective:** Understand the dataset and its structure.

Analysis performed:
- Displayed all records from the dataset.
- Calculated total transactions.
- Retrieved sample records.
- Identified unique customers.
- Retrieved unique product categories.
- Analyzed minimum and maximum sale dates.
- Identified minimum and maximum transaction amounts.
- Analyzed customer gender distribution.

### 02. Data Cleaning

**Objective:** Identify missing, duplicate, and incorrect data.

Checks performed:
- Identified duplicate transaction IDs.
- Checked NULL values across all columns.
- Identified missing or empty customer IDs.
- Checked missing gender and age values.
- Identified invalid age values.
- Checked zero or negative quantities.
- Checked invalid product prices.
- Verified total amount calculations.
- Identified records with missing sale dates but available raw date values.

**Note:** Data quality issues were investigated before deciding how they should be handled. Records were not blindly deleted.

### 03. Sales Analysis

**Objective:** Analyze overall business sales performance.

Analysis performed:
- Calculated total revenue.
- Calculated total units sold.
- Analyzed daily transaction counts.
- Calculated monthly revenue.
- Identified the highest revenue-generating month.
- Calculated average transaction value.
- Identified highest and lowest transaction amounts.
- Analyzed yearly revenue.
- Calculated average daily revenue.
- Identified the top 5 sales days.

### 04. Customer Analysis

**Objective:** Understand customer purchasing behaviour.

Analysis performed:
- Calculated unique customers.
- Identified the top 10 customers by spending.
- Calculated average spending per customer.
- Identified repeat customers.
- Analyzed customers with the highest transaction counts.
- Compared revenue by gender.
- Calculated average customer age.
- Categorized customers into Young, Adult, and Senior groups using CASE WHEN.

### 05. Product Analysis

**Objective:** Understand product category performance.

Analysis performed:
- Calculated total quantity sold by category.
- Analyzed category-wise revenue.
- Identified the highest revenue-generating category.
- Identified the most frequently purchased category.
- Calculated average transaction amount by category.
- Identified the top 3 categories by revenue.
- Compared category sales between male and female customers.

## 📊 Business Insights & Recommendations

The following findings were extracted from the SQL analysis:

1. **Sales Performance:** Identified the highest revenue-generating month and top-performing sales days.
2. **Customer Behaviour:** Identified high-spending customers and repeat purchasing patterns.
3. **Product Performance:** Evaluated product categories based on revenue and quantity sold.
4. **Customer Demographics:** Analyzed purchasing patterns across gender and age groups.
5. **Revenue Contribution:** Identified major contributors to overall business revenue.

**Business Recommendations:**
- Focus on promoting high-performing product categories.
- Develop customer retention strategies for repeat purchases.
- Investigate low-performing sales periods for improvement opportunities.
- Create targeted marketing campaigns based on customer demographics.
- Reward high-value customers through loyalty programs.

*Note: Replace or refine these insights and recommendations using the actual findings from your SQL query results.*

## 📁 Project Structure

```text
Retail-Sales-Analysis/
│
├── Dataset/
│   └── retail_sales.csv
│
├── SQL/
│   ├── 01_Data_Exploration.sql
│   ├── 02_Data_Cleaning.sql
│   ├── 03_Sales_Analysis.sql
│   ├── 04_Customer_Analysis.sql
│   └── 05_Product_Analysis.sql
│
├── Insights/
│   └── Business_Insights.md
│
└── README.md
```

## 📚 SQL Concepts Used

- SELECT and DISTINCT
- WHERE and HAVING
- GROUP BY and ORDER BY
- Aggregate Functions (SUM, AVG, COUNT, MIN, MAX)
- CASE WHEN
- Subqueries
- ROUND()
- LIMIT
- NULL Value Handling
- Data Quality Checks

## 💡 Key Learnings

Through this project, I gained practical experience in:

- Working with structured retail sales data.
- Identifying data quality issues.
- Writing SQL queries for business analysis.
- Performing customer and product-level analysis.
- Using aggregate functions and subqueries.
- Converting raw transaction data into meaningful business insights.
- Understanding how SQL supports data-driven business decisions.

## 👨‍💻 Author

**Vansh Chauhan**

Aspiring Data Analyst | BCA Graduate (2026)

**Skills:** SQL | Python | Data Analytics | Data Visualization

📍 Mumbai, India

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.
