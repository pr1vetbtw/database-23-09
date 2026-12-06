SELECT
    productid,
    TRIM(productname) AS productname,
    supplierid,
    categoryid,
    TRIM(unit)        AS unit,
    price
FROM {{ source('bronze', 'products') }}
