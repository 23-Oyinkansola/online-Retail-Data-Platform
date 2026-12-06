{{
    config(
        materialized='incremental',
        unique_key='order_item_id',
        incremental_strategy='delete+insert'
    )
}}

WITH sales AS (
    SELECT
        oi.order_item_id,
        o.order_id,
        o.customer_id,
        oi.product_id,
        o.order_date::date AS sale_date,
        o.status AS order_status,
        oi.quantity,
        oi.unit_price,
        COALESCE(oi.discount_pct, 0) AS discount_pct,

        oi.quantity * oi.unit_price AS gross_sales,

        oi.quantity * oi.unit_price
            * COALESCE(oi.discount_pct, 0) / 100.0 AS discount_amount,

        oi.quantity * oi.unit_price
            * (1 - COALESCE(oi.discount_pct, 0) / 100.0) AS net_sales,

        GREATEST(
            COALESCE(oi.updated_at, TIMESTAMP '1900-01-01'),
            COALESCE(o.updated_at, TIMESTAMP '1900-01-01')
        ) AS source_updated_at

    FROM {{ ref('stg_order_items') }} oi
    JOIN {{ ref('stg_orders') }} o
        ON oi.order_id = o.order_id

    {% if is_incremental() %}
        WHERE GREATEST(
            COALESCE(oi.updated_at, TIMESTAMP '1900-01-01'),
            COALESCE(o.updated_at, TIMESTAMP '1900-01-01')
        ) > (
            SELECT COALESCE(MAX(source_updated_at), TIMESTAMP '1900-01-01')
            FROM {{ this }}
        )
    {% endif %}
)

SELECT
    s.order_item_id,
    s.order_id,
    dc.customer_key,
    dp.product_key,
    dp.category_key,
    dd.date_key,
    s.quantity,
    s.unit_price,
    s.discount_pct,
    s.gross_sales,
    s.discount_amount,
    s.net_sales,
    s.order_status,
    s.source_updated_at
FROM sales s
JOIN {{ ref('dim_customers') }} dc
    ON s.customer_id = dc.customer_id
JOIN {{ ref('dim_products') }} dp
    ON s.product_id = dp.product_id
JOIN {{ ref('dim_date') }} dd
    ON s.sale_date = dd.full_date
