
WITH order_items AS (

    SELECT *
    FROM {{ ref('stg_order_items') }}

),

products AS (

    SELECT *
    FROM {{ ref('stg_products') }}

),

sellers AS (

    SELECT *
    FROM {{ ref('stg_sellers') }}

),

category_translation AS (

    SELECT *
    FROM {{ ref('stg_category_translation') }}

)

SELECT
    oi.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id,

    p.product_category_name,
    ct.product_category_name_english,

    s.seller_city,
    s.seller_state,

    oi.shipping_limit_date,
    oi.price,
    oi.freight_value,

    oi.price + oi.freight_value AS item_total_value

FROM order_items oi

LEFT JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN sellers s
    ON oi.seller_id = s.seller_id

LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name
