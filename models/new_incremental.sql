{{
    config(
        materialized='incremental'
    )
}}
select
    DISTINCT 
    *
    from
        HARISH.PUBLIC.C_TABLE
{% if is_incremental() %}

WHERE INSERT_TIME > (
    SELECT MAX(INSERT_TIME)
    FROM {{ this }}
)

{% endif %}