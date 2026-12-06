SELECT
    customerid,
    TRIM(customername)           AS customername,
    TRIM(contactname)            AS contactname,
    TRIM(address)                AS address,
    TRIM(city)                   AS city,
    NULLIF(TRIM(postalcode), '') AS postalcode,
    TRIM(country)                AS country
FROM {{ source('bronze', 'customers') }}
