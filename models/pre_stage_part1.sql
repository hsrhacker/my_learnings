{{
    config(
        materialized='table'
    )
}}
SELECT
P_PARTKEY,
P_NAME,
P_MFGR,
P_BRAND,
P_TYPE,
P_SIZE,
P_CONTAINER,
P_RETAILPRICE,
P_COMMENT,
CURRENT_TIMESTAMP() AS INSERT_DATE
FROM {{ source('snowflake_sample', 'part')}}

