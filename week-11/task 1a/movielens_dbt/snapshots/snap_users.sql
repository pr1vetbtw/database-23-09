{% snapshot snap_users %}

{{
    config(
        target_schema='snapshots',
        unique_key='id',
        strategy='check',
        check_cols=['age', 'gender', 'occupation_id', 'zip_code']
    )
}}

SELECT * FROM {{ ref('stg_users') }}

{% endsnapshot %}
