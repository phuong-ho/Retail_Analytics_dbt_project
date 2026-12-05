
WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

),

customers AS (

    SELECT *
    FROM {{ ref('stg_customers') }}

),

order_items AS (

    SELECT
        order_id,
        COUNT(*) AS total_items,
        COUNT(DISTINCT product_id) AS total_products,
        COUNT(DISTINCT seller_id) AS total_sellers,
        SUM(price) AS total_product_value,
        SUM(freight_value) AS total_freight_value,
        SUM(item_total_value) AS total_order_value
    FROM {{ ref('int_order_items_enriched') }}
    GROUP BY order_id

),

payments AS (

    SELECT
        order_id,
        COUNT(*) AS payment_count,
        SUM(payment_value) AS total_payment_value
    FROM {{ ref('stg_payments') }}
    GROUP BY order_id

),

reviews AS (

    SELECT
        order_id,
        COUNT(*) AS review_count,
        AVG(review_score) AS avg_review_score
    FROM {{ ref('stg_reviews') }}
    GROUP BY order_id

)

SELECT
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,

    o.order_status,
    o.order_purchase_timestamp,
    o.order_purchase_timestamp::DATE AS order_date,
    DATE_TRUNC('month', o.order_purchase_timestamp)::DATE AS order_month,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    COALESCE(oi.total_items, 0) AS total_items,
    COALESCE(oi.total_products, 0) AS total_products,
    COALESCE(oi.total_sellers, 0) AS total_sellers,
    COALESCE(oi.total_product_value, 0) AS total_product_value,
    COALESCE(oi.total_freight_value, 0) AS total_freight_value,
    COALESCE(oi.total_order_value, 0) AS total_order_value,

    COALESCE(p.payment_count, 0) AS payment_count,
    COALESCE(p.total_payment_value, 0) AS total_payment_value,

    COALESCE(r.review_count, 0) AS review_count,
    r.avg_review_score,

    CASE
        WHEN o.order_delivered_customer_date IS NOT NULL
        THEN o.order_delivered_customer_date::DATE
             - o.order_purchase_timestamp::DATE
    END AS delivery_days,

    CASE
        WHEN o.order_delivered_customer_date IS NOT NULL
         AND o.order_estimated_delivery_date IS NOT NULL
        THEN o.order_delivered_customer_date::DATE
             - o.order_estimated_delivery_date::DATE
    END AS delivery_delay_days,

    CASE
        WHEN o.order_delivered_customer_date IS NULL
            THEN 'not_delivered'
        WHEN (o.order_delivered_customer_date::DATE
             - o.order_estimated_delivery_date::DATE) > 0
            THEN 'late'
        WHEN (o.order_delivered_customer_date::DATE
             - o.order_estimated_delivery_date::DATE) = 0
            THEN 'on_time'
        ELSE 'early'
    END AS delivery_performance

FROM orders o

LEFT JOIN customers c
    ON o.customer_id = c.customer_id

LEFT JOIN order_items oi
    ON o.order_id = oi.order_id

LEFT JOIN payments p
    ON o.order_id = p.order_id

LEFT JOIN reviews r
    ON o.order_id = r.order_id
