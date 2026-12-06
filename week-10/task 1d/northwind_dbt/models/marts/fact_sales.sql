SELECT
    ROW_NUMBER() OVER (ORDER BY ol.orderdetailid)::INTEGER AS sales_key,
    ol.orderdetailid  AS order_detail_id,
    ol.orderid        AS order_id,
    TO_CHAR(ol.orderdate, 'YYYYMMDD')::INTEGER AS date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    ds.shipper_key,
    ol.quantity,
    ol.unitprice      AS unit_price,
    ol.lineamount     AS total_amount
FROM {{ ref('stg_order_lines') }} ol
JOIN {{ ref('dim_customer') }} dc ON dc.customer_id = ol.customerid
JOIN {{ ref('dim_employee') }} de ON de.employee_id = ol.employeeid
JOIN {{ ref('dim_product') }}  dp ON dp.product_id  = ol.productid
JOIN {{ ref('dim_shipper') }}  ds ON ds.shipper_id  = ol.shipperid
