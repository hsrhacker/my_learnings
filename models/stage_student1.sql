select *
    from {{ source('hari_source', 'control_table') }}



    -- Testing GitHub sync