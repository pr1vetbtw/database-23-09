SELECT
    supplierid,
    TRIM(suppliername)           AS suppliername,
    TRIM(contactname)            AS contactname,
    TRIM(address)                AS address,
    TRIM(city)                   AS city,
    NULLIF(TRIM(postalcode), '') AS postalcode,
    TRIM(country)                AS country,
    TRIM(phone)                  AS phone
FROM {{ source('bronze', 'suppliers') }}
