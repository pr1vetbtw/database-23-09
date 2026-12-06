SELECT
    ROW_NUMBER() OVER (ORDER BY shipperid)::INTEGER AS shipper_key,
    shipperid    AS shipper_id,
    shippername  AS shipper_name,
    phone
FROM {{ ref('stg_shippers') }}
