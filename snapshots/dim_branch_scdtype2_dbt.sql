{% snapshot dim_branch_scdtype2_dbt %}

{{
    config(
        target_database ='HARISH',
        target_schema = 'PUBLIC',
        unique_key = 'BRANCH_ID',
        strategy='check',
        check_cols=[ 
            'IFSC_CODE', 
            'BRANCH_NAME', 
            'CITY', 
            'REGION_ZONE', 
            'BRANCH_MANAGER_ID', 
            'BRANCH_TIER', 
            'CONTACT_PHONE', 
            'IS_ACTIVE', 
            'UPDATED_AT'
        ], 
        post_hook = "{{ update_snapshot_active_flag(this) }}"
    )
}}

select * from {{ ref('source_table1')}}

{% endsnapshot %}