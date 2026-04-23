with raw_orders as (
    select * from {{ source('tpch', 'orders') }}
)

select
    o_orderkey as order_id,
    o_custkey as customer_id,
    o_orderdate as order_date,
    o_totalprice as total_price,
    {{convert_to_inr('o_totalprice')}} as total_price_inr
from raw_orders
limit 100