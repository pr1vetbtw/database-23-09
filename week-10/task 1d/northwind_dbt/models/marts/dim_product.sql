SELECT
    ROW_NUMBER() OVER (ORDER BY p.productid)::INTEGER AS product_key,
    p.productid    AS product_id,
    p.productname  AS product_name,
    p.unit,
    p.price        AS unit_price,
    dc.category_key,
    ds.supplier_key
FROM {{ ref('stg_products') }} p
JOIN {{ ref('dim_category') }} dc ON dc.category_id = p.categoryid
JOIN {{ ref('dim_supplier') }} ds ON ds.supplier_id = p.supplierid
