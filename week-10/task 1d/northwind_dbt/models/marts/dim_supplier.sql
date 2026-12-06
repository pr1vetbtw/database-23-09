SELECT
    ROW_NUMBER() OVER (ORDER BY supplierid)::INTEGER AS supplier_key,
    supplierid    AS supplier_id,
    suppliername  AS supplier_name,
    contactname   AS contact_name,
    address,
    city,
    postalcode    AS postal_code,
    country,
    phone
FROM {{ ref('stg_suppliers') }}
