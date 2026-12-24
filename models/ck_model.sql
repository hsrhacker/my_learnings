{{
    config(
        materialized='view'
    )
}}
with customer as(
    select
    *,
    current_timestamp() 
    from
        {{ref('C_TABLE')}}
)
select * from customer
