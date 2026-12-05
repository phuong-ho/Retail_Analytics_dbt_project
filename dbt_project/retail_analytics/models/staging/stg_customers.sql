
SELECT
    TRIM(customer_id) AS customer_id,
    TRIM(customer_unique_id) AS customer_unique_id,

    NULLIF(TRIM(customer_zip_code_prefix), '')::INTEGER
        AS customer_zip_code_prefix,

    INITCAP(TRIM(customer_city)) AS customer_city,

    UPPER(TRIM(customer_state)) AS customer_state

FROM {{ source('olist', 'customers') }}
