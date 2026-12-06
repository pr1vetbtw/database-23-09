SELECT
    d.year,
    d.month,
    d.month_name,
    COUNT(DISTINCT f.order_id)      AS orders_count,
    SUM(f.quantity)                 AS items_sold,
    ROUND(SUM(f.total_amount), 2)   AS total_sales
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_date') }}   d ON d.date_key = f.date_key
GROUP BY d.year, d.month, d.month_name
