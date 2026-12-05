-- CHECK ON ORDER ITEM DATASET ==========================================================
SELECT
	COUNT(*) AS total_records,
	COUNT(DISTINCT order_id) AS total_orders,
	COUNT(DISTINCT seller_id) AS total_sellers,
	SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS total_null_order_id,
	SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS total_null_seller_id
FROM order_items_dataset


-- CHECK DELIVERY PERFORMANCE VIEW DATASET ==============================================
SELECT 
	COUNT(*) AS total_records,
	COUNT(DISTINCT order_id) AS unique_order,
	SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS total_null_order_id
FROM delivery_performance

-- CHECK ORDER AND ORDER ITEM MATCHING ===================================================
SELECT
	COUNT(DISTINCT dp.order_id) AS total_order,
	COUNT(DISTINCT CASE WHEN oi.order_id IS NULL THEN dp.order_id END) AS no_match_order_id
FROM delivery_performance dp
LEFT JOIN order_items_dataset oi
ON oi.order_id = dp.order_id

-- CREATE VIEW DATASET ====================================================================
CREATE VIEW rq4_seller_delivery AS
SELECT
    dp.order_id,
    dp.order_purchase_timestamp,
    dp.order_delivered_customer_date,
    dp.order_estimated_delivery_date,
    oi.seller_id
FROM delivery_performance dp
INNER JOIN order_items_dataset oi
    ON dp.order_id = oi.order_id;
	
-- CHECK ON THE VIEW DATASET
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT seller_id) AS unique_sellers
FROM rq4_seller_delivery;

-- ANALYSIS ==============================================================
WITH seller_orders AS(
SELECT 
	seller_id,
	COUNT(DISTINCT order_id) AS total_orders,
	COUNT(DISTINCT CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date 
		THEN order_id END) AS on_time_orders,
	COUNT(DISTINCT CASE WHEN order_delivered_customer_date > order_estimated_delivery_date 
		THEN order_id END) AS late_orders
FROM rq4_seller_delivery
GROUP BY seller_id)

SELECT
	*,
	ROUND(late_orders*100.0/total_orders, 2) AS late_rate
FROM seller_orders
ORDER BY late_orders DESC

