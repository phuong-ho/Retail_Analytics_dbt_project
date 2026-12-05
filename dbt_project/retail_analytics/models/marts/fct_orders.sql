
SELECT
    order_id,
    customer_id,
    customer_unique_id,

    TO_CHAR(order_date, 'YYYYMMDD')::INTEGER AS order_date_key,
    order_date,
    order_month,

    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date,

    total_items,
    total_products,
    total_sellers,

    total_product_value,
    total_freight_value,
    total_order_value,
    total_payment_value,

    payment_count,

    review_count,
    avg_review_score,

    delivery_days,
    delivery_delay_days,
    delivery_performance

    -- CASE
    --     WHEN order_delivered_customer_date IS NULL
    --         THEN 'not_delivered'
    --     WHEN delivery_delay_days > 0
    --         THEN 'late'
    --     WHEN delivery_delay_days = 0
    --         THEN 'on_time'
    --     ELSE 'early'
    -- END AS delivery_performance,

    -- order_purchase_timestamp::DATE AS order_date,

    -- DATE_TRUNC('month', order_purchase_timestamp)::DATE
    --     AS order_month

FROM {{ ref('int_orders_enriched') }}
