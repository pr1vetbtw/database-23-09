SELECT
    id::INTEGER                AS id,
    TRIM(name::TEXT)::VARCHAR  AS name
FROM {{ source('bronze', 'occupations') }}
