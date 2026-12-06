SELECT
    ROW_NUMBER() OVER (ORDER BY customerid)::INTEGER AS customer_key,
    customerid     AS customer_id,
    customername   AS customer_name,
    contactname    AS contact_name,
    address,
    city,
    postalcode     AS postal_code,
    country
FROM {{ ref('stg_customers') }}
