-- CHECK PRODUCT  UNIQUENESS
SELECT count(*) as total_records,
	count(distinct product_id) as unique_products_id,
	count(distinct product_category_name) as unique_name,
	SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) as null_category
FROM products_dataset

-- CHECK CATEGORY TRANSLATION UNIQUENESS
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

-- CHECK RELATION BETWEEN PRODUCT BETWEEN TWO TABLES
SELECT
	COUNT(*) AS total_items,
	SUM(CASE WHEN p.product_id IS NULL THEN 1 ELSE 0 END) as unmatched_products,
	SUM(CASE WHEN p.product_category_name IS NULL THEN 1 ELSE 0 END) as null_categories
FROM order_items_dataset oi
LEFT JOIN products_dataset p
ON oi.product_id = p.product_id

-- CEK APAKAH SEMUA KATEGORI MEMILIKI TERJEMAHAN ENGLISH
SELECT
    COUNT(*) AS total_items,
    SUM(CASE WHEN p.product_category_name IS NOT NULL 
		AND pct.product_category_name IS NULL
        THEN 1 ELSE 0 END) AS untranslated_categories
FROM order_items_dataset oi
JOIN products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation pct
    ON p.product_category_name = pct.product_category_name;
	
-- CEK KATEGORI YANG TIDAK ADA TERJEMAHAN
SELECT
    p.product_category_name,
    COUNT(*) AS total_items
FROM order_items_dataset oi
JOIN products_dataset p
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