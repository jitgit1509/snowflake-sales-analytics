with raw_lineitems as (
    select * from {{ source('tpch', 'lineitem') }}
)

select
    l_orderkey as order_id,
    l_partkey as part_id,
    l_quantity as quantity,
    l_extendedprice as extended_price,
    l_discount as discount_percentage,
    (l_extendedprice * (1 - l_discount)) as total_item_price
from raw_lineitems