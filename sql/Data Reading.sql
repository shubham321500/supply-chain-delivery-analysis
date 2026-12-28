SELECT * FROM staging_orders LIMIT 10;

-- 2. Is each row one order item? This also shows how many orders there are.
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT order_item_id) AS unique_items,
       COUNT(DISTINCT order_id) AS unique_orders
FROM staging_orders;

-- 3. Are important values missing?
SELECT SUM(order_date = '') AS no_order_date,
       SUM(shipping_date = '') AS no_ship_date,
       SUM(sales = '') AS no_sales,
       SUM(order_zipcode = '') AS no_order_zip
FROM staging_orders;

-- 4. What do the dates look like? We need the format to convert them.
SELECT order_date, shipping_date FROM staging_orders LIMIT 5;