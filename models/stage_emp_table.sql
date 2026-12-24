
 with employee as(
    select
    *,
    current_timestamp() as insert_time
    from
         {{ref('C_TABLE')}}
 )
 select * from employee