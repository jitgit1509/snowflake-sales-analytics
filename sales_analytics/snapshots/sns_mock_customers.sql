{% snapshot sns_mock_customers %}

{{
    config(
      target_schema='SNAPSHOTS',
      unique_key='cust_id',
      strategy='check',
      check_cols=['location'],
    )
}}

select * from ANALYTICS_DEV.BRONZE.MOCK_CUSTOMERS

{% endsnapshot %}