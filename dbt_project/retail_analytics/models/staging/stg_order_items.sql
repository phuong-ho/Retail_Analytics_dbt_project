
SELECT
    TRIM(order_id) AS order_id,

    NULLIF(order_item_id, '')::INTEGER
        AS order_item_id,

    TRIM(product_id) AS product_id,
    TRIM(seller_id) AS seller_id,

    NULLIF(shipping_limit_date, '')::TIMESTAMP
        AS shipping_limit_date,

    NULLIF(price, '')::NUMERIC(12,2)
        AS price,

    NULLIF(freight_value, '')::NUMERIC(12,2)
        AS freight_value

FROM {{ source('olist', 'order_items') }}
