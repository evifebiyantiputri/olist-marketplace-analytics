-- CHECK DELIVERY PERFORMANCE
SELECT
	COUNT(*) as total_records,
	COUNT(DISTINCT order_id) as unique_order,
	SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) as total_null
FROM delivery_performance

--CHECK CUSTOMERS DATASET
SELECT
	COUNT(*) as total_records,
	COUNT(DISTINCT customer_id) as unique_customer_id,
	COUNT(DISTINCT customer_unique_id) as total_customer,
	SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) as null_cust_id,
	SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) as null_cust_state,
	COUNT(DISTINCT customer_state) as total_state
FROM customers_dataset

--CHECK IF ALL ORDER IN DELIVERY PERFOMANCE WERE IN customers_dataset
SELECT
	dp.customer_id as unmatch_order
FROM delivery_performance dp
LEFT JOIN customers_dataset c
	ON dp.customer_id = c.customer_id
WHERE c.customer_id IS NULL

-- MAKE VIEW DATASET
CREATE VIEW rq5_cust_location_delivery AS
SELECT
	dp.order_id,
	c.customer_id,
	c.customer_unique_id,
	c.customer_state,
	dp.order_purchase_timestamp,
	dp.order_delivered_customer_date,
	dp.order_estimated_delivery_date
FROM delivery_performance dp
INNER JOIN customers_dataset c
	ON dp.customer_id = c.customer_id
	
--CHECK VIEW DATASET
SELECT 
	COUNT(*) as total_records,
	COUNT(DISTINCT customer_state) as total_states,
	COUNT(DISTINCT customer_unique_id) as total_customer,
	COUNT(DISTINCT order_id) as total_order
FROM rq5_cust_location_delivery

--ANALYSIS ===============================================
WITH states_orders AS(
SELECT 
	customer_state,
	COUNT(DISTINCT order_id) AS total_orders,
	COUNT(DISTINCT CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date 
		THEN order_id END) AS on_time_orders,
	COUNT(DISTINCT CASE WHEN order_delivered_customer_date > order_estimated_delivery_date 
		THEN order_id END) AS late_orders
FROM rq5_cust_location_delivery
GROUP BY customer_state)

SELECT
	*,
	ROUND(late_orders*100.0/total_orders, 2) AS late_rate
FROM states_orders
ORDER BY late_orders DESC
