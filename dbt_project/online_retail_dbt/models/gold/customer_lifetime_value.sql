WITH customer_sales AS (
    SELECT
        customer_key,
        SUM(net_sales) AS lifetime_value,
        COUNT(DISTINCT order_id) AS total_orders
    FROM {{ ref('fact_sales') }}
    GROUP BY customer_key
),

tiered_customers AS (
    SELECT
        cs.customer_key,
        cs.lifetime_value,
        cs.total_orders,
        t.tier,
        ROW_NUMBER() OVER (
            PARTITION BY cs.customer_key
            ORDER BY t.minimum_lifetime_value DESC
        ) AS tier_rank
    FROM customer_sales cs
    CROSS JOIN {{ ref('customer_tiers') }} t
    WHERE cs.lifetime_value >= t.minimum_lifetime_value
)

SELECT
    dc.customer_id,
    dc.full_name,
    tc.lifetime_value,
    tc.total_orders,
    tc.tier AS customer_tier
FROM tiered_customers tc
JOIN {{ ref('dim_customers') }} dc
    ON tc.customer_key = dc.customer_key
WHERE tc.tier_rank = 1
