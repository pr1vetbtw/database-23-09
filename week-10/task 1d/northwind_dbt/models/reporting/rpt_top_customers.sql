SELECT
    c.customer_name,
    c.country,
    COUNT(DISTINCT f.order_id)      AS orders_count,
    ROUND(SUM(f.total_amount), 2)   AS total_sales
FROM {{ ref('fact_sales') }}   f
JOIN {{ ref('dim_customer') }} c ON c.customer_key = f.customer_key
GROUP BY c.customer_name, c.country
