select *
    from {{ source('hari_source', 'control_table') }}