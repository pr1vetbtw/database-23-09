SELECT
    ROW_NUMBER() OVER (ORDER BY categoryid)::INTEGER AS category_key,
    categoryid    AS category_id,
    categoryname  AS category_name,
    description
FROM {{ ref('stg_categories') }}
