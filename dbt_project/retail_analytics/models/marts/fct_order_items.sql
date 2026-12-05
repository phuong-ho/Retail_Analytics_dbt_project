
SELECT
    oi.order_id,
    oi.order_item_id,

    TO_CHAR(o.order_purchase_timestamp::DATE, 'YYYYMMDD')::INTEGER AS order_date_key,

    o.order_purchase_timestamp,
    o.order_purchase_timestamp::DATE AS order_date,
    DATE_TRUNC('month', o.order_purchase_timestamp)::DATE
        AS order_month,

    oi.product_id,
    oi.seller_id,

    oi.product_category_name,
    oi.product_category_name_english,

    oi.seller_city,
    oi.seller_state,

    oi.price,
    oi.freight_value,
    oi.item_total_value

FROM {{ ref('int_order_items_enriched') }} oi

LEFT JOIN {{ ref('int_orders_enriched') }} o
    ON oi.order_id = o.order_id
