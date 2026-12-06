SELECT
    id::INTEGER        AS id,
    movie_id::INTEGER  AS movie_id,
    genre_id::INTEGER  AS genre_id
FROM {{ source('bronze', 'genres_movies') }}
