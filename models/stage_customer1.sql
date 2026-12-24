{{
    config(
        materialized='table'
    )
}}

SELECT *
FROM HARISH.PUBLIC.PRE_STAGE_CUSTOMER1
WHERE TO_DATE(INSERT_DATE) = CURRENT_DATE()