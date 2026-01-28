-- Schema for testing the cleaning scripts (PostgreSQL / Snowflake like Structure)

CREATE TABLE IF NOT EXISTS customers (
  customer_id INT,
  first_name  VARCHAR(100),
  country     VARCHAR(100),
  email       VARCHAR(255),
  phone       VARCHAR(50),
  total_spent NUMERIC(12,2)
);

CREATE TABLE IF NOT EXISTS orders (
  id          INT,
  customer_id INT,
  order_date  DATE,
  total       NUMERIC(12,2),
  order_status VARCHAR(50),
  updated_at  TIMESTAMP
);

CREATE TABLE IF NOT EXISTS sales (
  sale_id      INT,
  sales_amount NUMERIC(12,2)
);


CREATE TABLE IF NOT EXISTS country_mapping (
  raw_country      VARCHAR(100),
  standard_country VARCHAR(100)
);
