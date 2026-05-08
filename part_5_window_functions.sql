-- part_5_window_functions.sql
-- Window function examples for the assignments schema

-- 1. Show running total of sales amount by date.
SELECT sale_id,
       sale_date,
       total_amount,
       SUM(total_amount) OVER (ORDER BY sale_date) AS running_total
FROM assignments.sales;

-- 2. Show the previous sale amount for each sale.
SELECT sale_id,
       sale_date,
       total_amount,
       LAG(total_amount) OVER (ORDER BY sale_date) AS previous_sale
FROM assignments.sales;

-- 3. Rank products by total quantity sold.
SELECT product_id,
       SUM(quantity_sold) AS total_quantity,
       RANK() OVER (ORDER BY SUM(quantity_sold) DESC) AS product_rank
FROM assignments.sales
GROUP BY product_id;

-- 4. Rank customers by total spending.
SELECT customer_id,
       SUM(total_amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(total_amount) DESC) AS spending_rank
FROM assignments.sales
GROUP BY customer_id;

-- 5. Assign customers to 4 spending groups.
SELECT customer_id,
       SUM(total_amount) AS total_spent,
       NTILE(4) OVER (ORDER BY SUM(total_amount) DESC) AS spending_group
FROM assignments.sales
GROUP BY customer_id;
