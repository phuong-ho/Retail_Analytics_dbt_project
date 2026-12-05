SELECT
    o.order_id,
    o.total_order_value,
    i.item_total_value
FROM {{ ref('fct_orders') }} o
JOIN (
    SELECT
        order_id,
        SUM(item_total_value) AS item_total_value
    FROM {{ ref('fct_order_items') }}
    GROUP BY order_id
) i
    ON o.order_id = i.order_id
WHERE ABS(o.total_order_value - i.item_total_value) > 0.01