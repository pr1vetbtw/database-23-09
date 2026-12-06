SELECT
    m.movie_id,
    m.title,
    m.release_year,
    m.genres,
    COUNT(f.rating_id)          AS ratings_count,
    ROUND(AVG(f.rating), 2)     AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_movie') }}   m ON m.movie_id = f.movie_id
GROUP BY m.movie_id, m.title, m.release_year, m.genres
