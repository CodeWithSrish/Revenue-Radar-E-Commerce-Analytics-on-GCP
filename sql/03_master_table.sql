-- master table
CREATE OR REPLACE TABLE `revenueradar-493316.olist_ecommerce.master_orders` AS

SELECT
    o.order_id,
    o.customer_id,
    o.order_status,

    -- Time features
    o.order_purchase_ts,
    o.order_date,
    o.order_year,
    o.order_month,

    -- NEW: delivery metrics
    CASE 
        WHEN o.order_delivered_ts IS NOT NULL THEN TIMESTAMP_DIFF(o.order_delivered_ts, o.order_purchase_ts, DAY)
    END AS delivery_days,

    CASE
    WHEN o.order_delivered_ts IS NULL THEN 'Not Delivered'
    WHEN o.order_delivered_ts > o.order_estimated_ts THEN 'Delayed'
    ELSE 'On Time'
    END AS delivery_status,

    -- Customer info
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,

    -- Revenue metrics
    COALESCE(r.order_revenue, 0) AS order_revenue, # to handle null values coalesce is used
    r.total_items,

    -- Segmentation
    CASE 
        WHEN r.order_revenue > 500 THEN 'High Value'
        WHEN r.order_revenue BETWEEN 100 AND 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_value_segment

FROM `revenueradar-493316.olist_ecommerce.clean_orders` o

LEFT JOIN `revenueradar-493316.olist_ecommerce.customers` c
ON o.customer_id = c.customer_id

LEFT JOIN `revenueradar-493316.olist_ecommerce.order_revenue` r
ON o.order_id = r.order_id;

SELECT *
FROM `revenueradar-493316.olist_ecommerce.master_orders`
LIMIT 10;

-- customer segmentation table 
CREATE OR REPLACE TABLE `revenueradar-493316.olist_ecommerce.customer_segments` AS

SELECT
    customer_unique_id,
    SUM(order_revenue) AS total_spent,
    COUNT(order_id) AS total_orders,

    CASE
        WHEN SUM(order_revenue) > 1000 THEN 'High Value Customer'
        WHEN SUM(order_revenue) BETWEEN 300 AND 1000 THEN 'Medium Value Customer'
        ELSE 'Low Value Customer'
    END AS customer_segment

FROM `revenueradar-493316.olist_ecommerce.master_orders`

GROUP BY customer_unique_id;
