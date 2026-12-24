{% snapshot scdtype_2 %}

{{
    config(
        target_database='HARISH',
        target_schema='PUBLIC',
        unique_key='C_ID',
        strategy='check',
        check_cols=['C_NAME', 'C_ADD', 'C_STATE']
    )
}}

SELECT *
FROM HARISH.PUBLIC.CUSTOMER_SOURCE

{% endsnapshot %}