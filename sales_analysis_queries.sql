-- Beginner SQL Sales Analysis Project
-- SQL dialect: MySQL 8+
-- Run the setup section first, then execute the analysis queries.

CREATE DATABASE IF NOT EXISTS sales_analysis;
USE sales_analysis;

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE,
    customer_name VARCHAR(50),
    region VARCHAR(20),
    product_id VARCHAR(10),
    product_name VARCHAR(50),
    category VARCHAR(30),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount_rate DECIMAL(4,2),
    net_unit_price DECIMAL(10,2),
    sales_amount DECIMAL(10,2)
);

-- Import data/sales_data.csv into this table using your SQL tool's CSV import feature.
-- Or insert records manually if CSV import is unavailable.

-- 1. Preview the data
SELECT * FROM sales LIMIT 10;

-- 2. Check number of orders and total sales
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales;

-- 3. Sales by region
SELECT
    region,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 4. Sales by product category
SELECT
    category,
    ROUND(SUM(sales_amount), 2) AS total_sales,
    SUM(quantity) AS units_sold
FROM sales
GROUP BY category
ORDER BY total_sales DESC;

-- 5. Top 5 products by sales
SELECT
    product_name,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;

-- 6. Monthly sales trend
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(sales_amount), 2) AS monthly_sales
FROM sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;

-- 7. Customer sales ranking
SELECT
    customer_name,
    COUNT(*) AS order_count,
    ROUND(SUM(sales_amount), 2) AS customer_sales
FROM sales
GROUP BY customer_name
ORDER BY customer_sales DESC;

-- 8. Discount analysis
SELECT
    discount_rate,
    COUNT(*) AS order_count,
    ROUND(SUM(sales_amount), 2) AS sales_after_discount
FROM sales
GROUP BY discount_rate
ORDER BY discount_rate;

-- 9. Data quality checks: missing values
SELECT
    SUM(order_date IS NULL) AS missing_dates,
    SUM(customer_name IS NULL OR customer_name = '') AS missing_customers,
    SUM(product_name IS NULL OR product_name = '') AS missing_products,
    SUM(quantity IS NULL OR quantity <= 0) AS invalid_quantity
FROM sales;

-- 10. Verify calculated sales amounts
SELECT
    order_id,
    quantity,
    net_unit_price,
    sales_amount,
    ROUND(quantity * net_unit_price, 2) AS recalculated_sales
FROM sales
WHERE sales_amount <> ROUND(quantity * net_unit_price, 2);
