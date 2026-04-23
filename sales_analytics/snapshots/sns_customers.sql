{% snapshot sns_customers %}

{{
    config(
      target_database='ANALYTICS_DEV',
      target_schema='SNAPSHOTS',
      unique_key='c_custkey',

      strategy='check',
      check_cols=['c_address', 'c_phone'],
    )
}}

select * from {{ source('tpch', 'customer') }}

{% endsnapshot %}