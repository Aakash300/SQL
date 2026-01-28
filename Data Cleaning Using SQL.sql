/* DATA CLEANING */

 /* 
Q. Why SQL remains a go-to for data cleaning ?
   
  1. Universality: Works across data warehouses such as Snowflake, BigQuery, Redshift, and on-premises systems.
   
  2. Performance: Optimized for large set-based operations.

  3. Maintainability: Queries can be stored, versioned, and scheduled.

  4. Integration: Fits easily into BI and analytics pipelines.


Common data quality issues SQL can fix:

Data Issue													Symptoms													SQL-Based Fixes
Duplicate rows									Inflated counts, incorrect metrics								ROW_NUMBER(), DISTINCT, GROUP BY
Inconsistent formatting							Mixed date formats, casing differences, irregular spacing		CAST(), TRIM(), UPPER(), LOWER()
Missing or null values							Broken calculations, misleading averages						COALESCE(), conditional imputation
Outliers and anomalies							Skewed means, unrealistic data points							CASE WHEN, statistical filtering
Incorrect joins and orphan keys	Incomplete data views, duplicates												INNER JOIN, LEFT JOIN validation
Data type mismatches							Query errors, incorrect sorting									CAST(), CONVERT()
Inconsistent categorical values	“US” vs “U.S.” vs “United States”												CASE mapping tables
Trailing spaces and hidden characters			Failing joins or grouping										TRIM(), REPLACE()
‍
*/


-- Finding Missing Values: Use IS NULL to find missing values

SELECT * FROM table_emp 
WHERE column_name IS NULL;

-- Replace Missing Values: Use COALESCE or ISNULL to provide default values
UPDATE table_emp
SET column_name = COALESCE(column_name, 'default_value')
WHERE column_name IS NULL;

-- Find Duplicates
SELECT column_name, COUNT(*) FROM table_emp
GROUP BY column_name
HAVING COUNT(*) > 1;

-- Remove Duplicates
DELETE FROM table_emp
WHERE id NOT IN (
	SELECT MIN(id)
	FROM table_emp
	GROUP BY column_name
);

-- Standarize Data Formats
UPDATE table_emp
SET date_column = TO_DATE(date_column,'YYYY-MM-DD')
WHERE date_column IS NOT NULL;

-- Removing Unnecessary Rows
DELETE FROM table_emp
WHERE condition_to_remove_rows;

-- Correcting Data Inconsistencies
Update table_emp
SET column_name = 'corrected value'
WHERE column_name = 'incorrect_value';

-- Normalize Data
-- Create New Tables for Normalization: Breaking down large tables into smaller related tables.
CREATE TABLE new_table AS
SELECT DISTINCT column_name
FROM your_table;

--Validate Data
--CHECK Constraints: Ensure data adheres to business rules
SELECT *
FROM your_table
WHERE column_name NOT BETWEEN lower_bound AND upper_bound;

-- Handle Outliers
-- Identify Outliers
SELECT *
FROM your_table
WHERE 
column_name > (SELECT AVG(column_name) + 3 * STDDEV(column_name)
FROM your_table)
OR
column_name <(SELECT AVG(column_name) - 3 * STDDEV(column_name)
FROM your_table)

-- Missing Values
SELECT COUNT(*) AS total_rows,
       SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS missing_email
FROM customers;


-- Combined Email Cleaning Using CTE
WITH trimmed AS (
  SELECT customer_id, TRIM(email) AS email_clean
  FROM customers
),
valid AS (
  SELECT * FROM trimmed WHERE email_clean LIKE '%@%'
)
SELECT DISTINCT email_clean
FROM valid;


-- Mapping Categories or Recoding inconsistent categories
SELECT
  CASE
    WHEN country IN ('US', 'USA', 'U.S.') THEN 'USA'
    WHEN country IN ('UK', 'United Kingdom', 'GB') THEN 'UK'
    ELSE country
  END AS country_clean
FROM customers;


-- Removing Outliers using CTE and Cross Joins
WITH stats AS (
  SELECT AVG(sales_amount) AS mean, STDDEV(sales_amount) AS std_dev
  FROM sales
)
SELECT s.*
FROM sales s
CROSS JOIN stats
WHERE s.sales_amount BETWEEN (mean - 3 * std_dev) AND (mean + 3 * std_dev);


--Normalizing date and times
SELECT
  DATE_TRUNC('month', order_date) AS order_month,
  EXTRACT(YEAR FROM order_date) AS order_year
FROM orders;


-- Converting Inconsistent data types
SELECT
  CAST(order_date AS DATE) AS order_date_clean,
  CAST(sales_amount AS DECIMAL(10,2)) AS sales_clean
FROM orders;


-- Handling NULL using COALESCE and CASE statements
SELECT
  COALESCE(phone, 'Unknown') AS phone_filled,
  CASE WHEN total_spent IS NULL THEN 0 ELSE total_spent END AS total_spent_clean
FROM customers;

--Standardizing text and casing
SELECT  
  UPPER(TRIM(country)) AS country_clean,
  INITCAP(first_name) AS first_name_clean
FROM customers

--Replacing Values
UPDATE customers
SET country = REPLACE(country, 'U.S.A.', 'USA');


-- Removing Duplicates using rank()
WITH ranked AS (  
  SELECT *,    
    ROW_NUMBER() OVER (      
      PARTITION BY customer_id, order_date      
      ORDER BY updated_at DESC    
    ) AS row_num  
  FROM orders)
SELECT *
FROM ranked
WHERE row_num = 1;

-- OR

SELECT DISTINCT customer_id, order_date, total
FROM orders;


