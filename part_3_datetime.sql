-- part_3_datetime.sql
-- Date/time function examples for the assignments schema

-- 1. Select the sale date and year of each sale.
SELECT sale_id,
       sale_date,
       EXTRACT(YEAR FROM sale_date) AS sale_year
FROM assignments.sales;

-- 2. Find all customers who registered in 2024.
SELECT customer_id,
       first_name,
       last_name,
       registration_date
FROM assignments.customers
WHERE EXTRACT(YEAR FROM registration_date) = 2024;

-- 3. Calculate the number of days between registration and first sale per customer.
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       MIN(s.sale_date) AS first_sale_date,
       MIN(s.sale_date) - c.registration_date AS days_to_first_sale
FROM assignments.customers c
JOIN assignments.sales s
  ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.registration_date;

-- 4. Show month names for all sales.
SELECT sale_id,
       sale_date,
       TO_CHAR(sale_date, 'Month') AS sale_month
FROM assignments.sales;

-- 5. Filter sales that occurred in December 2023.
SELECT *
FROM assignments.sales
WHERE EXTRACT(YEAR FROM sale_date) = 2023
  AND EXTRACT(MONTH FROM sale_date) = 12;
