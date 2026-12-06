SELECT
    r.id        AS rating_id,
    r.user_id   AS user_id,
    r.movie_id  AS movie_id,
    TO_CHAR(r.rated_at, 'YYYYMMDD')::INTEGER AS date_id,
    (EXTRACT(HOUR   FROM r.rated_at) * 3600
     + EXTRACT(MINUTE FROM r.rated_at) * 60
     + FLOOR(EXTRACT(SECOND FROM r.rated_at)))::INTEGER AS time_id,
    r.rating    AS rating
FROM {{ ref('stg_ratings') }} r
