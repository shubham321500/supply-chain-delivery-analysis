-- setup.sql: builds the database used in this project.
--
-- Data: DataCo Smart Supply Chain dataset (Kaggle, Shashwat Tiwari).
-- Before running, copy DataCoSupplyChainDataset.csv into MySQL's upload folder.
-- To find that folder, run:  SHOW VARIABLES LIKE 'secure_file_priv';
-- Then update the file path in step 2 if yours is different.
--
-- Run once, on a machine where the supply_chain database does not exist yet.

CREATE DATABASE supply_chain;
USE supply_chain;

-- ------------------------------------------------------------
-- 1. Staging table: every column is loaded as text first,
--    so that no row is rejected because of its format.
-- ------------------------------------------------------------
CREATE TABLE staging_orders (
  payment_type        VARCHAR(50),
  days_real           VARCHAR(10),
  days_scheduled      VARCHAR(10),
  benefit_per_order   VARCHAR(30),
  sales_per_customer  VARCHAR(30),
  delivery_status     VARCHAR(50),
  late_risk           VARCHAR(5),
  category_id         VARCHAR(10),
  category_name       VARCHAR(100),
  customer_city       VARCHAR(100),
  customer_country    VARCHAR(100),
  customer_id         VARCHAR(20),
  customer_segment    VARCHAR(50),
  customer_state      VARCHAR(50),
  customer_zipcode    VARCHAR(20),
  department_id       VARCHAR(10),
  department_name     VARCHAR(100),
  latitude            VARCHAR(30),
  longitude           VARCHAR(30),
  market              VARCHAR(50),
  order_city          VARCHAR(100),
  order_country       VARCHAR(100),
  order_customer_id   VARCHAR(20),
  order_date          VARCHAR(30),
  order_id            VARCHAR(20),
  cardprod_id         VARCHAR(20),
  discount            VARCHAR(30),
  discount_rate       VARCHAR(30),
  order_item_id       VARCHAR(20),
  item_price          VARCHAR(30),
  profit_ratio        VARCHAR(30),
  quantity            VARCHAR(10),
  sales               VARCHAR(30),
  item_total          VARCHAR(30),
  order_profit        VARCHAR(30),
  order_region        VARCHAR(100),
  order_state         VARCHAR(100),
  order_status        VARCHAR(50),
  order_zipcode       VARCHAR(20),
  product_id          VARCHAR(20),
  product_category_id VARCHAR(10),
  product_name        VARCHAR(255),
  product_price       VARCHAR(30),
  product_status      VARCHAR(10),
  shipping_date       VARCHAR(30),
  shipping_mode       VARCHAR(50)
);

-- ------------------------------------------------------------
-- 2. Load the CSV. Columns marked @skip are not stored:
--    customer email, names, password and street (personal data),
--    plus product description and image (not needed).
-- ------------------------------------------------------------
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 26.10/Uploads/DataCoSupplyChainDataset.csv'
INTO TABLE staging_orders
CHARACTER SET latin1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(payment_type, days_real, days_scheduled, benefit_per_order, sales_per_customer,
 delivery_status, late_risk, category_id, category_name, customer_city,
 customer_country, @skip, @skip, customer_id, @skip,
 @skip, customer_segment, customer_state, @skip, customer_zipcode,
 department_id, department_name, latitude, longitude, market,
 order_city, order_country, order_customer_id, order_date, order_id,
 cardprod_id, discount, discount_rate, order_item_id, item_price,
 profit_ratio, quantity, sales, item_total, order_profit,
 order_region, order_state, order_status, order_zipcode, product_id,
 product_category_id, @skip, @skip, product_name, product_price,
 product_status, shipping_date, @mode)
SET shipping_mode = TRIM(TRAILING '\r' FROM @mode);

-- ------------------------------------------------------------
-- 3. Clean table: proper data types and only the columns used.
-- ------------------------------------------------------------
CREATE TABLE clean_orders AS
SELECT
  CAST(order_item_id AS UNSIGNED)               AS order_item_id,
  CAST(order_id AS UNSIGNED)                    AS order_id,
  CAST(order_customer_id AS UNSIGNED)           AS customer_id,
  STR_TO_DATE(order_date, '%c/%e/%Y %H:%i')     AS order_date,
  STR_TO_DATE(shipping_date, '%c/%e/%Y %H:%i')  AS shipping_date,
  CAST(days_real AS UNSIGNED)                   AS days_real,
  CAST(days_scheduled AS UNSIGNED)              AS days_scheduled,
  delivery_status,
  CAST(late_risk AS UNSIGNED)                   AS late_risk,
  shipping_mode,
  order_status,
  customer_segment,
  market,
  order_region,
  order_country,
  CAST(product_id AS UNSIGNED)                  AS product_id,
  product_name,
  category_name,
  department_name,
  CAST(quantity AS UNSIGNED)                    AS quantity,
  CAST(sales AS DECIMAL(12,2))                  AS sales,
  CAST(discount AS DECIMAL(12,2))               AS discount,
  CAST(item_total AS DECIMAL(12,2))             AS item_total,
  CAST(order_profit AS DECIMAL(12,2))           AS profit
FROM staging_orders;

-- ------------------------------------------------------------
-- 4. Check. Expected: 180519 rows, 65752 orders, 33054402.04
-- ------------------------------------------------------------
SELECT COUNT(*)                 AS total_rows,
       COUNT(DISTINCT order_id) AS orders,
       SUM(item_total)          AS total_item_sales
FROM clean_orders;