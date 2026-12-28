
-- USE supply_chain;
select * from clean_orders;
-- 1.
-- SELECT COUNT(DISTINCT customer_id) as total_customers,
--        COUNT(DISTINCT order_id) as total_orders,
--        COUNT(DISTINCT order_item_id) as total_order_items
-- FROM clean_orders;

-- 2.
-- select SUM(sales) as total_sales,
--        SUM(discount) as total_discount,
--        SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        (SUM(profit) / SUM(item_total))*100 as profit_margin
-- from clean_orders;

-- 3a.
-- SELECT DATE_FORMAT(order_date,'%Y-%m') as order_month,
--        COUNT(DISTINCT order_id) as total_orders,
--        SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        SUM(item_total) / COUNT(DISTINCT order_id) as sales_per_order
-- FROM clean_orders
-- GROUP BY order_month
-- ORDER BY order_month;

-- 3b. "Data from Oct 2017 looks unreliable: items per order falls from ~3 to 1 and product range shrinks sharply. Sales trends use data to Sep 2017."

-- SELECT DATE_FORMAT(order_date,'%Y-%m') as order_month,
--        COUNT(DISTINCT order_id) as total_orders,
--        COUNT(order_item_id) / COUNT(DISTINCT order_id) as items_per_order,
--        AVG(item_total) as average_item_value,
--        COUNT(DISTINCT product_id) as unique_products, 
--        SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        SUM(item_total) / COUNT(DISTINCT order_id) as sales_per_order
-- FROM clean_orders
-- WHERE order_date >= '2017-07-01'
-- GROUP BY order_month
-- ORDER BY order_month;

-- 4. 
--  SELECT delivery_status,
--         COUNT(DISTINCT order_id) as total_orders,
--         ROUND((COUNT(DISTINCT order_id)/ (SELECT COUNT(DISTINCT order_id) FROM clean_orders))*100,2) AS percent_of_orders
--  FROM clean_orders
--  GROUP BY delivery_status
--  ORDER BY total_orders DESC;

-- 5.
-- SELECT delivery_status,
--        COUNT(DISTINCT order_id) AS total_orders,
--        ROUND(100 * COUNT(DISTINCT order_id)
--              / (SELECT COUNT(DISTINCT order_id)
--                 FROM clean_orders
--                 WHERE delivery_status <> 'Shipping canceled'), 2) AS pct_of_orders
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping canceled'
-- GROUP BY delivery_status
-- ORDER BY total_orders DESC;
-- 6. and 7.

-- WITH orders AS (
--     SELECT DISTINCT order_id, shipping_mode, delivery_status, days_scheduled, days_real
--     FROM clean_orders
--     WHERE delivery_status <> 'Shipping canceled'
-- )
-- SELECT shipping_mode, 
--        COUNT(*) as total_orders,
--        ROUND(AVG(delivery_status = 'Late delivery')*100,2) as late_pct,
--        ROUND(AVG(days_real),2) as avg_actual_days,
--        ROUND(AVG(days_scheduled),2) as avg_promised_days
-- FROM orders
-- GROUP BY shipping_mode
-- ORDER BY late_pct DESC
-- SELECT shipping_mode,
--        SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        SUM(CASE WHEN delivery_status = 'Late delivery' 
--                 THEN item_total ELSE 0 END) as late_delivery_sales,
--        ROUND(SUM(CASE WHEN delivery_status = 'Late delivery' then item_total ELSE 0 END) * 100 / SUM(item_total),2) as late_sales_perc
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping canceled'
-- GROUP BY shipping_mode
-- ORDER BY late_delivery_sales DESC

-- 8.
-- WITH orders AS (
--     SELECT DISTINCT order_id, market, order_region, delivery_status
--     FROM clean_orders
--     WHERE delivery_status <> 'Shipping canceled'
-- )
-- SELECT market, 
--        order_region,
--        COUNT(*) AS total_orders,
--        SUM(delivery_status = 'Late delivery') AS late_orders,
--        ROUND(AVG(delivery_status = 'Late delivery') * 100, 2) AS late_pct
-- FROM orders
-- GROUP BY market,order_region
-- ORDER BY late_pct DESC

-- 9.
-- WITH orders AS (
--     SELECT DISTINCT order_id, DATE_FORMAT(order_date,'%Y-%m') as order_month,
--            delivery_status FROM clean_orders
--            WHERE delivery_status <> 'Shipping Canceled'
-- )
-- SELECT order_month,
--        COUNT(DISTINCT order_id) as total_orders,
--        SUM(delivery_status = 'Late Delivery') as late_orders,
--        ROUND(SUM(delivery_status = 'Late Delivery')*100/COUNT(DISTINCT order_id),2) as late_perc
-- FROM orders
-- GROUP BY order_month
-- ORDER BY order_month;

-- 10.
-- -- WITH orders AS (
-- --     SELECT DISTINCT order_id, DAYNAME(order_date) as weekday_name, WEEKDAY(order_date) as day_no,
-- --     delivery_status FROM clean_orders
-- --     WHERE delivery_status <> 'Shipping Canceled'
-- -- )
-- -- SELECT weekday_name,
-- --        COUNT(DISTINCT order_id) as total_orders,
-- --        SUM(delivery_status = 'Late Delivery') as late_orders,
-- --        ROUND(SUM(delivery_status = 'Late Delivery')*100/COUNT(DISTINCT order_id),2) as late_perc
-- -- FROM orders
-- -- GROUP BY day_no, weekday_name 
-- -- ORDER BY day_no

-- WITH orders AS (
--     SELECT DISTINCT order_id, MONTHNAME(order_date) AS month_name, MONTH(order_date) AS month_no,
--     delivery_status FROM clean_orders
--     WHERE delivery_status <> 'Shipping Canceled'
-- )
-- SELECT month_name,
--        COUNT(DISTINCT order_id) as total_orders,
--        SUM(delivery_status = 'Late Delivery') as late_orders,
--        ROUND(SUM(delivery_status = 'Late Delivery')*100/COUNT(DISTINCT order_id),2) as late_perc
-- FROM orders
-- GROUP BY month_no, month_name 
-- ORDER BY month_no

-- 11. and 12.
-- SELECT CASE WHEN delivery_status = 'Late Delivery' THEN 'Late' ELSE 'Not Late' END AS delivery_group,
--        SUM(item_total) AS net_sales,
--        SUM(profit) as total_profit,
--        ROUND(SUM(profit) * 100 / SUM(item_total),2) as profit_perc
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping Canceled'
-- GROUP BY delivery_group
-- ORDER BY profit_perc DESC

-- 13.
-- SELECT COUNT(DISTINCT order_id) as cancelled_orders,
--        SUM(item_total) as cancelled_sales,
--        SUM(profit) as cancelled_profit,
--        ROUND((SUM(item_total) *100/ (SELECT SUM(item_total) from clean_orders)),2) AS perc_of_all_sales
-- FROM clean_orders
-- WHERE delivery_status = 'Shipping Canceled'

-- 14.
-- SELECT department_name,
--        category_name,
--        SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        ROUND(SUM(profit) *100/ SUM(item_total),2) AS profit_margin_pct
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping Canceled'
-- GROUP BY department_name, category_name
-- ORDER BY total_profit DESC

-- 15.
-- SELECT product_name, SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        ROUND((SUM(profit)*100 / SUM(item_total)),2) as profit_perc
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping Canceled'
-- GROUP BY product_name
-- ORDER BY total_profit 
-- LIMIT 10;

-- SELECT product_name, SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        ROUND((SUM(profit)*100 / SUM(item_total)),2) as profit_perc
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping Canceled'
-- GROUP BY product_name
-- ORDER BY total_profit DESC 
-- LIMIT 10;

-- 16.
-- SELECT (CASE 
--        WHEN ROUND(discount * 100 / sales) = 0 THEN 'No Discount'
--        WHEN ROUND(discount * 100 / sales) BETWEEN 1 AND 5 THEN 'Low'
--        WHEN ROUND(discount * 100 / sales) BETWEEN 6 AND 15 THEN 'Medium'
--        ELSE 'High' END) AS discount_band,
--        COUNT(*) as total_items,
--        SUM(profit<0) as loss_items,
--        ROUND(SUM(profit<0) * 100 / COUNT(*),2) as loss_item_perc,
--        ROUND((SUM(profit)*100 / SUM(item_total)),2) as profit_perc
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping Canceled'
-- GROUP BY discount_band
-- ORDER BY MIN(discount / sales)

-- 17
-- WITH products AS (
--     SELECT product_name, SUM(item_total) as net_sales
--     FROM clean_orders
--     WHERE delivery_status <> 'Shipping Canceled'
--     GROUP BY product_name
-- ),
-- ranked AS(
--     SELECT product_name,
--        net_sales,
--        SUM(net_sales) OVER (ORDER BY net_sales DESC) as run_total,
--        ROUND(SUM(net_sales) OVER (ORDER BY net_sales DESC) * 100 / SUM(net_sales) OVER (),2) AS run_perc
--     FROM products
--  )
-- SELECT product_name, net_sales, run_perc,
--        (CASE 
--        WHEN run_perc <= 80 THEN 'Class A'
--        WHEN run_perc <= 95 THEN 'Class B'
--        ELSE 'Class C' END) as product_category
-- FROM ranked
-- ORDER BY net_sales DESC

-- 18.
-- SELECT customer_segment,
--        COUNT(DISTINCT customer_id) as total_customers,
--        COUNT(DISTINCT order_id) as total_orders,
--        SUM(item_total) as net_sales,
--        SUM(profit) as total_profit,
--        ROUND(SUM(item_total) / COUNT(DISTINCT customer_id),2) as sales_per_customer
-- FROM clean_orders
-- WHERE delivery_status <> 'Shipping Canceled'
-- GROUP BY customer_segment
-- ORDER BY net_sales DESC

-- 19.
-- WITH customers AS (
--     SELECT customer_id,
--            COUNT(DISTINCT order_id) AS order_count
--     FROM clean_orders
--     WHERE delivery_status <> 'Shipping Canceled'
--     GROUP BY customer_id
-- ) 
-- SELECT COUNT(*) AS total_customers,
--        SUM(order_count > 1) AS repeat_customers,
--        ROUND(SUM(order_count > 1) * 100 / COUNT(*), 2) AS repeat_pct
-- FROM customers;

WITH orders AS (
    SELECT DISTINCT customer_id, order_id, order_date, delivery_status
    FROM clean_orders
    WHERE delivery_status <> 'Shipping Canceled'
),
ranked AS (
    SELECT customer_id, order_id, delivery_status, order_date,
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date, order_id) AS rnk_order,
    COUNT(*) OVER (PARTITION BY customer_id) AS order_count
    FROM orders
)
SELECT
       CASE WHEN delivery_status = 'Late Delivery'
            THEN 'Late' ELSE 'Not late' END AS first_order_group,
       COUNT(*) AS customers,
       SUM(order_count > 1) AS returned,
       ROUND(SUM(order_count > 1) * 100 / COUNT(*), 2) AS return_pct
from ranked
WHERE rnk_order = 1
AND order_date < '2017-01-01'
GROUP BY first_order_group;






