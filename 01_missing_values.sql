-- Finding the missing values
SELECT *
FROM customers
WHERE email IS NULL;

-- Missing value summary
SELECT
  COUNT(*) AS total_rows,
  SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS missing_email,
  SUM(CASE WHEN phone IS NULL THEN 1 ELSE 0 END) AS missing_phone
FROM customers;

-- Filling the missing values (read-only version)
SELECT
  customer_id,
  COALESCE(phone, 'Unknown') AS phone_filled,
  COALESCE(total_spent, 0) AS total_spent_filled
FROM customers;

-- Fill missing values (update version)
UPDATE customers
SET phone = 'Unknown'
WHERE phone IS NULL;

UPDATE customers
SET total_spent = 0
WHERE total_spent IS NULL;
