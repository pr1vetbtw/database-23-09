SELECT
    categoryid,
    TRIM(categoryname) AS categoryname,
    TRIM(description)  AS description
FROM {{ source('bronze', 'categories') }}
