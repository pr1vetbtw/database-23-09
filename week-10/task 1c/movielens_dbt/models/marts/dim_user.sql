SELECT
    u.id              AS user_id,
    u.age             AS age,
    ag.name           AS age_group,
    u.gender          AS gender,
    u.occupation_id   AS occupation_id,
    o.name            AS occupation_name,
    u.zip_code        AS zip_code
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_age_group') }}   ag ON ag.id = u.age
LEFT JOIN {{ ref('stg_occupations') }} o  ON o.id  = u.occupation_id
