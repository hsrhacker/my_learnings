{% macro fact_transactions_dynamic(filename)%}
{{% set pattern = '.*' ~ file_name ~ '_[0-9]{14}[.]txt' %}}
{% set pattern = '^' ~ file_name ~ '_[0-9]{14}[.]txt$' %}
    {% set query %}
    create or replace table HARISH.PUBLIC.fact_stage_transactions
    using template(
        select array_agg(object_construct(*)) from table(
            infer_schema(
                location => '@AWS_STAGE',
                file_format => 'infer_schema_file_format',
                pattern => '{{pattern}}'
    )
    {% endset %}
    {% set result = run_query(query) %}

{% endmacro %}

