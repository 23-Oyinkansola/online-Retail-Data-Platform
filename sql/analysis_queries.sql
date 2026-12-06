/*
=========================================================
ONLINE RETAIL DATA PLATFORM
BUSINESS ANALYSIS QUERIES
=========================================================

Business questions:
1. What is the monthly revenue, and how does it compare
   with the previous month?
2. What are the top 5 products by revenue in each category?
3. What is each customer's lifetime value and customer tier?
4. What is the payment success rate by payment method?
5. How many new and returning customers do we have monthly?
*/


-- 1. MONTHLY REVENUE AND PREVIOUS MONTH COMPARISON

WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', order_date)::date AS sales_month,
        SUM(net_sales) AS monthly_revenue
    FROM gold.fact_sales
    WHERE LOWER(order_status) = 'completed'
    GROUP BY DATE_TRUNC('month', order_date)
)

SELECT
    sales_month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (
        ORDER BY sales_month
    ) AS previous_month_revenue,
    monthly_revenue - LAG(monthly_revenue) OVER (
        ORDER BY sales_month
    ) AS revenue_difference
FROM monthly_revenue
ORDER BY sales_month;


-- Interpretation:
-- Shows monthly completed-order revenue and whether revenue
-- increased or decreased compared with the previous month.


-- =====================================================
-- 2. TOP 5 PRODUCTS BY REVENUE IN EACH CATEGORY
-- =====================================================

WITH product_revenue AS (
    SELECT
        c.category_name,
        p.product_name,
        SUM(f.net_sales) AS total_revenue
    FROM gold.fact_sales f
    JOIN gold.dim_products p
        ON f.product_key = p.product_key
    JOIN gold.dim_categories c
        ON p.category_key = c.category_key
    WHERE LOWER(f.order_status) = 'completed'
    GROUP BY
        c.category_name,
        p.product_name
),

ranked_products AS (
    SELECT
        category_name,
        product_name,
        total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY category_name
            ORDER BY total_revenue DESC
        ) AS product_rank
    FROM product_revenue
)

SELECT
    category_name,
    product_name,
    total_revenue,
    product_rank
FROM ranked_products
WHERE product_rank <= 5
ORDER BY category_name, product_rank;


-- Interpretation:
-- Identifies the five highest-revenue products in each category,
-- helping the business understand which products drive sales.


-- =====================================================
-- 3. CUSTOMER LIFETIME VALUE AND CUSTOMER TIER
-- =====================================================

SELECT
    customer_id,
    full_name,
    lifetime_value,
    total_orders,
    customer_tier
FROM gold.customer_lifetime_value
ORDER BY lifetime_value DESC;


-- Interpretation:
-- Identifies the customers who generate the most revenue
-- and groups them into Bronze, Silver, and Gold tiers.


-- =====================================================
-- 4. PAYMENT SUCCESS RATE BY PAYMENT METHOD
-- =====================================================

SELECT
    payment_method,
    COUNT(*) AS total_payments,

    COUNT(*) FILTER (
        WHERE LOWER(TRIM(payment_status)) = 'successful'
    ) AS successful_payments,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE LOWER(TRIM(payment_status)) = 'successful'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS success_rate_percentage

FROM gold.fact_payments
GROUP BY payment_method
ORDER BY success_rate_percentage DESC;


-- Interpretation:
-- Compares payment methods by success rate, helping the business
-- identify which payment methods complete transactions most reliably.


-- =====================================================
-- 5. NEW VS RETURNING CUSTOMERS MONTHLY
-- =====================================================

WITH customer_first_order AS (
    SELECT
        customer_key,
        MIN(order_date) AS first_order_date
    FROM gold.fact_sales
    WHERE LOWER(order_status) = 'completed'
    GROUP BY customer_key
),

monthly_customer_activity AS (
    SELECT DISTINCT
        f.customer_key,
        DATE_TRUNC('month', f.order_date)::date AS sales_month,
        DATE_TRUNC('month', c.first_order_date)::date AS first_order_month
    FROM gold.fact_sales f
    JOIN customer_first_order c
        ON f.customer_key = c.customer_key
    WHERE LOWER(f.order_status) = 'completed'
)

SELECT
    sales_month,

    COUNT(*) FILTER (
        WHERE sales_month = first_order_month
    ) AS new_customers,

    COUNT(*) FILTER (
        WHERE sales_month > first_order_month
    ) AS returning_customers

FROM monthly_customer_activity
GROUP BY sales_month
ORDER BY sales_month;


-- Interpretation:
-- Tracks new customers making their first purchase and returning
-- customers purchasing again, showing customer retention trends.