{{
    config(
        materialized='incremental',
        post_hook="{{ control_table('PART') }}"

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
FROM {{ ref('pre_stage_part1')}}