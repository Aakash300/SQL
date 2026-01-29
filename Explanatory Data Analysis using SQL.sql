-- Exploratory Data Analysis --

-- Exploration, validation and summarize data with SQL

/* Basic Data Overview */

-- To see all the tables in the databases

-- ANSI Style (Works for Most of the Databases)
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';

-- OR --

-- SHOW TABLES; -- For MySQL or MariaDB



-- To see the schema and structure of the table
-- ANSI Style (Works for Most of the Databases)
SELECT
  column_name,
  data_type,
  is_nullable
FROM information_schema.columns
WHERE table_name = 'customers';


--DESCRIBE customers; -- For MySQL or MariaDB

-- Preview to get all the data  -> SELECT *
SELECT * FROM customers;


-- Total number of rows         -> COUNT(*)
SELECT COUNT(*) FROM customers; 


-- Identifying the unique values -> DISTINCT()
SELECT DISTINCT customername FROM customers;


-- Restrict output rows  -> LIMIT
SELECT customername FROM customers LIMIT 5;



/** Aggregation and Summaries **/

-- COUNT(DISTINCT): count unique records
SELECT COUNT(DISTINCT customer_id)  FROM customers;

-- AVG() - to calculate mean value
SELECT AVG(total_amount) FROM orders;

-- SUM() - to calculate total aggregation
SELECT SUM(total_amount) FROM orders;

-- MIN() - to calculate the minimum value
SELECT MIN(total_amount) FROM orders;

-- MAX() - to calculate the minimum value
SELECT MAX(total_amount) FROM orders;

-- GROUP BY - to aggregate by category
SELECT customer_id, SUM(total_amount) FROM orders
GROUP BY customer_id;

-- HAVING - filters the aggregated results
SELECT customer_id, SUM(total_amount) FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 300;



/**  Filtering and Slicing Data **/

-- WHERE - filter rows by condition
SELECT * FROM orders WHERE customer_id = 1;


-- AND - apply multiple conditions
SELECT * FROM orders WHERE order_id = 2 AND total_amount > 100;


--OR: match alternative conditions
SELECT * FROM orders WHERE city = ‘Delhi’ OR city =
‘Mumbai’;

-- BETWEEN: range-based filtering
SELECT * FROM orders WHERE order_date BETWEEN ‘2023
01-01’ AND ‘2023-12-31’;

-- IN: filter using list values
SELECT * FROM orders WHERE category IN (‘Electronics’,
‘Furniture’);

-- ORDER BY: sort results
SELECT * FROM orders ORDER BY total_amount DESC;


/** Working with Dates **/

-- DATE BETWEEN : filter date ranges
SELECT * FROM orders WHERE order_date BETWEEN '2023-03-01' AND '2023-03-20';

-- YEAR(): extract year
SELECT YEAR(order_date) FROM orders;   -- Works with MySQL,SQL and MariaDB

SELECT EXTRACT(YEAR FROM order_date) FROM orders;

--MONTH() : extract month
SELECT EXTRACT(MONTH FROM order_date) FROM orders;

-- DAY() : extract day
SELECT EXTRACT(DAY FROM order_date) FROM orders;

--WEEKDAY() : extract weekday
SELECT EXTRACT(DOW FROM order_date) FROM orders;

--WEEKDAY() : extract weekday
SELECT EXTRACT(FMMonth FROM order_date) FROM orders;

-- To convert the date to month 
SELECT TO_CHAR(order_date, 'FMmonth') AS month_name
FROM orders;

-- To convert the date to month and year 
SELECT TO_CHAR(order_date, 'FMmonth YYYY') AS month_name
FROM orders;

-- SQL DATENAME() function 
SELECT DATENAME(MONTH, order_date) AS month_name
FROM orders;

-- DATEDIFF() - Difference between the dates
SELECT DATEDIFF(CURDATE(),order_date) AS days_since_orders FROM orders; -- For MySQL and SQL 

SELECT CURRENT_DATE - order_date AS days_since_orders FROM orders;

-- DATE_PART()
SELECT DATE_PART('day', CURRENT_TIMESTAMP - order_date) AS days_since_order
FROM orders;

-- To extract dates from order_date column
SELECT DATE_PART('day',order_date) FROM orders;

-- Day since Order
SELECT (CURRENT_DATE - order_date) AS days_since_order
FROM orders;

-- Months Since Order
SELECT
  (DATE_PART('year', AGE(CURRENT_DATE, order_date)) * 12
   + DATE_PART('month', AGE(CURRENT_DATE, order_date)))::int AS months_since_order
FROM orders;

-- Year Since Order
SELECT DATE_PART('year', AGE(CURRENT_DATE, order_date))::int AS years_since_order
FROM orders;


--- Rolling Window  (Rolling 7 day order count)
SELECT
  order_date::date AS order_day,
  COUNT(*) AS orders_that_day,
  SUM(COUNT(*)) OVER (
    ORDER BY order_date::date
    ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
  ) AS rolling_7d_orders
FROM orders
GROUP BY order_day
ORDER BY order_day;


-- Rolling 30 day revenue (daily)
SELECT
  order_date::date AS order_day,
  SUM(total) AS revenue_that_day,
  SUM(SUM(total)) OVER (
    ORDER BY order_date::date
    ROWS BETWEEN 29 PRECEDING AND CURRENT ROW
  ) AS rolling_30d_revenue
FROM orders
GROUP BY order_day
ORDER BY order_day;

-- Moving average 7-days
SELECT
  order_date::date AS order_day,
  SUM(total) AS revenue_that_day,
  AVG(SUM(total)) OVER (
    ORDER BY order_date::date
    ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
  ) AS revenue_7d_moving_avg
FROM orders
GROUP BY order_day
ORDER BY order_day;

-- DATE_FORMAT(): change date format  
SELECT
DATE_FORMAT(order_date,’%Y-%m’) FROM   -- Works with SQL and MySQL
orders



/* NULL Handling and Data Cleaning */

-- IS NULL: Identifies Missing Values
SELECT * FROM orders
WHERE order_date IS NULL;

-- IS NOT NULL : Filters Valid Data
SELECT * FROM orders
WHERE order_date IS NOT NULL;

-- COALESCE() : replaces NULL with default value
SELECT COALESCE(order_date, DATE '1970-01-01') AS order_date_clean
FROM orders;

-- IFNULL(): alternative for null handling
SELECT IFNULL(order_date, DATE '1997-09-30') AS order_date_clean  -- Can be used in SQL and MySQL
FROM orders;

-- TRIM():  remove extra spaces
SELECT TRIM(TRAILING '.' FROM '99.99...') AS cleaned_text;

SELECT TRIM(LEADING '0' FROM '000123') AS cleaned_text;

SELECT TRIM(BOTH '-' FROM '--hello--') AS cleaned_text;

SELECT DISTINCT * FROM orders;



