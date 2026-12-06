SELECT
    MD5(p.product_id::text) AS product_key,
    p.product_id,
    MD5(p.category_id::text) AS category_key,
    p.category_id,
    p.sku,
    p.product_name,
    p.unit_price,
    p.cost_price,
    p.is_active,
    p.created_at,
    p.updated_at
FROM {{ ref('stg_products') }} p
