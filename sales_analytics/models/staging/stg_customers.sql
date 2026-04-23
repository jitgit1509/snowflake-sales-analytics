with customers as (
    select * from {{ source('tpch', 'customer') }}
),

region_mapping as (
    -- Reference the seed file name here!
    select * from {{ ref('country_region_mapping') }}
)

select
    c.c_custkey as customer_id,
    c.c_name as customer_name,
    m.sales_region,
    m.priority_market
from customers c
left join region_mapping m 
    on c.c_address LIKE '%' || m.country_name || '%' 
    -- (TPC-H addresses are messy, so we use a LIKE join for this exercise)
