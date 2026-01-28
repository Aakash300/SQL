-- Identify outliers using mean and stddev
WITH stats AS (
  SELECT
    AVG(sales_amount) AS mean,
    STDDEV(sales_amount) AS std_dev
  FROM sales
)
SELECT s.*
FROM sales s
CROSS JOIN stats
WHERE s.sales_amount > (mean + 3 * std_dev)
   OR s.sales_amount < (mean - 3 * std_dev);

-- Filter outliers 
WITH stats AS (
  SELECT
    AVG(sales_amount) AS mean,
    STDDEV(sales_amount) AS std_dev
  FROM sales
)
SELECT s.*
FROM sales s
CROSS JOIN stats
WHERE s.sales_amount BETWEEN (mean - 3 * std_dev) AND (mean + 3 * std_dev);
