
SELECT
    TRIM(order_id) AS order_id,
    TRIM(customer_id) AS customer_id,

    -- Standardize status
    LOWER(TRIM(order_status)) AS order_status,

    -- Convert timestamps
    NULLIF(order_purchase_timestamp, '')::TIMESTAMP
        AS order_purchase_timestamp,

    NULLIF(order_approved_at, '')::TIMESTAMP
        AS order_approved_at,

    NULLIF(order_delivered_carrier_date, '')::TIMESTAMP
        AS order_delivered_carrier_date,

    NULLIF(order_delivered_customer_date, '')::TIMESTAMP
        AS order_delivered_customer_date,

    NULLIF(order_estimated_delivery_date, '')::TIMESTAMP
        AS order_estimated_delivery_date

FROM {{ source('olist', 'orders') }}
