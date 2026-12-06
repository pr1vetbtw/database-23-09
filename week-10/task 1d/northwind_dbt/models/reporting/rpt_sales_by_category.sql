SELECT
    c.category_name,
    SUM(f.quantity)                 AS items_sold,
    COUNT(DISTINCT f.order_id)      AS orders_count,
    ROUND(SUM(f.total_amount), 2)   AS total_sales
FROM {{ ref('fact_sales') }}  f
JOIN {{ ref('dim_product') }}  p ON p.product_key  = f.product_key
JOIN {{ ref('dim_category') }} c ON c.category_key = p.category_key
GROUP BY c.category_name
