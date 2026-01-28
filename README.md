# SQL Data Cleaning & Data Quality Management

This project demonstrates how **SQL is used as a powerful and scalable tool for data cleaning and data quality management**. It covers common real-world data issues and shows practical SQL-based solutions that can be applied across modern data warehouses and analytics pipelines.

The queries focus on writing **clean, maintainable, and production-ready SQL** for preparing data before analysis or reporting.

---

## Why SQL for Data Cleaning?

SQL remains a go-to tool for data cleaning because of:

- **Universality**  
  Works across data warehouses like Snowflake, BigQuery, Redshift, PostgreSQL, MySQL, and on-prem systems.

- **Performance**  
  Optimized for large, set-based operations on millions of rows.

- **Maintainability**  
  Queries can be version-controlled, reused, and scheduled.

- **Integration**  
  Fits seamlessly into BI tools, ETL pipelines, and analytics workflows.

---

## Common Data Quality Issues Addressed

| Data Issue                   | Symptoms                             | SQL Techniques Used                      |
|------------------------------|--------------------------------------|------------------------------------------|
| Duplicate rows               | Inflated counts, incorrect metrics   | `ROW_NUMBER()`, `DISTINCT`, `GROUP BY`   |
| Inconsistent formatting      | Mixed dates, casing, spacing         | `CAST()`, `TRIM()`, `UPPER()`, `LOWER()` |
| Missing or NULL values       | Broken calculations                  | `COALESCE()`, `CASE WHEN`                |
| Outliers & anomalies         | Skewed averages                      | Statistical filtering, CTEs              |
| Incorrect joins              | Missing or duplicated data           | Join validation using LEFT OR INNER JOIN |
| Data type mismatches         | Query errors                         | `CAST()`, `CONVERT()`                    |
| Inconsistent categories      | “US” vs “USA”                        | `CASE` mappings                          |
| Hidden characters            | inconcistent strings                 | `TRIM()`, `REPLACE()`                    |

---

## Data Cleaning Techniques Covered

### Handling Missing Values
- Detecting NULLs using `IS NULL`
- Replacing missing values using `COALESCE` and `CASE`
- Auditing missing data counts

### Duplicate Detection & Removal
- Identifying duplicates with `GROUP BY` and `HAVING`
- Removing duplicates using:
  - `ROW_NUMBER()` window functions
  - `DISTINCT` selection

### Standardizing Data Formats
- Date normalization using `TO_DATE()` and `DATE_TRUNC()`
- Text standardization using `UPPER()`, `INITCAP()`, and `TRIM()`
- Converting inconsistent data types with `CAST()`

### Outlier Detection & Removal
- Statistical identification using `AVG()` and `STDDEV()`
- Filtering outliers using CTEs and `CROSS JOIN`

### Category Mapping & Recoding
- Standardizing inconsistent categorical values using `CASE` statements
- Mapping country and region values to unified formats

### Email & Text Cleaning
- Removing extra spaces
- Validating email formats
- Deduplicating cleaned values using CTEs

### Data Validation
- Range validation using business rules
- Ensuring clean and analysis-ready datasets

---

## SQL Concepts Demonstrated

- Common Table Expressions (CTEs)
- Window functions (`ROW_NUMBER`)
- Aggregations and statistical functions
- Conditional logic (`CASE`)
- Data normalization techniques
- Production-style SQL patterns

---

## Project Purpose

This project showcases the ability to:

- Clean real-world messy data using SQL
- Identify and resolve data quality issues
- Write readable and maintainable SQL queries
- Prepare data for analytics and BI reporting
- Apply best practices used in data analyst and analytics engineer roles

---

## Author

Akash Yadav Naresh
GitHub: https://github.com/Aakash300


