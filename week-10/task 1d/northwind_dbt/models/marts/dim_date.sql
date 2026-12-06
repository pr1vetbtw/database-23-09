SELECT
    TO_CHAR(d, 'YYYYMMDD')::INTEGER   AS date_key,
    d::DATE                           AS full_date,
    EXTRACT(YEAR    FROM d)::SMALLINT AS year,
    EXTRACT(QUARTER FROM d)::SMALLINT AS quarter,
    EXTRACT(MONTH   FROM d)::SMALLINT AS month,
    TRIM(TO_CHAR(d, 'Month'))         AS month_name,
    EXTRACT(DAY     FROM d)::SMALLINT AS day,
    EXTRACT(ISODOW  FROM d)::SMALLINT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day'))           AS day_name
FROM generate_series(
        (SELECT MIN(orderdate) FROM {{ ref('stg_orders') }}),
        (SELECT MAX(orderdate) FROM {{ ref('stg_orders') }}),
        INTERVAL '1 day') AS g(d)
