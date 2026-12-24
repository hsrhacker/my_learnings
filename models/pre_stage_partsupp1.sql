{{
    config(
        materialized='table'
    )
}}
select
SELECT
PS_PARTKEY,
PS_SUPPKEY,
PS_AVAILQTY,
PS_SUPPLYCOST,
PS_COMMENT,
CURRENT_TIMESTAMP() AS INSERT_DATE
FROM {{ source('snowflake_sample','partsupp') }}