
SELECT
    TRIM(review_id) AS review_id,
    TRIM(order_id) AS order_id,

    NULLIF(review_score, '')::INTEGER
        AS review_score,

    NULLIF(
        TRIM(review_comment_title), ''
    ) AS review_comment_title,

    NULLIF(
        TRIM(review_comment_message), ''
    ) AS review_comment_message,

    NULLIF(review_creation_date, '')::TIMESTAMP
        AS review_creation_date,

    NULLIF(review_answer_timestamp, '')::TIMESTAMP
        AS review_answer_timestamp

FROM {{ source('olist', 'reviews') }}
