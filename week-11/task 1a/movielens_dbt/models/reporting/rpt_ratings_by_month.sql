SELECT
    d.year,
    d.month,
    d.month_name,
    COUNT(f.rating_id)        AS ratings_count,
    ROUND(AVG(f.rating), 2)   AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_date') }}    d ON d.date_id = f.date_id
GROUP BY d.year, d.month, d.month_name
