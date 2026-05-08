-- part_1_string_functions.sql
-- String function examples for the assignments schema

-- 1. Concatenate first and last name into a full name.
SELECT first_name || ' ' || last_name AS full_name
FROM assignments.customers;

-- 2. Use CONCAT to build a full name.
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM assignments.customers;

-- 3. Convert email and membership status to consistent casing.
SELECT LOWER(email) AS email_lower,
       UPPER(membership_status) AS status_upper
FROM assignments.customers
LIMIT 10;

-- 4. Find products whose names contain the word 'Phone'.
SELECT product_name
FROM assignments.products
WHERE product_name ILIKE '%phone%';

-- 5. Extract the email domain from each customer email.
SELECT email,
       SUBSTRING(email FROM POSITION('@' IN email) + 1) AS email_domain
FROM assignments.customers
LIMIT 10;

-- 6. Show the length of each electronic product name.
SELECT product_name,
       LENGTH(product_name) AS name_length
FROM assignments.products
WHERE category = 'Electronics';
