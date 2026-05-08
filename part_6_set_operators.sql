-- part_6_set_operators.sql
-- Set operator examples for the assignments schema

-- 1. Find customers who have made purchases and customers who have not.
SELECT customer_id, first_name, last_name
FROM assignments.customers
WHERE customer_id IN (
    SELECT customer_id
    FROM assignments.sales
)
UNION
SELECT customer_id, first_name, last_name
FROM assignments.customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM assignments.sales
);

-- 2. Find product IDs sold in sales and product IDs available in inventory.
SELECT product_id
FROM assignments.sales
UNION
SELECT product_id
FROM assignments.inventory;

-- 3. Find product IDs sold but not in inventory.
SELECT product_id
FROM assignments.sales
EXCEPT
SELECT product_id
FROM assignments.inventory;

-- 4. Find product IDs present in inventory but not sold.
SELECT product_id
FROM assignments.inventory
EXCEPT
SELECT product_id
FROM assignments.sales;

-- 5. Find all product IDs from the union of products and sales.
SELECT product_id
FROM assignments.products
UNION
SELECT product_id
FROM assignments.sales;
