-- Finds the duplicates by values in columns
SELECT customer_id, order_date, COUNT(*) AS dup_count
FROM orders
GROUP BY customer_id, order_date
HAVING COUNT(*) > 1;

-- Keeps the latest record using ROW_NUMBER
WITH ranked AS (
  SELECT *,
         ROW_NUMBER() OVER (
           PARTITION BY customer_id, order_date
           ORDER BY updated_at DESC
         ) AS rn
  FROM orders
)
SELECT *
FROM ranked
WHERE rn = 1;

-- Delete duplicates (many other DBs require delete using join)
-- This pattern works in PostgreSQL:

WITH ranked AS (
  SELECT id,
         ROW_NUMBER() OVER (
           PARTITION BY customer_id, order_date
           ORDER BY updated_at DESC
         ) AS rn
  FROM orders
)
DELETE FROM orders
WHERE id IN (SELECT id FROM ranked WHERE rn > 1);
