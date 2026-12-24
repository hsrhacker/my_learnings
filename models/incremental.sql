{{
    config(
        materialized='incremental'
    )
}}
select
*
from
    HARISH.PUBLIC.C_TABLE
where insert_time > (select max(insert_time) from HARISH.PUBLIC.C_TABLE)