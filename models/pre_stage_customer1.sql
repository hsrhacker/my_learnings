{{
    config(
        materialized='table'
    )
}}
select
*,
current_timestamp() as insert_date
from
    SNOWFLAKE_SAMPLE_DATA.TPCH_SF10.CUSTOMER