WITH date_range AS (
    SELECT
        MIN(order_date::date) AS min_date,
        MAX(order_date::date) AS max_date
    FROM {{ ref('stg_orders') }}
),

calendar AS (
    SELECT generate_series(
        min_date,
        max_date,
        INTERVAL '1 day'
    )::date AS full_date
    FROM date_range
    WHERE min_date IS NOT NULL
)

SELECT
    TO_CHAR(full_date, 'YYYYMMDD')::integer AS date_key,
    full_date,
    EXTRACT(DAY FROM full_date)::integer AS day,
    EXTRACT(WEEK FROM full_date)::integer AS week,
    EXTRACT(MONTH FROM full_date)::integer AS month,
    TO_CHAR(full_date, 'Month') AS month_name,
    EXTRACT(QUARTER FROM full_date)::integer AS quarter,
    EXTRACT(YEAR FROM full_date)::integer AS year,
    EXTRACT(ISODOW FROM full_date)::integer AS day_of_week
FROM calendar
