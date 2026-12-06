SELECT
    id::INTEGER                  AS id,
    TRIM(title::TEXT)::VARCHAR   AS title,
    release_year::SMALLINT       AS release_year
FROM {{ source('bronze', 'movies') }}
