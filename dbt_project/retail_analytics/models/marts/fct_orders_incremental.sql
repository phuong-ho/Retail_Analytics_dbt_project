
{{
    config(
        materialized='incremental',
        unique_key='order_id',
        incremental_strategy='delete+insert'
    )
}}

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

FROM {{ ref('int_orders_enriched') }}

{% if is_incremental() %}

WHERE order_date >= (
    SELECT COALESCE(MAX(order_date), '1900-01-01'::DATE)
    FROM {{ this }}
) - INTERVAL '3 days'

{% endif %}
