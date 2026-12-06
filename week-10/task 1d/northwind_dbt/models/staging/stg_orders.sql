SELECT
    orderid,
    customerid,
    employeeid,
    shipperid,
    orderdate
FROM {{ source('bronze', 'orders') }}
