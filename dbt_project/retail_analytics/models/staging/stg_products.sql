
SELECT
    TRIM(product_id) AS product_id,

    NULLIF(
        TRIM(product_category_name), ''
    ) AS product_category_name,

    NULLIF(product_name_lenght, '')::INTEGER
        AS product_name_length,

    NULLIF(product_description_lenght, '')::INTEGER
        AS product_description_length,

    NULLIF(product_photos_qty, '')::INTEGER
        AS product_photos_qty,

    NULLIF(product_weight_g, '')::NUMERIC(12,2)
        AS product_weight_g,

    NULLIF(product_length_cm, '')::NUMERIC(12,2)
        AS product_length_cm,

    NULLIF(product_height_cm, '')::NUMERIC(12,2)
        AS product_height_cm,

    NULLIF(product_width_cm, '')::NUMERIC(12,2)
        AS product_width_cm

FROM {{ source('olist', 'products') }}
