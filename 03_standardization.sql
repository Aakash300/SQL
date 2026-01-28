-- Standardizing the country case and removing extra spaces
SELECT
  customer_id,
  UPPER(TRIM(country)) AS country_clean
FROM customers;

-- Applying standardization
UPDATE customers
SET country = UPPER(TRIM(country))
WHERE country IS NOT NULL;

-- Cleaning emails (trim + simple validity filter)
WITH cleaned AS (
  SELECT customer_id, TRIM(email) AS email_clean
  FROM customers
),
valid AS (
  SELECT *
  FROM cleaned
  WHERE email_clean LIKE '%@%'
)
SELECT DISTINCT email_clean
FROM valid;
