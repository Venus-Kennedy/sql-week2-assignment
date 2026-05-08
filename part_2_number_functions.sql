-- part_2_number_functions.sql
-- Numeric function examples for the assignments schema

-- 1. Count the total number of products.
SELECT COUNT(*) AS total_products
FROM assignments.products;

-- 2. Calculate the average product price.
SELECT AVG(price) AS avg_price
FROM assignments.products;

-- 3. Calculate the total sales amount across all sales.
SELECT SUM(total_amount) AS total_sales
FROM assignments.sales;

-- 4. Show the minimum and maximum product prices.
SELECT MIN(price) AS lowest_price,
       MAX(price) AS highest_price
FROM assignments.products;

-- 5. Calculate total quantity sold and average quantity sold.
SELECT SUM(quantity_sold) AS total_quantity,
       AVG(quantity_sold) AS avg_quantity
FROM assignments.sales;

-- 6. Group sales by product and sum quantity sold.
SELECT product_id,
       SUM(quantity_sold) AS total_quantity
FROM assignments.sales
GROUP BY product_id;

-- 7. Show the top 5 customers by total spending.
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM assignments.sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;
