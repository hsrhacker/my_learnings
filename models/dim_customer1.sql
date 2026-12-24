{{
    config(
        materialized='table',
        unique_key='c_custkey',
        incremental_strategy='delete+insert' 
    )
}}

SELECT 
    C_CUSTKEY,
    COALESCE (TO_VARCHAR(C_CUSTKEY), '?') AS NULL_KEY,
    C_NAME,
    SPLIT_PART(C_NAME, '#', 1) AS FIRST_NAME,
    SPLIT_PART(C_NAME, '#', 2) AS CUSTOMER_ID,
	C_ADDRESS,
	C_NATIONKEY,
	C_PHONE,
    REPLACE(C_PHONE, '-', '') AS PHONE_NUMBER, 
	C_ACCTBAL, 
	C_MKTSEGMENT,
	C_COMMENT, 
	INSERT_DATE,
    TO_NUMBER(TO_CHAR(INSERT_DATE, 'YYYYMMDDHH24MISS')) AS LOAD_JOB_NUMBER
    FROM 
    STAGE_CUSTOMER1 LIMIT 100