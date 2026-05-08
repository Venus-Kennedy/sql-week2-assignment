-- part_4_joins.sql
-- Join examples for the assignments schema

-- 1. Inner join customers with their sales.
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       s.sale_id,
       s.total_amount
FROM assignments.customers c
JOIN assignments.sales s
  ON c.customer_id = s.customer_id;

-- 2. Join sales with products to show product names and amounts.
SELECT s.sale_id,
       p.product_name,
       s.total_amount
FROM assignments.sales s
JOIN assignments.products p
  ON s.product_id = p.product_id;

-- 3. Join products to inventory to show available stock.
SELECT p.product_id,
       p.product_name,
       i.stock_quantity
FROM assignments.products p
JOIN assignments.inventory i
  ON p.product_id = i.product_id;

-- 4. Left join customers to sales to include customers with no purchases.
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       s.sale_id,
       s.total_amount
FROM assignments.customers c
LEFT JOIN assignments.sales s
  ON c.customer_id = s.customer_id;

-- 5. Right join customers and sales to include all sales and their customers.
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       s.sale_id,
       s.total_amount
FROM assignments.customers c
RIGHT JOIN assignments.sales s
  ON c.customer_id = s.customer_id;
