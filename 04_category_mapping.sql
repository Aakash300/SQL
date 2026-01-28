-- CASE-based mapping (quick approach)
SELECT
  customer_id,
  CASE
    WHEN country IN ('US', 'USA', 'U.S.', 'U.S.A.') THEN 'USA'
    WHEN country IN ('UK', 'United Kingdom', 'GB') THEN 'UK'
    ELSE country
  END AS country_clean
FROM customers;

-- Apply CASE mapping (update)
UPDATE customers
SET country = CASE
  WHEN country IN ('US', 'USA', 'U.S.', 'U.S.A.') THEN 'USA'
  WHEN country IN ('UK', 'United Kingdom', 'GB') THEN 'UK'
  ELSE country
END
WHERE country IS NOT NULL;

-- Mapping-table approach
SELECT c.customer_id,
       COALESCE(m.standard_country, c.country) AS country_clean
FROM customers c
LEFT JOIN country_mapping m
ON c.country = m.raw_country;
