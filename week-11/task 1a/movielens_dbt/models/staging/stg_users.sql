SELECT
    id::INTEGER                                  AS id,
    age::SMALLINT                                AS age,
    TRIM(gender::TEXT)::CHAR(1)                  AS gender,
    occupation_id::INTEGER                       AS occupation_id,
    NULLIF(TRIM(zip_code::TEXT), '')::VARCHAR    AS zip_code
FROM {{ source('bronze', 'users') }}
