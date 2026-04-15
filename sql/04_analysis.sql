
-- Total Revenue + Orders + AOV
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(order_revenue) AS total_revenue,
    AVG(order_revenue) AS avg_order_revenue
FROM `revenueradar-493316.olist_ecommerce.master_orders`;

-- Revenue trend over time
SELECT 
    order_year,
    order_month,
    SUM(order_revenue) AS monthly_revenue
FROM `revenueradar-493316.olist_ecommerce.master_orders`
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- Revenue by State (Geography)
SELECT 
    customer_state,
    SUM(order_revenue) AS state_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM `revenueradar-493316.olist_ecommerce.master_orders`
GROUP BY customer_state
ORDER BY state_revenue DESC;

-- Customer Segmentation
SELECT
    order_value_segment,
    COUNT(*) AS total_orders,
    SUM(order_revenue) AS total_revenue
FROM `revenueradar-493316.olist_ecommerce.master_orders`
GROUP BY order_value_segment;

-- Top Customers
SELECT 
    customer_unique_id,
    SUM(order_revenue) AS total_spent,
    COUNT(DISTINCT order_id) AS total_orders
FROM `revenueradar-493316.olist_ecommerce.master_orders`
GROUP BY customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

-- High-Value Customers
SELECT 
    customer_unique_id,
    SUM(order_revenue) AS total_spent,
    COUNT(DISTINCT order_id) AS total_orders
FROM `revenueradar-493316.olist_ecommerce.master_orders`
WHERE order_value_segment = 'High Value'
GROUP BY customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

-- Delivery performance by status 
SELECT
    delivery_status,
    COUNT(*) AS total_orders,
    AVG(delivery_days) AS avg_delivery_time
FROM `revenueradar-493316.olist_ecommerce.master_orders`
GROUP BY delivery_status;


