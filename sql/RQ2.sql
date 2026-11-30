-- check duplicates frequency
SELECT total_duplicates, count(*) as total_appearing
FROM (
SELECT review_id, count(*) as total_duplicates
FROM order_reviews_dataset
GROUP BY review_id
HAVING count(*)>1
ORDER BY count(*) DESC)
GROUP BY total_duplicates

-- cek isi sama
WITH duplicate_reviews AS (
    SELECT
        review_id,
        COUNT(*) AS total_records,
        COUNT(DISTINCT review_score) AS unique_score,
        COUNT(DISTINCT review_comment_title) AS unique_title,
        COUNT(DISTINCT review_comment_message) AS unique_message,
        COUNT(DISTINCT review_creation_date) AS unique_creation_date,
        COUNT(DISTINCT review_answer_timestamp) AS unique_answer_timestamp
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)

SELECT
    COUNT(*) AS total_duplicate_review_ids,
    SUM(
        CASE
            WHEN unique_score <= 1
             AND unique_title <= 1
             AND unique_message <= 1
             AND unique_creation_date <= 1
             AND unique_answer_timestamp <= 1
            THEN 1 ELSE 0
        END
    ) AS identical_review_ids
FROM duplicate_reviews;

-- cek reviewid ke order id
WITH duplicate_reviews AS (
    SELECT
        review_id,
        COUNT(*) AS total_records,
        COUNT(DISTINCT order_id) AS unique_orders
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)

SELECT
    unique_orders,
    COUNT(*) AS total_review_ids
FROM duplicate_reviews
GROUP BY unique_orders
ORDER BY unique_orders;

SELECT *
FROM order_reviews_dataset
WHERE review_id = (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) = 3
    LIMIT 1
);

SELECT
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date
FROM orders_dataset o
JOIN customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_id IN (
    '03310aa823a66056268a3bab36e827fb',
    '53c71d3953507c6239ff73917ed358c9',
    '7813842ae95e8c497fc0233232ae815a'
);

-- CEK APAKAH SETIAP DUPLICATE REVIEW_ID BERASAL DARI SATU CUSTOMER YANG SAMA 
WITH duplicate_reviews AS (
    SELECT
        review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
),
review_customers AS (
    SELECT
        r.review_id,
        COUNT(DISTINCT c.customer_unique_id) AS unique_customers
    FROM order_reviews_dataset r
    JOIN duplicate_reviews d
        ON r.review_id = d.review_id
    JOIN orders_dataset o
        ON r.order_id = o.order_id
    JOIN customers_dataset c
        ON o.customer_id = c.customer_id
    GROUP BY r.review_id
)
SELECT
    unique_customers,
    COUNT(*) AS total_review_ids
FROM review_customers
GROUP BY unique_customers
ORDER BY unique_customers;

-- CEK ORDER STATUS
WITH duplicate_reviews AS (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)
SELECT
    o.order_status,
    COUNT(*) AS total_records
FROM order_reviews_dataset r
JOIN duplicate_reviews d
    ON r.review_id = d.review_id
JOIN orders_dataset o
    ON r.order_id = o.order_id
GROUP BY o.order_status
ORDER BY total_records DESC;

-- CEK DELIVERED OR NOT --------------------------------------------
WITH duplicate_reviews AS (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
),
review_status AS (
    SELECT
        r.review_id,
        COUNT(DISTINCT o.order_status) AS unique_status,
        SUM(CASE WHEN o.order_status = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders,
        SUM(CASE WHEN o.order_status = 'canceled' THEN 1 ELSE 0 END) AS canceled_orders
    FROM order_reviews_dataset r
    JOIN duplicate_reviews d
        ON r.review_id = d.review_id
    JOIN orders_dataset o
        ON r.order_id = o.order_id
    GROUP BY r.review_id
)
SELECT
    CASE
        WHEN delivered_orders > 0 AND canceled_orders > 0
            THEN 'Delivered and Canceled'
        WHEN delivered_orders > 0
            THEN 'Delivered only'
        WHEN canceled_orders > 0
            THEN 'Canceled only'
        ELSE 'Other statuses only'
    END AS status_combination,
    COUNT(*) AS total_review_ids
FROM review_status
GROUP BY status_combination
ORDER BY total_review_ids DESC;

--- PERIKSAN TANGGAL REVIEW DAN TANGGAL PEMBELIAN
WITH duplicate_reviews AS (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
),
review_orders AS (
    SELECT
        r.review_id,
        r.review_creation_date,
        o.order_id,
        o.order_purchase_timestamp
    FROM order_reviews_dataset r
    JOIN duplicate_reviews d
        ON r.review_id = d.review_id
    JOIN orders_dataset o
        ON r.order_id = o.order_id
)
SELECT
    CASE
        WHEN order_purchase_timestamp > review_creation_date
            THEN 'Order purchased after review'
        ELSE 'Order purchased on or before review'
    END AS purchase_timing,
    COUNT(*) AS total_records,
    COUNT(DISTINCT review_id) AS total_review_ids
FROM review_orders
GROUP BY purchase_timing;

-- CEK ORDER STATUS DARI 45 ORDER YANG GA LOGIS 
WITH duplicate_reviews AS (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)
SELECT
    o.order_status,
    COUNT(*) AS total_records,
    COUNT(DISTINCT r.review_id) AS total_review_ids
FROM order_reviews_dataset r
JOIN duplicate_reviews d
    ON r.review_id = d.review_id
JOIN orders_dataset o
    ON r.order_id = o.order_id
WHERE o.order_purchase_timestamp > r.review_creation_date
GROUP BY o.order_status
ORDER BY total_records DESC;

-- CEK BERAPA BANYAK ORDER ID DI DUPLICATED REVIEW ID YANG PURCHASE SEBELUM REVIEW 
WITH duplicate_reviews AS (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
),
review_orders AS (
    SELECT
        r.review_id,
        r.review_creation_date,
        o.order_id,
        o.order_purchase_timestamp
    FROM order_reviews_dataset r
    JOIN duplicate_reviews d
        ON r.review_id = d.review_id
    JOIN orders_dataset o
        ON r.order_id = o.order_id
),
eligible_orders AS (
    SELECT
        review_id,
        SUM(
            CASE
                WHEN order_purchase_timestamp <= review_creation_date
                THEN 1 ELSE 0
            END
        ) AS eligible_order_count
    FROM review_orders
    GROUP BY review_id
)
SELECT
    eligible_order_count,
    COUNT(*) AS total_review_ids
FROM eligible_orders
GROUP BY eligible_order_count
ORDER BY eligible_order_count;

-- CEK RENTANG WAKTU PEMBELIAN ANTARORDER DI SETIAP DUPLICATED REVIEW ID
WITH duplicate_reviews AS (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
),
review_orders AS (
    SELECT
        r.review_id,
        o.order_purchase_timestamp
    FROM order_reviews_dataset r
    JOIN duplicate_reviews d
        ON r.review_id = d.review_id
    JOIN orders_dataset o
        ON r.order_id = o.order_id
),
purchase_range AS (
    SELECT
        review_id,
        COUNT(*) AS total_orders,
        MIN(order_purchase_timestamp) AS first_purchase,
        MAX(order_purchase_timestamp) AS last_purchase
    FROM review_orders
    GROUP BY review_id
)
SELECT
    total_orders,
    ROUND(
        AVG(
            julianday(last_purchase) - julianday(first_purchase)
        ), 2
    ) AS avg_purchase_interval_days,
    MIN(
        julianday(last_purchase) - julianday(first_purchase)
    ) AS min_purchase_interval_days,
    MAX(
        julianday(last_purchase) - julianday(first_purchase)
    ) AS max_purchase_interval_days
FROM purchase_range
GROUP BY total_orders
ORDER BY total_orders;

-- CEK APAKAH DUPLICATED REVIEW ID BERASAL DARI SELLER YANG SAMA ATAU TIDAK
WITH duplicate_reviews AS (
    SELECT review_id
    FROM order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
),
review_order_sellers AS (
    SELECT DISTINCT
        r.review_id,
        r.order_id,
        oi.seller_id
    FROM order_reviews_dataset r
    JOIN duplicate_reviews d
        ON r.review_id = d.review_id
    JOIN order_items_dataset oi
        ON r.order_id = oi.order_id
),
seller_comparison AS (
    SELECT
        review_id,
        COUNT(DISTINCT order_id) AS total_orders,
        COUNT(DISTINCT seller_id) AS total_sellers
    FROM review_order_sellers
    GROUP BY review_id
)
SELECT
    total_orders,
    total_sellers,
    COUNT(*) AS total_review_ids
FROM seller_comparison
GROUP BY total_orders, total_sellers
ORDER BY total_orders, total_sellers;

-- =======================DIHAPUS AJA DUPLIKATNYA====================
WITH review_counts AS (
    SELECT
        review_id,
        COUNT(*) AS review_count
    FROM order_reviews_dataset
    GROUP BY review_id
)
SELECT
    (SELECT COUNT(*) FROM order_reviews_dataset) AS total_records,
    SUM(review_count) AS total_records_from_groups,
    COUNT(*) AS total_review_ids,
    SUM(CASE WHEN review_count = 1 THEN 1 ELSE 0 END) AS unique_review_ids,
    SUM(CASE WHEN review_count > 1 THEN 1 ELSE 0 END) AS duplicate_review_ids,
    SUM(CASE WHEN review_count > 1 THEN review_count ELSE 0 END) AS records_with_duplicate_review_ids
FROM review_counts;

-- CEK APAKAH REVIEW ID UNIK PUNYA ORDER ID YANG UNIK JUGA
WITH unique_reviews AS (
    SELECT *
    FROM order_reviews_dataset
    WHERE review_id IN (
        SELECT review_id
        FROM order_reviews_dataset
        GROUP BY review_id
        HAVING COUNT(*) = 1
    )
)
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT review_id) AS unique_review_ids,
    COUNT(DISTINCT order_id) AS unique_order_ids,
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_order_records
FROM unique_reviews;

-- HAPUS ORDER ID DUPLIKAT, NYISAIN SATU MASING MASING DARI TANGGAL TEBARU
CREATE VIEW clean_reviews AS
SELECT *
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY order_id
            ORDER BY review_creation_date DESC
        ) AS rn
    FROM order_reviews_dataset
    WHERE review_id IN (
        SELECT review_id
        FROM order_reviews_dataset
        GROUP BY review_id
        HAVING COUNT(*) = 1
    )
)
WHERE rn = 1;

-- CEK DUPLIKASI LAGI
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT review_id) AS unique_review_ids,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM clean_reviews;

-- ========================================================================
-- CHECK NULL
SELECT 
count(*) as total_order,
count(*) - count(order_id) as null_order_id,
count(*) - count(review_score) as null_score
FROM clean_reviews

-- DATA SELECTION & JOINING
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT dp.order_id) AS unique_orders,
    COUNT(DISTINCT cr.review_id) AS unique_reviews
FROM delivery_performance dp
INNER JOIN clean_reviews cr
    ON dp.order_id = cr.order_id;

-- ================================================================
-- CREATE VIEW FOR JOIN REVIEW AND ORDER TABLE
CREATE VIEW delivery_review AS
SELECT
    dp.order_id,
    dp.order_purchase_timestamp,
    dp.order_delivered_customer_date,
    dp.order_estimated_delivery_date,

    CASE
        WHEN dp.order_delivered_customer_date
             <= dp.order_estimated_delivery_date
        THEN 'On-time'
        ELSE 'Late'
    END AS delivery_status,

    cr.review_id,
    cr.review_score,
    cr.review_creation_date,
    cr.review_answer_timestamp

FROM delivery_performance dp
INNER JOIN clean_reviews cr
    ON dp.order_id = cr.order_id;
-- ==============================================================================
-- GROUPING + TOTAL + AVG
SELECT delivery_status,
    COUNT(*) AS total_orders,
	round(AVG(review_score), 2) as average_review_score
FROM delivery_review
GROUP BY delivery_status;

-- =======================================================================
-- TOTAL ORDERS PER REVIEW SCORE AND DELIVERY STATUS
SELECT
review_score,
delivery_status,
COUNT (*) as total_orders,
ROUND(COUNT(*) * 100.0/SUM(COUNT(*)) 
   OVER (PARTITION BY CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date
   THEN 'On-time'
   ELSE 'Late'
   END), 2) AS percentage
FROM delivery_review
GROUP BY review_score, delivery_status
ORDER BY delivery_status