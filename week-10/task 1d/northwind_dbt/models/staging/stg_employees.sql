SELECT
    employeeid,
    TRIM(firstname)                          AS firstname,
    TRIM(lastname)                           AS lastname,
    TRIM(firstname) || ' ' || TRIM(lastname) AS fullname,
    birthdate
FROM {{ source('bronze', 'employees') }}
