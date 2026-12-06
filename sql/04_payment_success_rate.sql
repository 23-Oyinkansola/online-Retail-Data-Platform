SELECT
    payment_method,
    COUNT(*) AS total_payments,
    COUNT(*) FILTER (
        WHERE LOWER(payment_status) IN ('success', 'successful', 'completed', 'paid')
    ) AS successful_payments,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE LOWER(payment_status) IN ('success', 'successful', 'completed', 'paid')
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS success_rate_percentage
FROM gold.fact_payments
GROUP BY payment_method
ORDER BY success_rate_percentage DESC;
