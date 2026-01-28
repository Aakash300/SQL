-- Validating ranges
SELECT *
FROM customers
WHERE total_spent < 0;

-- Checks invalid or blank country values
SELECT *
FROM customers
WHERE country IS NULL OR TRIM(country) = '';

-- Check email validity (basic)
SELECT *
FROM customers
WHERE email IS NOT NULL
  AND TRIM(email) NOT LIKE '%@%';

-- Orders validation: negative totals
SELECT *
FROM orders
WHERE total < 0;

-- Cancellation candidate list
SELECT *
FROM orders
WHERE order_status = 'Cancelled';
