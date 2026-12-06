SELECT
    shipperid,
    TRIM(shippername) AS shippername,
    TRIM(phone)       AS phone
FROM {{ source('bronze', 'shippers') }}
