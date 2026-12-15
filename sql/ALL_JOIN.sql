CREATE VIEW all_join as
SELECT
	dp.order_id,
	dp.customer_id,
	dp.order_purchase_timestamp as purchase_time,
	dp.order_delivered_customer_date as delivered_time,
	dp.order_estimated_delivery_date as estimated_time,
	dr.delivery_status,
	dr.review_score,
	rq3.product_category,
	rq4.seller_id,
	rq5.customer_unique_id,
	rq5.customer_state
FROM delivery_performance dp
LEFT JOIN delivery_review dr
	ON dp.order_id = dr.order_id
LEFT JOIN rq3_category_delivery rq3
	ON dp.order_id = rq3.order_id
INNER JOIN rq4_seller_delivery rq4
	ON dp.order_id = rq4.order_id
INNER JOIN rq5_cust_location_delivery rq5
	ON dp.order_id = rq5.order_id

SELECT COUNT(*)
FROM delivery_performance


SELECT COUNT(*)
FROM delivery_review
LIMIT 5

SELECT COUNT(*)
FROM rq3_category_delivery


SELECT COUNT(*)
FROM rq4_seller_delivery
LIMIT 5

SELECT COUNT(*)
FROM rq5_cust_location_delivery
LIMIT 5

--drop view all_join
SELECT COUNT(DISTINCT order_id)
FROM all_join
LIMIT 5

SELECT
	COUNT(DISTINCT dp.order_id)
FROM delivery_performance dp
LEFT JOIN delivery_review dr
	ON dp.order_id = dr.order_id
LEFT JOIN rq3_category_delivery rq3
	ON dp.order_id = rq3.order_id
INNER JOIN rq4_seller_delivery rq4
	ON dp.order_id = rq4.order_id
INNER JOIN rq5_cust_location_delivery rq5
	ON dp.order_id = rq5.order_id