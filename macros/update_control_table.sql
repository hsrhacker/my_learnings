{% macro control_table(data_subject) %}

update {{ source('hari_source', 'control_table')}}
set
    start_date = end_date,
    end_date = current_timestamp()


WHERE DATA_SUBJECT = '{{ data_subject }}'
{% endmacro %}