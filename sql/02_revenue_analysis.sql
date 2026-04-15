-- order revenue table for revenue analysis
CREATE OR REPLACE TABLE `revenueradar-493316.olist_ecommerce.order_revenue` AS
SELECT 
    order_id,

    -- total revenue per order
    SUM(total_item_value) AS order_revenue,

    -- Number of items
    COUNT(order_item_id) AS total_items

FROM `revenueradar-493316.olist_ecommerce.clean_order_items`
GROUP BY order_id;

SELECT *
FROM `revenueradar-493316.olist_ecommerce.order_revenue`
LIMIT 10;