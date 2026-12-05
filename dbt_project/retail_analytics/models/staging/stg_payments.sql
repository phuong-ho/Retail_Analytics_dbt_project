
SELECT
    TRIM(order_id) AS order_id,

    NULLIF(payment_sequential, '')::INTEGER
        AS payment_sequential,

    LOWER(TRIM(payment_type)) AS payment_type,

    NULLIF(payment_installments, '')::INTEGER
        AS payment_installments,

    NULLIF(payment_value, '')::NUMERIC(12,2)
        AS payment_value

FROM {{ source('olist', 'payments') }}
