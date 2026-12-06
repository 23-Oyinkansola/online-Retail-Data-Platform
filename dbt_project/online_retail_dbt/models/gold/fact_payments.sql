SELECT
    p.payment_id,
    p.order_id,
    o.customer_id,
    MD5(o.customer_id::text) AS customer_key,
    TO_CHAR(p.paid_at::date, 'YYYYMMDD')::integer AS date_key,
    p.payment_method,
    p.payment_status,
    p.amount,
    p.transaction_ref,
    p.paid_at
FROM {{ ref('stg_payments') }} p
JOIN {{ ref('stg_orders') }} o
    ON p.order_id = o.order_id
