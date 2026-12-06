SELECT
    m.id            AS movie_id,
    m.title         AS title,
    m.release_year  AS release_year,
    STRING_AGG(g.name, ', ' ORDER BY g.name) AS genres
FROM {{ ref('stg_movies') }} m
LEFT JOIN {{ ref('stg_genres_movies') }} gm ON gm.movie_id = m.id
LEFT JOIN {{ ref('stg_genres') }}        g  ON g.id = gm.genre_id
GROUP BY m.id, m.title, m.release_year
