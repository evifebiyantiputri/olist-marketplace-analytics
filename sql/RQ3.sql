-- CHECK PRODUCTS DATASET
SELECT count(*) as total_records,
	count(distinct product_id) as unique_products_id,
	count(distinct product_category_name) as unique_name,
	SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) as null_category
FROM products_dataset

-- CREATE VIEW FOR PRODUCTS WITH CATEGORY ONLY
CREATE VIEW clean_products AS
SELECT *
FROM products_dataset
WHERE product_category_name IS NOT NULL

-- CHECK CLEAN PRODUCTS VIEW DATASET
SELECT count(*) as total_records,
	count(distinct product_id) as unique_products_id,
	count(distinct product_category_name) as unique_name,
	SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) as null_category
FROM clean_products

-- CHECK CATEGORY TRANSLATION DATASET
SELECT count(*) as total_records,
	count(distinct product_category_name) as unique_categories
FROM product_category_name_translation

-- CHECK ORDER ITEM DATASET
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS null_product_id
FROM order_items_dataset

-- CHECK DELIVERY PERFORMANCE VIEW DATASET
SELECT 
	COUNT(*) as total_records,
	COUNT(DISTINCT order_id) as unique_orders	
FROM delivery_performance

-- CHECK LEFT JOIN ORDER ITEM X CLEAN PRODUCTS
SELECT
	COUNT(*) AS total_items,
	SUM(CASE WHEN p.product_id IS NULL THEN 1 ELSE 0 END) as unmatched_products,
	SUM(CASE WHEN p.product_category_name IS NULL THEN 1 ELSE 0 END) as null_categories
FROM order_items_dataset oi
LEFT JOIN clean_products p
ON oi.product_id = p.product_id
	
-- CEK KATEGORI YANG TIDAK ADA TERJEMAHAN
SELECT
    p.product_category_name,
    COUNT(*) AS total_items
FROM order_items_dataset oi
JOIN clean_products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation pct
    ON p.product_category_name = pct.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND pct.product_category_name IS NULL
GROUP BY p.product_category_name;

-- CEK KELENGKAPAN ORDER DI ORDER ITEM DATASET
SELECT
    COUNT(*) AS total_delivery_orders,
    COUNT(DISTINCT dp.order_id) AS unique_delivery_orders,
    COUNT(DISTINCT oi.order_id) AS orders_with_items,
    COUNT(DISTINCT dp.order_id) - COUNT(DISTINCT oi.order_id)
        AS orders_without_items
FROM delivery_performance dp
LEFT JOIN order_items_dataset oi
    ON dp.order_id = oi.order_id;
	
-- =================================================================
-- CRATE VIEW FROM 4 DATASETS
CREATE VIEW rq3_category_delivery AS
SELECT
    dp.order_id,
    dp.order_purchase_timestamp,
    dp.order_delivered_customer_date,
    dp.order_estimated_delivery_date,
    oi.product_id,
    cp.product_category_name,
    COALESCE(
        pct.product_category_name_english,
        cp.product_category_name
    ) AS product_category
FROM delivery_performance dp
INNER JOIN order_items_dataset oi
    ON dp.order_id = oi.order_id
INNER JOIN clean_products cp
    ON oi.product_id = cp.product_id
LEFT JOIN product_category_name_translation pct
    ON cp.product_category_name = pct.product_category_name;
	
-- CHECK THE VIEW (records and uniqe records)
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT product_id) AS unique_products
FROM rq3_category_delivery;

-- CHECK THE VIEW (NULL VALUE)
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS null_product_id,
    SUM(CASE WHEN product_category IS NULL THEN 1 ELSE 0 END) AS null_category,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS null_delivery_date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS null_estimated_date
FROM rq3_category_delivery;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id || '-' || product_id) AS unique_order_product
FROM rq3_category_delivery;

--======================================================================================================
-- ANALYSIS
WITH category_orders AS (
    SELECT
        product_category,
        COUNT(DISTINCT order_id) AS total_orders,
        COUNT(DISTINCT CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN order_id END) AS total_late,
        COUNT(DISTINCT CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN order_id END) AS total_ontime
    FROM rq3_category_delivery
    GROUP BY product_category
)
SELECT
    *,
    ROUND(total_late * 100.0 / total_orders, 2) AS late_delivery_rate
FROM category_orders
ORDER BY total_late DESC;
