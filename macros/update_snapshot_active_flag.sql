{% macro update_snapshot_active_flag(snapshot_table) %}

update  {{snapshot_table}}
    set is_active = case
        when DBT_VALID_TO is null then TRUE
            ELSE FALSE
        END;

{% endmacro %}