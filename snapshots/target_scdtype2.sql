{% snapshot customer_snapshot %}

{{
    config(
        target_database='HARISH',
        target_schema='PUBLIC',
        unique_key='C_ID',
        strategy='timestamp',
        updated_at='UPDATE_AT'
    )
}}

SELECT * FROM HARISH.PUBLIC.CUSTOMER_SOURCE

{% endsnapshot %}