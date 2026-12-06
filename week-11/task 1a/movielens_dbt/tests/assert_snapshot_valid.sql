-- Singular test: vráti riadky, kde koniec platnosti predchádza začiatku platnosti.
-- Test prejde, ak dotaz nevráti žiadne riadky.
SELECT
    id,
    dbt_valid_from,
    dbt_valid_to
FROM {{ ref('snap_users') }}
WHERE dbt_valid_to IS NOT NULL
  AND dbt_valid_to < dbt_valid_from
