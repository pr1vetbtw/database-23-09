SELECT
    od.orderdetailid,
    od.orderid,
    o.orderdate,
    o.customerid,
    o.employeeid,
    o.shipperid,
    od.productid,
    od.quantity,
    p.price                    AS unitprice,
    od.quantity * p.price      AS lineamount
FROM {{ source('bronze', 'orderdetails') }} od
JOIN {{ source('bronze', 'orders') }}   o ON o.orderid   = od.orderid
JOIN {{ source('bronze', 'products') }} p ON p.productid = od.productid
