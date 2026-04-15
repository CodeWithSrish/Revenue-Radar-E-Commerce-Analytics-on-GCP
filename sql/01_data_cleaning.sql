-- clean orders table
CREATE OR REPLACE TABLE `revenueradar-493316.olist_ecommerce.clean_orders` AS

SELECT
    order_id,
    customer_id,
    order_status,

    -- Convert timestamps properly
    TIMESTAMP(order_purchase_timestamp) AS order_purchase_ts,
    TIMESTAMP(order_approved_at) AS order_approved_ts,
    TIMESTAMP(order_delivered_carrier_date) AS order_carrier_ts,
    TIMESTAMP(order_delivered_customer_date) AS order_delivered_ts,
    TIMESTAMP(order_estimated_delivery_date) AS order_estimated_ts,
    TIMESTAMP_DIFF(TIMESTAMP(order_delivered_customer_date), TIMESTAMP(order_purchase_timestamp), DAY) AS delivery_days,

    -- Extract useful features
    DATE(order_purchase_timestamp) AS order_date,
    EXTRACT(YEAR FROM TIMESTAMP(order_purchase_timestamp)) AS order_year,
    FORMAT_DATE('%B', DATE(order_purchase_timestamp)) AS order_month,
    EXTRACT(MONTH FROM TIMESTAMP(order_purchase_timestamp)) AS order_month_num

FROM `revenueradar-493316.olist_ecommerce.orders`;

SELECT *
FROM `revenueradar-493316.olist_ecommerce.clean_orders`
LIMIT 10;

-- clean order items table
CREATE OR REPLACE TABLE `revenueradar-493316.olist_ecommerce.clean_order_items` AS
SELECT 
    order_id,
    order_item_id,
    product_id,
    seller_id,
    
    -- price components
    price,
    freight_value,

    -- total item value 
    (price + freight_value) AS total_item_value,
    
    -- timestamp cleaning
    TIMESTAMP(shipping_limit_date) AS shipping_limit_ts

FROM `revenueradar-493316.olist_ecommerce.order_items`;

SELECT *
FROM `revenueradar-493316.olist_ecommerce.order_items`
LIMIT 10;

