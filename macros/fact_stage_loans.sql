{% macro fact_stage_loans() %}
    {% set query %}
    create or replace table HARISH.PUBLIC.fact_stage_loans
    using template(
        select array_agg(object_construct(*)) from table(
            infer_schema(
             location => '@AWS_STAGE/fact_loans_20261212091313.txt',
                file_format => 'infer_schema_file_format'
            )
         )
    )
    {% endset %}
    {% set result = run_query(query) %}

    {% set flush_query %}
        TRUNCATE TABLE HARISH.PUBLIC.fact_stage_loans
    {% endset %}
    {% do run_query(flush_query) %}

    {%set copy_data %}
        copy into HARISH.PUBLIC.fact_stage_loans
        from @AWS_STAGE/fact_loans_20261212091313.txt
        file_format = (format_name = 'LOAD_FILE_FORMAT_SKIP')
    {% endset %}
    {% set result = run_query(copy_data) %}

    {% set flush_query %}
        TRUNCATE TABLE HARISH.PUBLIC.STAGE_LOANS_DERIVED
    {% endset %}
    {% do run_query(flush_query) %}

    {% set load_derived %}
     INSERT INTO HARISH.PUBLIC.STAGE_LOANS_DERIVED
        (
            LOAN_FACT_SK,
            LOAN_ID,
            SNAPSHOT_DATE_SK,
            ACCOUNT_SK,
            CUSTOMER_SK,
            BRANCH_SK,
            PRODUCT_SK,
            DISBURSEMENT_DATE,
            MATURITY_DATE,
            SANCTIONED_AMT,
            DISBURSED_AMT,
            PRINCIPAL_OUTSTANDING_AMT,
            INTEREST_DUE_AMT,
            EMI_AMT,
            INTEREST_RATE_PCT,
            DAYS_PAST_DUE,
            LOAN_STATUS,
            IS_NPA,
            CREATED_AT,
            LOAD_TIMESTAMP
        )
    select 
        LOAN_FACT_SK,
        LOAN_ID,
        SNAPSHOT_DATE_SK,
        ACCOUNT_SK,
        CUSTOMER_SK,
        BRANCH_SK,
        PRODUCT_SK,
        DISBURSEMENT_DATE,
        MATURITY_DATE,
        SANCTIONED_AMT,
        DISBURSED_AMT,
        PRINCIPAL_OUTSTANDING_AMT,
        INTEREST_DUE_AMT,
        EMI_AMT,
        INTEREST_RATE_PCT,
        DAYS_PAST_DUE,
        LOAN_STATUS,
        IS_NPA,
        CREATED_AT,
        current_timestamp() as load_timestamp from fact_stage_loans
    {% endset %}
    {% do run_query(load_derived) %}

    {% set delete_fact %}
    delete from fact_loans where loan_id in (select loan_id from stage_loans_derived)
    {% endset %}
    {% do run_query(delete_fact) %}

    {% set insert_fact %}
    INSERT INTO HARISH.PUBLIC.FACT_LOANS(
        LOAN_FACT_SK,
        LOAN_ID,
        SNAPSHOT_DATE_SK,
        ACCOUNT_SK,
        CUSTOMER_SK,
        BRANCH_SK,
        PRODUCT_SK,
        DISBURSEMENT_DATE,
        MATURITY_DATE,
        SANCTIONED_AMT,
        DISBURSED_AMT,
        PRINCIPAL_OUTSTANDING_AMT,
        INTEREST_DUE_AMT,
        EMI_AMT,
        INTEREST_RATE_PCT,
        DAYS_PAST_DUE,
        LOAN_STATUS,
        IS_NPA,
        CREATED_AT,
        CREATED_DATE,
        UPDATED_DATE
    )

    SELECT
        LOAN_FACT_SK,
        LOAN_ID,
        SNAPSHOT_DATE_SK,
        ACCOUNT_SK,
        CUSTOMER_SK,
        BRANCH_SK,
        PRODUCT_SK,
        DISBURSEMENT_DATE,
        MATURITY_DATE,
        SANCTIONED_AMT,
        DISBURSED_AMT,
        PRINCIPAL_OUTSTANDING_AMT,
        INTEREST_DUE_AMT,
        EMI_AMT,
        INTEREST_RATE_PCT,
        DAYS_PAST_DUE,
        LOAN_STATUS,
        IS_NPA,
        CREATED_AT,
        CURRENT_TIMESTAMP(),
        CURRENT_TIMESTAMP()
    FROM HARISH.PUBLIC.STAGE_LOANS_DERIVED
    {% endset %}
    {% do run_query(insert_fact) %}


    {%set copy_data %}
        COPY FILES INTO @AWS_STAGE/Archived_Files/
        FROM @AWS_STAGE/
        FILES = ('fact_loans_20261212091313.txt');
    {% endset %}
    {% do run_query(copy_data) %}

    {% set remove_data_s3 %}
        REMOVE @AWS_STAGE/fact_loans_20261212091313.txt
    {% endset %}
    {% do run_query(remove_data_s3) %}

{% endmacro %}

