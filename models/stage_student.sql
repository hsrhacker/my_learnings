with student as (
    select *
    from {{ source('hari_source', 'c_table') }}
)
select * from student