SELECT
    id::INTEGER                          AS id,
    user_id::INTEGER                     AS user_id,
    movie_id::INTEGER                    AS movie_id,
    rating::SMALLINT                     AS rating,
    TO_TIMESTAMP("timestamp")::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}
