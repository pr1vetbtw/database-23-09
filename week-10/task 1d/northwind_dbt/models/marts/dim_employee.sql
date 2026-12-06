SELECT
    ROW_NUMBER() OVER (ORDER BY employeeid)::INTEGER AS employee_key,
    employeeid   AS employee_id,
    firstname    AS first_name,
    lastname     AS last_name,
    fullname     AS full_name,
    birthdate    AS birth_date
FROM {{ ref('stg_employees') }}
