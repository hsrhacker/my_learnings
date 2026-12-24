{{
    config(
        materialized='incremental',
        unique_key='BRANCH_ID',
        incremental_strategy='merge'
    )
}}

SELECT
BRANCH_ID,
IFSC_CODE,
BRANCH_NAME,
CITY,
REGION_ZONE,
BRANCH_MANAGER_ID,
BRANCH_TIER,
CONTACT_PHONE,
IS_ACTIVE,
UPDATED_AT
FROM {{ ref('source_table1')}}
